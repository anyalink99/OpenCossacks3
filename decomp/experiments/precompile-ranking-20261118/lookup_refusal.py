"""Look up an archived VCL142 refusal and its Delphi declarations at the selection commit."""
import argparse
from collections import Counter
import io
import json
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_knowledge import lessons
from hashlib import sha256

REF = 'decomp/reference/delphi7/'
CARRIER = 'decomp/recovered/pascal-vcl-142/'
BANK = 'recovery/knowledge.json'
LEDGER = 'recovery/accepted.json'
RESEARCH = 'docs/RECOVERY_TOOLCHAIN_RESEARCH.md'
CONTROL = 'decomp/tests/delphi/RecordAddressTemporaries.dpr'
CONTROLS = {
    'address temporary': (CONTROL, 'Record address calculation; control explicitly uses {$O-}.'),
    'class storage': ('decomp/tests/delphi/class_storage/AlignedClasses.pas', 'Class field offsets and alignment.'),
    'set DCU': ('decomp/tests/delphi/dcu_sets/MaskConsumer.pas', 'Set declarations loaded from a dependency unit.'),
}


def sha(data):
    return sha256(data).hexdigest()


def read_blobs(head, paths, separate):
    specs = [head+':'+p for p in paths]
    if separate:
        return {p:subprocess.check_output(['git','cat-file','blob',s],cwd=ROOT) for p,s in zip(paths,specs)}
    stream = io.BytesIO(subprocess.run(['git','cat-file','--batch'],cwd=ROOT,check=True,
                        input=('\n'.join(specs)+'\n').encode(),capture_output=True).stdout)
    result = {}
    for p in paths:
        header = stream.readline().split()
        if len(header)!=3 or header[1]!=b'blob':
            raise ValueError('Snapshot lacks '+p)
        result[p] = stream.read(int(header[2]))
        if stream.read(1)!=b'\n':
            raise ValueError('Incomplete Git object '+p)
    return result


def declarations(raw, method):
    lines = raw.decode('latin1').splitlines()
    implementation = next(i for i,line in enumerate(lines) if line.strip().lower()=='implementation')
    routine = r'^\s*(?:class\s+)?(?:function|procedure|constructor|destructor)\s+'
    starts = [i for i,line in enumerate(lines) if i>implementation and re.match(routine+re.escape(method)+r'\b',line,re.I)]
    found = []
    for start in starts:
        end = next((i for i in range(start+1,len(lines)) if re.match(routine,lines[i],re.I)),len(lines))
        body = '\n'.join(lines[start:end])
        identifiers = {w.lower() for w in re.findall(r'\b[A-Za-z_]\w*',body)}
        storage = []
        for i,line in enumerate(lines):
            m = re.match(r'^\s*(\w+)\s*:\s*([A-Za-z_]\w*(?:\.\w+)*|array\s*\[.+\].+);\s*(?:\{.*\})?\s*$',line,re.I)
            if m and m[1].lower() in identifiers and (start<=i<end or len(m[1])>=5):
                storage.append(dict(name=m[1],line=i+1,declaration=line.strip(),
                                    indexed_use=bool(re.search(r'\b'+re.escape(m[1])+r'\s*\[',body,re.I))))
        counts = Counter(item['name'].lower() for item in storage)
        found.append(dict(line=start+1,end_before=end+1,storage_candidates=[
            item for item in storage if counts[item['name'].lower()]==1 or start<item['line']<=end],
            ambiguous_names=sorted(name for name,n in counts.items() if n>1)))
    return found


