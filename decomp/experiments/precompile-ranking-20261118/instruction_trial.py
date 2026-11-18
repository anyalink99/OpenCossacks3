"""Choose a direct-storage hypothesis from a VCL refusal at its decision boundary."""
import re

from dependencies import aligned_refs
from dependency_rank import storage_sites
from snapshot import ROOT, selector


def source_placements(source, decl, method):
    """Recognize simple Delphi instance fields and routine var blocks; preserve other cases."""
    # Keep line numbers and compiler directives. Mask comments and quoted text
    # before looking for declaration sections, including end; with a trailing comment.
    text = source.decode('latin1')
    trivia = r"//[^\n]*|\{(?!\$).*?\}|\(\*(?!\$).*?\*\)|'(?:''|[^'])*'"
    lines = re.sub(trivia,lambda m:re.sub(r'[^\r\n]',' ',m[0]),text,flags=re.S).splitlines()
    owner, sep, _ = method.rpartition('.')
    fields = set()
    if sep:
        starts = [i for i,line in enumerate(lines) if re.fullmatch(
            r'\s*'+re.escape(owner)+r'\s*=\s*class\s*\([\w.]+\)\s*',line,re.I)]
        if len(starts)==1:
            for i in range(starts[0]+1,len(lines)):
                line = lines[i].strip().lower()
                if re.match(r'(?:end|class\s+var|type|var|case)\b',line) or '{$' in line or '(*$' in line:
                    break
                if re.fullmatch(r'\w+\s*:\s*\w+;',line):
                    fields.add(i+1)
    locals_ = set()
    section = None
    for i in range(decl['line'],decl['end_before']-1):
        line = lines[i].strip().lower()
        if line in ('var','const','type'):
            section = line
        elif '{$' in line or '(*$' in line or re.match(r'(?:begin|function|procedure)\b',line):
            break
        elif section=='var' and re.fullmatch(r'\w+\s*:\s*\w+;',line):
            locals_.add(i+1)
    return {**dict.fromkeys(fields,'instance field'),**dict.fromkeys(locals_,'automatic local')}


def aligned_sites(row, hit, pair):
    left, right = row.get('refs',[]), hit.get('refs',[])
    offsets = []
    for offset,a,b,gap in aligned_refs(left,right):
        if gap:
            if any(r['target']==t for rs,t in [(gap['compiled'],pair[0]),(gap['native'],pair[1])] for r in rs):
                return []
        elif a['target']==pair[0] or b['target']==pair[1]:
            if (a['target'],b['target'])!=pair or a['kind']!='image_memory' or a['operand_width']!=4:
                return []
            offsets.append(dict(offset=offset,width=4))
    return offsets


def call_hint(pe, hit, size, sites, body):
    from capstone.x86_const import X86_OP_IMM, X86_OP_REG
    if len(sites)!=1 or any(sites[0].get(k) for k in ('base','index','segment')) or sites[0]['access_bytes']!=4:
        return None
    insns = selector.x.old.decode(selector.x.old.image_bytes(pe,hit,size),hit)
    pos, = [i for i,ins in enumerate(insns) if ins.address==sites[0]['instruction_va']]
    ins = insns[pos]
    if sites[0]['effect']=='read' and pos+2<len(insns):
        push,call = insns[pos+1:pos+3]
        if (ins.mnemonic!='mov' or ins.operands[0].type!=X86_OP_REG or push.mnemonic!='push'
                or push.operands[0].type!=X86_OP_REG or ins.operands[0].reg!=push.operands[0].reg):
            return None
        pattern = r'\b{api}\s*\(\s*(\w+)\s*[,)]'
        role = 'last push before imported call'
    elif sites[0]['effect']=='write' and pos and ins.bytes[:1]==b'\xa3':
        call = insns[pos-1]
        pattern = r'\b(\w+)\s*:=\s*(?:\w+\.)?{api}\s*\('
        role = 'EAX store immediately after imported call'
    else:
        return None
    if call.bytes[:1]!=b'\xe8' or call.operands[0].type!=X86_OP_IMM:
        return None
    target = call.operands[0].imm & 0xffffffff
    if selector.x.old.relocation_types(pe).get(target+2)!=3:
        return None
    thunk = selector.x.old.image_bytes(pe,target,6)
    if thunk[:2]!=b'\xff\x25':
        return None
    iat = int.from_bytes(thunk[2:],'little')
    imports = [(d.dll.decode(),q.name.decode()) for d in pe.DIRECTORY_ENTRY_IMPORT for q in d.imports
               if q.address==iat and q.name]
    if len(imports)!=1:
        return None
    dll,api = imports[0]
    names = sorted(set(re.findall(pattern.format(api=re.escape(api)),body,re.I)))
    return dict(role=role,call_va=call.address,thunk_va=target,iat_va=iat,dll=dll,api=api,source_names=names)