def lookup(label, symbol, separate=False, symptom=None, instructions=False):
    if label=='current':
        head = subprocess.check_output(['git','rev-parse','--verify','HEAD^{commit}'],cwd=ROOT,text=True).strip()
        archive = 'decomp/experiments/official-vcl-142/excluded.json'
    else:
        selection = next(s['selection'] for s in json.loads((HERE/'snapshots.json').read_bytes()) if s['label']==label)
        head, archive = selection['head'], selection['archive']
    if 'official-vcl-142/' not in archive:
        raise ValueError('This lookup supports the VCL142 archive')
    if not re.fullmatch(r'[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)+',symbol):
        raise ValueError('Use a qualified Pascal name')
    unit,method = symbol.split('.',1)
    # Select the exact paths from the historical inventories (case-insensitive Delphi units).
    base = [archive,BANK,LEDGER,REF+'manifest.json',CARRIER+'upstream.json',RESEARCH]
    files = read_blobs(head,base,separate)
    bank = json.loads(files[BANK])
    receipt, = [r for r in bank['refusals'] if r['path']==archive]
    if sha(files[archive])!=receipt['sha256']:
        raise ValueError('Historical refusal archive differs')
    ledger = json.loads(files[LEDGER])
    if bank['binary_sha256']!=ledger['binary_sha256']:
        raise ValueError('Historical binary identity differs')
    rows = [r for r in json.loads(files[archive]) if r['symbol'].lower()==symbol.lower()]
    manifest = json.loads(files[REF+'manifest.json'])
    upstream = json.loads(files[CARRIER+'upstream.json'])
    names = [n for n in upstream['source_files'] if n.lower()==unit.lower()+'.pas']
    references = [f for f in manifest['files'] if f['path'].lower()=='source/vcl/'+unit.lower()+'.pas']
    source = dict(status='unavailable',declarations=[])
    extra = []
    if len(names)==len(references)==1:
        name,ref = names[0],references[0]
        extra.extend([CARRIER+name,REF+ref['path'],REF+'license.txt'])
    reason = rows[0]['error'].partition(':')[0] if len(rows)==1 else None
    hints = lessons(bank,reason,symptom) if reason else []
    extra.extend(x['evidence'] for x in hints)
    control = CONTROLS.get(symptom) if rows else None
    if control:
        extra.append(control[0])
    extra = list(dict.fromkeys(extra))
    if extra:
        files.update(read_blobs(head,extra,separate))
    if len(names)==len(references)==1:
        refpath, carrier = REF+ref['path'], CARRIER+name
        raw = files[refpath]
        license_row, = [f for f in manifest['files'] if f['path']=='license.txt']
        if (sha(files[carrier])!=upstream['source_files'][name] or sha(raw)!=ref['sha256']
                or sha(files[REF+'license.txt']) != license_row['sha256']):
            raise ValueError('Source or license inventory mismatch')
        source = dict(status='exact' if raw==files[carrier] and upstream['sha256']==manifest['iso']['sha256']
                      else 'candidate revision; investigate adaptation',
                      project=manifest['distribution'],revision=manifest['iso']['sha256'],reference=refpath,
                      carrier=carrier,license=REF+'license.txt',copyright=next((s.strip(' {}') for s in
                      raw.decode('latin1').splitlines()[:25] if 'copyright' in s.lower()),None),
                      declarations=declarations(raw,method))
    hits = rows[0]['hits'] if len(rows)==1 else []
    owners = {f['va']:f['proof_sources'] for f in ledger['functions']}
    operands = [dict(ref,owner_proofs=owners.get(ref['target'],[]) if ref['kind']=='direct_call' else [])
                for hit in hits for ref in hit.get('refs',[])] if len(hits)==1 else []
    if len(rows)!=1 or len(hits)!=1:
        action = 'resolve archive ambiguity or missing native candidate'
    elif reason=='unresolved_address_identity':
        arrays = [item['name'] for d in source['declarations'] for item in d['storage_candidates']
                  if d['line']<item['line']<d['end_before'] and item['indexed_use']
                  and re.search(r':\s*array\s*\[',item['declaration'],re.I)]
        if '(image_memory)' in rows[0]['error'] and arrays:
            action = 'test local array candidate(s) '+', '.join(arrays)+' against MAP, element values and all reachable index bounds'
        elif '(image_memory)' in rows[0]['error']:
            action = 'inspect native reads and writers of the refused cell; compare with the candidate declarations and MAP'
        else:
            action = 'establish the refused target pair independently; inspect existing callee proofs'
    elif reason in ('body_size_differs','non_address_bytes_differ'):
        action = 'obtain first instruction difference and compiler context before selecting a source change'
    else:
        action = 'inspect archived CFG and checker profile; cause unresolved'
    body_proofs = owners.get(hits[0]['va'],[]) if len(hits)==1 else []
    if body_proofs:
        action = 'inspect the accepted proof already recorded for this native entry'
    result = dict(head=head,binary=ledger['binary_sha256'],symbol=symbol,reason=reason,rows=len(rows),
                candidates=[h['va'] for h in hits],error=rows[0]['error'] if len(rows)==1 else None,
                native_entry_proofs=body_proofs,operand_evidence_recorded=len(hits)==1 and 'refs' in hits[0],
                operands=operands,source=source,observed_lessons=hints,
                lesson_match='reason and supplied difference' if symptom else 'reason only; example may involve another operand kind',
                supplied_symptom=symptom,conditional_controls=[dict(path=control[0],scope=control[1],
                                           evidence=RESEARCH)] if control else [],
                next_action=action,source_credit=0,inputs={p:sha(b) for p,b in files.items()},
                git_commands=int(label=='current')+(len(files) if separate else 1+int(bool(extra))))
    if instructions:
        match = re.fullmatch(r'unresolved_address_identity: ([0-9a-f]+) -> ([0-9a-f]+) \(image_memory\)',
                             result['error'] or '',re.I)
        if match and len(hits)==1 and not body_proofs and source['status']=='exact':
            from instruction_trial import trial
            pair = tuple(int(a,16) for a in match.groups())
            plan = trial(rows[0],hits[0],pair,source,raw,method,result['binary'])
            result['instruction_trial'] = plan
            if plan.get('instructions'):
                result['inputs']['decomp/game/cossacks.exe'] = result['binary']
                result['next_action'] = plan['next_trial']
        else:
            result['instruction_trial'] = dict(status='unresolved',reason=action)
    return result


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('snapshot',choices=['current','click','setdown','forms','graphics'])
    p.add_argument('symbol')
    p.add_argument('--symptom',help='Observed first difference or a control topic: '+', '.join(CONTROLS))
    p.add_argument('--instructions',action='store_true',help='Join the refused operand to decoded native access and Pascal storage')
    a = p.parse_args()
    print(json.dumps(lookup(a.snapshot,a.symbol,symptom=a.symptom,instructions=a.instructions),indent=2))