def next_trial(names, sites, candidates,hint):
    if not sites or not names:
        return 'Inspect the archived refusal and source scope before naming a storage candidate.'
    hinted = {n.lower() for n in hint['source_names']} if hint else set()
    matching = [n for n in names if n.lower() in hinted]
    if len(hinted)==len(matching)==1:
        candidate, = matching
        return ('Check '+candidate+' against the '+hint['role']+' '+hint['api']+
                ' at '+hex(hint['call_va'])+' and the compiled MAP cell.')
    if len(names)>1:
        return 'Trace the value at '+hex(sites[0]['instruction_va'])+' to its consumer or writer to distinguish '+', '.join(names)+'.'
    name, = names
    if any(s.get('index') for s in sites) and candidates[name]['indexed_use']:
        return 'Check '+name+' in MAP, compare element values and establish the reachable index range.'
    if any(s['effect']=='write' for s in sites):
        return 'Check the producer of the store at '+hex(sites[0]['instruction_va'])+' and the MAP cell for '+name+'.'
    return 'Check the MAP cell and independent uses of '+name+'.'


def classify(candidates, placements, sites):
    # The hypothesis being tested is direct access to the declaration itself.
    # Unrecognized access, segment overrides and register-based addressing stay open.
    direct = bool(sites) and all(s.get('base') is None and s.get('segment') is None and
                                  s['effect'] in ('read','write','read-modify-write') and s['access_bytes']
                                  for s in sites)
    kept, rejected, support = [], [], {}
    for item in candidates:
        location = placements.get(item['line'])
        if direct and location in ('automatic local','instance field'):
            reasons = [location+' cannot supply the relocated static address of this direct operand']
            if (re.search(r':\s*Boolean\s*;',item['declaration'],re.I)
                    and all(s['access_bytes']!=1 for s in sites)):
                reasons.append('one-byte Boolean versus decoded access width')
            rejected.append(dict(name=item['name'],line=item['line'],reasons=reasons))
        else:
            kept.append(item['name'])
            element = re.search(r':\s*array\s*\[[^\]]+\]\s+of\s+(Byte|Word|Integer|Cardinal)\b',
                                item['declaration'],re.I)
            if direct and element and item['indexed_use']:
                width = {'byte':1,'word':2,'integer':4,'cardinal':4}[element[1].lower()]
                if all(s.get('index') and s['scale']==s['access_bytes']==width for s in sites):
                    support[item['name']] = dict(element_bytes=width,index_scale=width,source_indexed=True)
    return kept,rejected,support


def trial(row,hit,pair,source,raw,method,binary):
    declarations = source['declarations']
    if source['status']!='exact' or len(declarations)!=1:
        return dict(status='unresolved',reason='Expected one implementation in the exact reference revision')
    decl, = declarations
    candidates = decl['storage_candidates']
    sites = aligned_sites(row,hit,pair)
    accesses = []
    hint = None
    if sites:
        image = selector.x.old.pinned(ROOT/'decomp/game/cossacks.exe',binary)
        pe = selector.x.old.load_pe(image)
        deps = [dict(kind='image_memory',compiled_target=pair[0],native_target=pair[1],sites=sites)]
        found = storage_sites(pe,dict(va=hit['va'],size=row['size']),deps,instruction_text=True).get(pair,[])
        if len(found)==len(sites):
            accesses = found
            body = '\n'.join(raw.decode('latin1').splitlines()[decl['line']-1:decl['end_before']-1])
            # Simple source hints only. Ignore comments and keep every surviving
            # candidate even when just one name occurs in the matching API call.
            body = re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*|\x27(?:\x27\x27|[^\x27])*\x27',' ',body,flags=re.S)
            hint = call_hint(pe,hit['va'],row['size'],accesses,body)
    kept,rejected,support = classify(candidates,source_placements(raw,decl,method),accesses)
    return dict(status='candidate' if accesses else 'unresolved', compiled_target=pair[0],native_target=pair[1],
                before=[c['name'] for c in candidates],remaining=kept,excluded=rejected,instructions=accesses,
                shape_support=support,call_hint=hint,
                next_trial=next_trial(kept,accesses,{c['name']:c for c in candidates},hint),source_credit=0)
