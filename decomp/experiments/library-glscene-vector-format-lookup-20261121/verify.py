"""Verify and install a batch of complete, independently named Delphi routines."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from datetime import datetime
import importlib.util
import json
from pathlib import Path
import re
import shutil
import struct
import sys
from time import perf_counter
from uuid import uuid4

ROOT=Path.cwd()
D=ROOT/'decomp'
P=D/'recovered'
HERE=Path(__file__).resolve().parent
VERIFIER=Path(__file__).resolve().read_bytes()
EXPERIMENTS=D/'experiments'
RTL=EXPERIMENTS/'fast-rtl-123'
IDR=EXPERIMENTS/'ui-synedit-20261116c/native-identities.map'
META=D/'reference/delphi_metadata.json'
CAT=D/'reference/library_matches.json'
sys.path.insert(0,str(D/'toolchain/c3'))
sys.path.insert(0,str(EXPERIMENTS/'shared-batch-proof-20261118'))

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    obj=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(obj)
    return obj

old=load('_local_delphi_bulk_rtl',RTL/'build.py')
from address_link import (LinkFailure, address_fields, ansi_literal, closed_cfg, decode, image_bytes, load_pe, prove_body,
                          relocation_types, replay_link, resource_string_identity, sha)
from call_bindings import import_thunks
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_ES, X86_REG_EDI, X86_REG_ESI, X86_REG_FS
from fixed_image import compile_pascal
from graph_link import code_symbols
from library_batch import map_entries
from recovery_seh import runtime_bindings
import d7_case_link

DISPATCH=EXPERIMENTS/'vcl-control-message-dispatch-20261118/verify.py'

CASE_FINALLY=EXPERIMENTS/'save-replay-19/case_finally.py'
CASE_COPY=D/'toolchain/c3/d7_case_copy_link.py'
CASE_PROFILES={d7_case_link.PROFILE:d7_case_link.__file__,
               'd7-guarded-dense-case-finally-v1':CASE_FINALLY,
               'd7-guarded-dense-case-copy-v1':CASE_COPY}
CASE_CHECKERS={d7_case_link.PROFILE:d7_case_link}


def case_checker(profile):
    if profile not in CASE_PROFILES:return None
    if profile not in CASE_CHECKERS:
        path=Path(CASE_PROFILES[profile])
        sys.path.insert(0,str(path.parent))
        try:
            checker=load('_bulk_case_'+path.stem,path)
        finally:
            sys.path.pop(0)
        assert checker.PROFILE==profile
        CASE_CHECKERS[profile]=checker
    return CASE_CHECKERS[profile]


FINALLY=0x404D1C
CLEAN=re.compile(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",re.S)
DECL=re.compile(r'(?im)^([ \t]*)(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)')
MAP_LABEL=re.compile(r'^\s*0001:[0-9a-f]+\s+(\S+)_([0-9a-f]{8})\s*$', re.I|re.M)
FINALLY_REGISTRATION = re.compile(rb'\x33([\xc0\xd2])\x55\x68(.{4})\x64\xff([\x30\x32])\x64\x89([\x20\x22])',re.S)
EXPANDED_FINALLY_REGISTRATION = re.compile(
    rb'\x33([\xc0\xc9\xd2])\x55\x68(.{4})\x64\xff([\x30-\x32])\x64\x89([\x20-\x22])',re.S)
UNLINK = bytes.fromhex('33c05a595964891068')
CONSTRUCTOR_GUARD = bytes.fromhex('84d2740883c4f0e8')
CONSTRUCTOR_POP = bytes.fromhex('648f0500000000')
VCL_GLOBALS=EXPERIMENTS/'official-vcl-142/object_globals.py'
VCL_GLOBAL_SOURCE=P/'pascal-vcl-107/Controls.pas'
BUTTON_STATE=EXPERIMENTS/'vcl-button-and-trackbar-state-20261120/proof.json'
VCL_PIN_DIR=VCL_GLOBALS.parent
MODULE_PROOF=EXPERIMENTS/'fast-rtl-123/proof.json'
GLYPH_RTTI=EXPERIMENTS/'action-dispatch-20261117/verify.py'
CONTNRS=D/'reference/delphi7/Source/Rtl/Common/Contnrs.pas'
LOCALE_SOURCE=P/'pascal-fast-sysutils-106/SysUtils.pas'
LOAD_STR=EXPERIMENTS/'imagelist-construction-20261118/verify.py'
SYSTEM_SOURCE=D/'reference/delphi7/Source/Rtl/Sys/System.pas'
RECT=D/'experiments/classes-geometry-20261118/proof.json'
DRAG_HOOKS=D/'experiments/vcl-drag-object-hooks-20261121/proof.json'
WIN_CONST=D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
MENU_TYPED=EXPERIMENTS/'fast-vcl-129/typed_defaults.py'
REGISTRY_SOURCE=D/'reference/delphi7/Source/Rtl/Common/Registry.pas'
MENU_FLAGS=EXPERIMENTS/'vcl-menu-inherited-flags-20261119/flags.py'
MENU_BIDI=EXPERIMENTS/'vcl-menu-bidi-20261119/overload.py'


def scoped_body(pe,at,upper,profile,runtime,helpers):
    """Check all Delphi cleanup envelopes, including handlers beyond an old index chunk."""
    size=profile['size']
    end=at+size
    if end>upper:raise LinkFailure('complete_body_exceeds_independent_bound')
    raw=image_bytes(pe,at,size)
    instructions=decode(raw,at)
    rows={i.address:i for i in instructions}
    if not raw.endswith(bytes.fromhex(profile['epilogue'])) or instructions[-1].mnemonic!='ret':
        raise LinkFailure('complete_body_epilogue_different')
    rels=relocation_types(pe)
    frames=[]
    allowed=set()
    prefix=lambda addr,n: raw[addr-at:addr-at+n]
    pointer=lambda addr: int.from_bytes(prefix(addr,4),'little')
    expanded=bool(profile.get('expanded_finally'))
    registrations=EXPANDED_FINALLY_REGISTRATION if expanded else FINALLY_REGISTRATION
    if profile.get('ebx_finally'):
        assert size==108 and raw[:10]==bytes.fromhex('558bec6a005333db5568')
        registrations=re.compile(rb'\x33(\xdb)\x55\x68(.{4})\x64\xff(\x33)\x64\x89(\x23)',re.S)

    for m in registrations.finditer(raw):
        reg=at+m.start()
        diff={b'\xc0':0,b'\xc9':1,b'\xd2':2,b'\xdb':3}[m[1]]
        if m[3][0]!=0x30+diff or m[4][0]!=0x20+diff or rels.get(reg+4)!=3 or reg not in rows:
            raise LinkFailure('finally_registration_and_relocation')
        handler=pointer(reg+4)
        j,b=rows.get(handler),rows.get(handler+5)
        if not j or not b or j.mnemonic!=b.mnemonic or j.mnemonic!='jmp' or j.size!=5 or b.size!=2:
            raise LinkFailure('finally_thunk_and_backjump')
        if j.operands[0].type!=X86_OP_IMM or j.operands[0].imm!=runtime or b.operands[0].type!=X86_OP_IMM:
            raise LinkFailure('finally_runtime_target')
        continuation=handler+7
        if expanded:
            cleanup=b.operands[0].imm
            endings=[]
            for match in re.finditer(re.escape(UNLINK),raw):
                unlink=at+match.start()
                successor=unlink+len(UNLINK)+4
                if not reg<unlink<cleanup<handler<continuation<end:continue
                if successor!=cleanup:
                    jump=rows.get(successor)
                    if not jump or jump.mnemonic!='jmp' or jump.operands[0].type!=X86_OP_IMM:
                        continue
                    if jump.operands[0].imm!=cleanup or successor>=cleanup:continue
                resume=pointer(unlink+len(UNLINK))
                if not continuation<=resume<end or resume not in rows:
                    continue
                if rels.get(unlink+9)!=3 or unlink not in rows:
                    continue
                endings.append((unlink,resume))
            if len(endings)!=1 or cleanup not in rows or continuation not in rows:
                raise LinkFailure('finally_independent_unlink_path')
            if prefix(handler-1,1)!=b'\xc3' or handler-1 not in rows:
                raise LinkFailure('finally_cleanup_return')
            unlink,resume=endings[0]
            if unlink+5 in allowed:raise LinkFailure('finally_unlink_shared_by_frames')
            frames.append(dict(registration=reg,unlink=unlink,cleanup=cleanup,handler=handler,
                               continuation=continuation,normal_return=resume,fs_register=diff))
            allowed.update((reg+8,reg+11,unlink+5))
            continue
        unlink_bytes=UNLINK+continuation.to_bytes(4,'little')
        if raw.count(unlink_bytes)!=1:raise LinkFailure('finally_unlink_is_ambiguous')
        unlink=at+raw.index(unlink_bytes)
        cleanup=unlink+len(unlink_bytes)
        if not reg<unlink<cleanup<handler<continuation<end or continuation not in rows or unlink not in rows:
            raise LinkFailure('finally_frame_boundaries')
        if rels.get(unlink+9)!=3 or b.operands[0].imm!=cleanup or prefix(handler-1,1)!=b'\xc3' or handler-1 not in rows:
            raise LinkFailure('finally_handler_ownership')
        frames.append(dict(registration=reg,unlink=unlink,cleanup=cleanup,handler=handler,continuation=continuation))
        allowed.update((reg+8,reg+11,unlink+5))
    if len(frames)!=profile['frames']:raise LinkFailure('finally_frame_count')
    for i,outer in enumerate(frames):
        for inner in frames[i+1:]:
            if not (outer['registration']<inner['registration']<inner['continuation']<=outer['unlink']
                    or outer['continuation']<=inner['registration']):
                raise LinkFailure('finally_crossing_registration')
    constructor=None
    if profile['constructor']:
        if raw.count(CONSTRUCTOR_GUARD)!=1 or raw.count(CONSTRUCTOR_POP)!=1:
            raise LinkFailure('constructor_envelope_count')
        opening=at+raw.index(CONSTRUCTOR_GUARD)
        pop=at+raw.index(CONSTRUCTOR_POP)
        a,b,branch=rows.get(opening+7),rows.get(pop-5),rows.get(pop-7)
        if not a or not b or not branch or opening not in rows or pop not in rows:
            raise LinkFailure('constructor_envelope_instruction_boundary')
        for ins,target in zip((a,b),helpers):
            if ins.mnemonic!='call' or ins.operands[0].type!=X86_OP_IMM or ins.operands[0].imm!=target:
                raise LinkFailure('constructor_runtime_target')
        if prefix(pop-7,2)!=b'\x74\x0f' or branch.operands[0].imm!=pop+10 or prefix(pop+7,3)!=b'\x83\xc4\x0c':
            raise LinkFailure('constructor_conditional_cleanup')
        flag=next((i for i in instructions if i.address+i.size==pop-7),None)
        grammar={b'\x84\xdb':(b'\x8b\xda',b'\x88\xd3'),bytes.fromhex('807dff00'):(bytes.fromhex('8855ff'),)}
        if profile.get('constructor_flag_at_ebp_minus_five'):
            assert profile['constructor'] and profile['frames']==3 and raw[32:38]==bytes.fromhex('8855fb8945fc')
            grammar[bytes.fromhex('807dfb00')]=(bytes.fromhex('8855fb'),)
        if profile.get('docktree_alloc'):
            assert profile['frames']==1 and size==358
            assert raw[21:30]==bytes.fromhex('894df48855fb8945fc')
            grammar[bytes.fromhex('807dfb00')]=(bytes.fromhex('8855fb'),)
        if flag is None or bytes(flag.bytes) not in grammar or not any(x in raw[a.address-at+5:pop-at] for x in grammar[bytes(flag.bytes)]):
            raise LinkFailure('constructor_saved_allocation_flag')
        if not opening<at+34 or not pop>end-42:
            raise LinkFailure('constructor_boundary_placement')
        allowed.add(pop)
        constructor=dict(allocation_guard=opening,release=pop,helpers=list(helpers),flag=flag.address)
    implicit_es = set()
    repeated={int(offset):count for offset,count in profile.get('implicit_es_rep_movsd',{}).items()}
    for offset in sorted(set(profile.get('implicit_es_movsd', [])) | set(repeated)):
        ins = rows.get(at+offset)
        count=repeated.get(offset)
        grammar=(bytes.fromhex('f3a5'),'rep movsd') if count else (bytes.fromhex('a5'),'movsd')
        if count:
            assert count in (8,16) and raw[offset-5:offset]==b'\xb9'+count.to_bytes(4,'little')
        if (not ins or (bytes(ins.bytes),ins.mnemonic)!=grammar
                or len(ins.operands)!=2 or any(op.type!=X86_OP_MEM or op.size!=4 for op in ins.operands)):
            raise LinkFailure('record_copy_movsd_abi')
        dst,src = [op.mem for op in ins.operands]
        if ((dst.segment,dst.base,dst.index,dst.disp)!=(X86_REG_ES,X86_REG_EDI,0,0)
                or (src.segment,src.base,src.index,src.disp)!=(0,X86_REG_ESI,0,0)):
            raise LinkFailure('record_copy_movsd_operands')
        implicit_es.add((at+offset,X86_REG_ES))
    actual={(i.address,o.mem.segment) for i in instructions for o in i.operands
            if o.type==X86_OP_MEM and o.mem.segment}
    if actual!={(a,X86_REG_FS) for a in allowed}|implicit_es:
        raise LinkFailure('unowned_segment_access')
    fields=address_fields(instructions,at,pe)
    closed_cfg(instructions,at,fields,(runtime,) if frames else ())
    return raw,dict(profile='scoped_D7_registered_cleanup',entry=at,end=end,upper=upper,frames=frames,
                    constructor=constructor,instructions=[[i.address-at,i.size] for i in instructions],
                    fields=[vars(f) for f in fields])


def read(path):
    return json.loads(path.read_bytes())


def encoded(obj):
    return (json.dumps(obj,indent=2,sort_keys=True)+'\n').encode()


def normalize(name):
    parts=name.lower().split('.')
    if parts[0].startswith('osw'):parts[0]='gl'+parts[0][3:]
    return '.'.join('tgl'+part[4:] if part.startswith('tosw') else part for part in parts)


def adapted_gutter_read_view(text):
    end=re.search(r'(?m)^implementation\b',text).end()
    index=end+re.search(r'(?m)^uses\s+',text[end:]).end()
    text=text[:index]+'SynGutterMarkViews, '+text[index:]
    a=text.index('procedure TCustomSynEdit.PaintGutter(')
    b=text.index('procedure TCustomSynEdit.PaintTextLines(',a)
    prior=text[a:b]
    assert prior.count('Marks.Count')==3 and prior.count('Marks[cMark]')==4
    new=prior.replace('aMark: TSynEditMark;','aMark: TSynGutterMarkView;')
    new=new.replace('Marks.Count','TSynGutterMarkListView(Marks).Count')
    new=new.replace('Marks[cMark]','TSynGutterMarkListView(Marks)[cMark]')
    rows=[]
    for line in (text[:a]+new+text[b:]).splitlines():
        whitespace=re.match(r'[ \t]*',line)[0]
        if ' \t' in whitespace:line=whitespace.expandtabs(8)+line[len(whitespace):]
        rows.append(line.rstrip())
    return '\n'.join(rows).rstrip()+'\n'


GUTTER_REPORTS={
    'native_editor':EXPERIMENTS/'synedit-editing-20261115/proof.json',
    'native_row':EXPERIMENTS/'fast-synedit-126/proof.json',
    'native_rectangle':EXPERIMENTS/'classes-geometry-20261118/proof.json',
    'native_math':EXPERIMENTS/'delphi-stock-rtl-properties-20261120/proof.json',
}


def inputs(path):
    reference=RTL/'inputs-sha256.json'
    pins=read(reference)
    for name,digest in pins.items():
        assert sha((D/name).read_bytes())==digest,name
    extra=[reference,IDR,META,CAT,Path(__file__).resolve(),path,
           EXPERIMENTS/'shared-batch-proof-20261118/call_bindings.py']
    policy=read(path)
    if policy.get('vcl_storage'):
        extra.extend((VCL_GLOBALS,VCL_GLOBAL_SOURCE,BUTTON_STATE))
    if policy.get('vcl_assets'):
        extra.extend((MODULE_PROOF,GLYPH_RTTI,CONTNRS,LOCALE_SOURCE,LOAD_STR,LOAD_STR.with_name('inputs-sha256.json'),SYSTEM_SOURCE))
        extra.extend(VCL_PIN_DIR/file for file in (
            'syslocale.py','multimon_state.py','theme_state.py','native-idr-evidence.map'))
    if policy.get('mark_gutter'):
        source,donor=(policy['mark_gutter'][k] for k in ('source','donor'))
        extra.extend((P/source['path'],P/donor['path']))
    if policy.get('gutter_terminal_map'):
        extra.extend(GUTTER_REPORTS.values())
        extra.extend((P/'pascal-synedit78/upstream/SynEditMiscProcs.pas',EXPERIMENTS/'synedit-78/proof.json'))
    if policy.get('gl_aliases'):
        extra.append(GLYPH_RTTI)
    if policy.get('vcl_literals'):
        extra.extend((RECT,DRAG_HOOKS,WIN_CONST))
    for row in policy['candidates']:
        mode=row.get('cfg')
        if mode in CASE_PROFILES:
            extra.append(Path(CASE_PROFILES[mode]))
            if mode!=d7_case_link.PROFILE:
                extra.append(CASE_FINALLY.with_name('case_finally_envelope.py'))
    if policy.get('vcl_exception'):
        extra.append(D/'reference/delphi7/Source/Rtl/Common/Classes.pas')
    if policy.get('font_carrier'):
        anchor=EXPERIMENTS/'synedit-font-and-highlighter-data-20261120'
        record=anchor/'inputs-sha256.json'
        extra.extend((anchor/'verify.py',record))
        for path,digest in read(record).items():
            assert sha((D/path).read_bytes())==digest,path
    if policy.get('typed_multimon'):
        extra.extend((VCL_PIN_DIR/'multimon_state.py',VCL_PIN_DIR/'native-idr-evidence.map',
                      P/'pascal-vcl-142/MultiMon.pas'))
    if policy.get('help_manager'):
        extra.append(P/'pascal-library-frame-help-20261121/HelpIntfs.pas')
    if policy.get('taskbar_message'):
        extra.extend((EXPERIMENTS/'vcl-forms-window-startup-20261119/forms_startup.py',
                      P/'pascal-fast-vcl-109/Forms.pas'))
    if policy.get('palette16'):
        extra.extend((EXPERIMENTS/'vcl-palette-sparse-list-20261119/definitions.py',
                      EXPERIMENTS/'controls-paired-20261119/trial.py',
                      P/'pascal-library-retained-vcl-20261121/Graphics.pas'))
    if policy.get('stock_platform'):
        extra.extend((VCL_PIN_DIR/'extra_anchors.py',VCL_PIN_DIR/'proof.json',LOCALE_SOURCE))
    if policy.get('combo_guid'):
        extra.extend((D/'reference/delphi7/Source/Rtl/Win/ShlObj.pas',P/'pascal-fast-vcl-109/ComCtrls.pas'))
    if policy.get('focus_messages'):
        extra.append(P/'pascal-fast-vcl-109/Forms.pas')
    if policy.get('indy_exception'):
        extra.extend((P/'pascal-fast-script-98ab/IdStack.pas',P/'pascal-fast-script-98ab/IdStackWindows.pas'))
    if policy.get('newstyle_controls'):
        extra.extend((VCL_GLOBAL_SOURCE,IDR,VCL_PIN_DIR/'extra_anchors.py',VCL_PIN_DIR/'proof.json'))
    if policy.get('resource_only'):
        extra.extend((MODULE_PROOF,LOAD_STR,LOAD_STR.with_name('inputs-sha256.json')))
    if policy.get('forms_globals'):
        extra.extend((VCL_GLOBALS,VCL_GLOBAL_SOURCE))
    if policy.get('forms_object_instance'):
        extra.append(P/'pascal-fast-vcl-109/Forms.pas')
    if policy.get('dock_flag'):
        extra.append(P/'pascal-vcl-107/Controls.pas')
    if policy.get('shortcut_stack'):
        extra.extend((MENU_TYPED,P/'pascal-fast-vcl-117/Menus.pas',
                      EXPERIMENTS/'fast-vcl-129/native-identities.map'))
    if policy.get('registry_create'):
        extra.append(REGISTRY_SOURCE)
    if policy.get('menu_helpers'):
        extra.extend((MENU_FLAGS,MENU_BIDI,VCL_GLOBALS,VCL_GLOBAL_SOURCE,
                      EXPERIMENTS/'vcl-property-and-named-methods-20261118/verify.py',
                      EXPERIMENTS/'network-sockets-20261115/verify.py',
                      P/'pascal-fast-vcl-129/Menus.pas',P/'pascal-fast-vcl-117/Menus.pas'))
    if any('dispatch' in row for row in policy['candidates']):
        if any(row.get('dispatch',{}).get('style')=='dmt' for row in policy['candidates']):
            extra.append(DISPATCH)
    extra.extend(P/q['original']['path'] for q in policy.get('variant_sources',[]))
    extra.extend(ROOT/row['incoming']['proof'] for row in policy['candidates'] if row.get('incoming'))
    if any(row.get('incoming',{}).get('mdi_callback') for row in policy['candidates']):
        extra.extend((EXPERIMENTS/'vcl-form-dispatch-20261120/form_dispatch.py',
                      P/'pascal-vcl-142/Forms.pas'))

    extra.extend(ROOT/row['nested_owner']['report'] for row in policy['candidates'] if row.get('nested_owner'))
    if any(row.get('reference_system_body') for row in policy['candidates']):
        extra.append(SYSTEM_SOURCE)
    if policy.get('dialog_tables'):
        extra.append(P/'pascal-vcl-142/Dialogs.pas')
    if policy.get('tnt_data'):
        frozen=EXPERIMENTS/'tnt-application-message-20261119/inputs-sha256.json'
        extra.extend((frozen, EXPERIMENTS/'ui-unicode-20261116c/proof.json'))
        for name,digest in read(frozen).items():
            assert sha((D/name).read_bytes())==digest,name
    if policy.get('menu_data'):
        extra.extend((LOCALE_SOURCE,RTL/'typed_locale.py',RTL/'native-identities.map',VCL_PIN_DIR/'proof.json',
                      EXPERIMENTS/'vcl-popup-menu-and-hotkeys-20261120/popup_menu.py',
                      EXPERIMENTS/'tnt-unicode-registration-20261119/registration.py',
                      EXPERIMENTS/'ansi-menu-comparison-20261118/strip_hotkey.py'))
    extra.extend(D/file for file in policy.get('donor_files',[]))
    extra.extend(D/file for file in policy.get('leaf_donors',[]))
    extra.extend(D/file for file in policy.get('retarget_donors',[]))
    return {**pins, **{x.relative_to(D).as_posix():sha(x.read_bytes()) for x in extra}}


def compile_sources(home,seed,manifest):
    cfg=old.settings(manifest)
    for key in ('source_directory','entry_point','output_image'):
        cfg[key]=seed[key]
    for key in ('unit_directories','unit_search_policy'):
        if key in seed:cfg[key]=seed[key]
    for key in ('compiler_sha256','compiler_profile','libraries','compiler_support'):
        expected=seed.get(key)
        if key=='compiler_profile' and expected is None:continue
        if isinstance(expected,list):
            assert all(a['sha256']==b['sha256'] and Path(a['path'])==P/b['path']
                       for a,b in zip(cfg[key],expected)) and len(cfg[key])==len(expected)
        else:
            assert cfg[key]==expected
    for row in seed['sources']:
        dest=home/row['path']
        dest.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(P/row['path'],dest)
        assert sha(dest.read_bytes())==row['sha256']
    started=perf_counter()
    compile_for_profile=(old.base.carrier_compile.compile_carrier if seed.get('compiler_profile') else compile_pascal)
    c=compile_for_profile(home,cfg)
    mp=home/cfg['source_directory']/'build'/Path(cfg['entry_point']).with_suffix('.map')
    return c,mp.read_text(encoding='latin1'),perf_counter()-started


def free_ranges(spec,manifest,ledger,claims,replay):
    accepted=[tuple(span) for row in ledger['functions']
              if not replay or spec['receipt'] not in row['proof_sources'] for span in row['ranges']]
    installed=[(row['va'],row['va']+row['size']) for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if not replay or layer.get('module')!=spec['module'] for row in layer['functions']]
    active=[tuple(span) for c in claims if c['status'] in ('active','publishing')
            for target in c['targets'] for span in target['ranges']]
    spans=[]
    for lo,hi in sorted([*accepted,*installed,*active]):
        if spans and lo<=spans[-1][1]:spans[-1]=(spans[-1][0],max(spans[-1][1],hi))
        else:spans.append((lo,hi))
    ends=[hi for _,hi in spans]
    return lambda a,b:(pos:=bisect_right(ends,a))==len(spans) or b<=spans[pos][0]


def source_ownership(path, symbol, source_lines):
    text=CLEAN.sub(lambda m:'\n'*m[0].count('\n'),(P/path).read_text(encoding='latin1'))
    implementation=re.search(r'^\s*implementation\b',text,re.I|re.M)
    if not implementation:raise LinkFailure('source_without_implementation')
    heads=list(DECL.finditer(text,implementation.end()))
    want=symbol.partition('.')[2].lower()
    matched,stack=[],[]
    for i,head in enumerate(heads):
        level=len(head[1].expandtabs(4))
        while stack and level<=stack[-1][0]:stack.pop()
        parent=stack[-1][1]+'.' if stack and level>0 else ''
        name=parent+head[2]
        stack.append((level,name))
        if name.lower()!=want:continue
        end=next((h.start() for h in heads[i+1:] if len(h[1].expandtabs(4))<=level),len(text))
        lo=text.count('\n',0,head.start())+1
        hi=text.count('\n',0,end)
        if not source_lines or not all(lo<=line<=hi for line in source_lines):continue
        body=text[head.end():end]
        if re.search(r'\b(?:asm|assembler|external|forward)\b',body,re.I):continue
        if not re.search(r'\bbegin\b',body,re.I):continue
        if re.search(r'\bbegin\s*(?:(?:Result\s*:=\s*(?:nil|0|False|\x27\x27))\s*;\s*)?end;\s*$',body,re.I):continue
        boundary=re.search(r'(?im)^\s*(?:var|const|type|label|begin|procedure|function)\b',body)
        signature=head[0]+(body[:boundary.start()] if boundary else body.split(';',1)[0]+';')
        matched.append(dict(path=path,lines=[lo,hi],map_lines=sorted(set(source_lines)),
                            signature=' '.join(signature.split()),nested_parent=parent.rstrip('.')))
    if len(matched)!=1:raise LinkFailure('unconfirmed_source_map_owner',repr(matched))
    return matched[0]


def identity_inventory(native,catalog):
    by_name=defaultdict(set)
    for name,va in MAP_LABEL.findall(IDR.read_text(encoding='latin1')):
        by_name[name.lower()].add(int(va,16))
    for row in catalog:
        for name in row['names']:
            if '.' in name and not re.search(r'(^|\.)sub_[0-9a-f]+$',name,re.I):
                by_name[name.lower()].add(row['va'])
    rtl=read(CAT)
    assert rtl['input_sha256']==sha(native.__data__)
    for row in rtl['matches']+rtl['identities']:
        by_name[row['symbol'].lower()].add(int(row['address'],16))
    return by_name


def admitted_incoming_owner(native,row,ledger):
    witness=row['incoming']
    origin=(ROOT/witness['proof']).resolve()
    assert origin.is_relative_to(EXPERIMENTS) and origin.name=='proof.json'
    receipt=read(origin)
    assert receipt['pins']['binary_sha256']==sha(native.__data__)
    root=witness['parent']
    previous,=[item for item in ledger['functions'] if item['va']==root]
    assert witness['proof'] in previous['proof_sources']
    parent,=[item for item in receipt['functions'] if item['va']==root and item['status']=='full_pascal_exact']
    raw=image_bytes(native,root,parent['size'])
    assert sha(raw)==parent['native_sha256'] and previous['ranges']==[[root,root+parent['size']]]
    edge,=[q for q in parent['patches'] if q['offset']==witness['offset']]
    assert edge['evidence']=='pinned_symbol_binding'
    if witness.get('mdi_callback'):
        assert origin==EXPERIMENTS/'vcl-form-dispatch-20261120/proof.json'
        assert parent['symbol']=='Forms.TCustomForm.CreateWnd'
        assert row['symbol']=='forms.tcustomform.clientwndproc' and row['va']==0x476240
        assert root==4682496 and edge['offset']==222 and edge['width']==4
        assert not edge['relative'] and edge['kind']=='image_immediate'
        assert raw[220:222]==bytes.fromhex('5368') and raw[226]==0xe8
        call,=decode(raw[226:231],root+226)
        assert call.mnemonic=='call' and call.operands[0].imm==0x42f464
        source=(P/'pascal-vcl-142/Forms.pas').read_text(encoding='latin1')
        assert 'Classes.MakeObjectInstance(ClientWndProc)' in source
        table=[q for q in parent['patches'] if q['offset']==227 and q['native_target']==0x42f464]
        assert len(table)==1 and table[0]['evidence']=='pinned_symbol_binding'
        assert relocation_types(native).get(root+222)==3
    else:
        assert edge['relative'] and edge['kind']=='relative_branch'

    assert edge['native_target']==row['va'] and edge['compiled_target']==row['compiled_va']
    assert raw[edge['offset']:edge['offset']+edge['width']].hex()==edge['native_field_hex']
    assert sha(image_bytes(native,row['va'],row['size']))==row['native_sha256']
    return dict(kind='admitted_Delphi_caller_and_compiled_callee',proof=witness['proof'],root=root,
                parent_compiled=parent['compiled_va'],parent_size=parent['size'],
                parent_hash=parent['compiled_sha256'],edge=edge)


def accepted_lexical_owner(native,row,ledger):
    owner=row['nested_owner']
    path=(ROOT/owner['report']).resolve()
    assert path.is_relative_to(EXPERIMENTS) and path.name=='proof.json'
    proof=read(path)
    assert proof['pins']['binary_sha256']==sha(native.__data__)
    va=owner['parent']
    parent,=[q for q in proof['functions'] if q['va']==va and q['status']=='full_pascal_exact']
    admitted,=[q for q in ledger['functions'] if q['va']==va]
    assert owner['report'] in admitted['proof_sources']
    assert admitted['ranges']==[[va,va+parent['size']]]
    assert sha(image_bytes(native,va,parent['size']))==parent['native_sha256']
    child,=[q for q in parent['bindings'].values()
            if q['kind']=='fully_replayed_lexical_Delphi_child' and q['link']['native_va']==row['va']]
    link=child['link']
    assert child['parent']==[parent['compiled_va'],parent['va']]
    assert any(x['relative'] and x['native_target']==row['va'] and x['compiled_target']==link['compiled_va']
               for x in parent['patches'])
    assert row['size']==link['size'] and row['source']==child['source']['path']
    assert row['va']+row['size']<=parent['va']
    assert sha(image_bytes(native,row['va'],row['size']))==link['native_sha256']
    base=child['source']['nested_parent']
    unit,_,name=row['symbol'].partition('.')
    expected=unit+'.'+base+'.'+name
    assert row['lexical_symbol'].lower()==expected.lower()
    return dict(kind='admitted_lexical_caller',receipt=owner['report'],parent=va,
                source=child['source'],link=link)


def parent_identity(pe,table,relocs):
    cell=old.prior.ptr(pe,table-36)
    assert relocs.get(table-36)==relocs.get(cell)==3
    parent=old.scene.class_identity(pe,old.prior.ptr(pe,cell))
    assert parent
    name=parent['name'].lower()
    return 'tgl'+name[4:] if name.startswith('tosw') else name


def dispatch_target(pe,table,selector,style,relocs):
    if style=='vmt':
        cell=table+selector
        assert relocs.get(cell)==3
        return old.prior.ptr(pe,cell)
    assert style=='dmt'
    parser=load('_bulk_native_dispatch',DISPATCH)
    return parser.dmt(pe,table,relocs)[selector]['va']



def gutter_mark_native_owners(native,rows,info,settings):
    rr=relocation_types(native)
    classes={q['name']:q for q in info['classes'] if q['name'] in ('TCustomSynEdit','TSynEditMark','TSynEditMarkList')}
    native_editor=classes['TCustomSynEdit']
    assert native_editor['vmt']==settings['editor_vmt']==0x8AA3A4 and native_editor['size']==1080
    assert dispatch_target(native,native_editor['vmt'],224,'vmt',rr)==0x8ADC18
    owner=[]
    for kind,size,parent in (('TSynEditMark',28,'tobject'),('TSynEditMarkList',32,'tlist')):
        item=classes[kind]
        assert item['size']==size
        body=old.scene.class_identity(native,item['vmt'])
        assert body['instance_size']==size and body['name']==kind
        assert parent_identity(native,item['vmt'],rr)==parent
        owner.append(body)
    donor=P/settings['donor']['path']
    assert sha(donor.read_bytes())==settings['donor']['sha256']
    main=donor.read_text(encoding='latin1')
    for expected in ('TSynEditMarkList = class(TList)','fLine, fChar, fImage: Integer;',
                     'fEdit: TCustomSynEdit;', 'fVisible: boolean;', 'fInternalImage: boolean;',
                     'fBookmarkNum: integer;', 'result := inherited Get(Index);'):
        assert expected in main
    specs={r['va']:r for r in rows}
    common={0x8BD0F4:(18,0x8BD108,'5e5bc3'),0x8ADA78:(382,0x8ADC18,'c3'),
            0x8ADC18:(2067,0x8AE448,'5f5e5b8be55dc20400'),
            0x8A33F8:(521,0x8A3604,'5e5b8be55dc20c00')}
    assert set(specs)<=set(common)
    for va in common.keys()-specs.keys():
        z,hi,suffix=common[va]
        profile=dict(size=z,frames=0,constructor=False,epilogue=suffix)
        if va==0x8ADC18:profile.update(frames=3,expanded_finally=True,implicit_es_movsd=[378,379,380,381])
        specs[va]=dict(va=va,size=z,native_upper=hi,scoped_cleanup=profile)
    result={}
    scopes={}
    for va,row in specs.items():
        data,graph=scoped_body(native,va,row['native_upper'],row['scoped_cleanup'],FINALLY,())
        scopes[va]=(data,graph)
    data,graph=scopes[0x8ADC18]
    for va,offsets in ((0x8BD0F4,[1570,1656,1725,1805]),(0x8ADA78,[1674,1823]),(0x8A33F8,[154])):
        assert [r['offset'] for r in graph['fields'] if r['target']==va and r['relative']]==offsets
        assert all(data[off-1]==0xE8 for off in offsets)
    assert data[1476:1480]==bytes.fromhex('83780800')
    assert data[1543:1546]==data[1702:1705]==bytes.fromhex('8b5808')
    assert data[1576:1580]==data[1731:1735]==bytes.fromhex('807f1400')
    for va,(body,cfg) in scopes.items():
        result[va]=dict(kind='typed_SynEdit_gutter_and_mark_owners',gutter_vmt=native_editor['vmt'],slot=224,
            native_sha256=sha(body),native_owned_mark_types=owner,native_cfg=cfg,
            original_layout={'line':4,'visibility':20,'marks_count':8})
    return result

def native_dispatch_owner(native,row,metadata,relocs):
    evidence=row['dispatch']
    table=evidence['vmt']
    native_class=evidence['class'].lower()
    canonical='tgl'+native_class[4:] if native_class.startswith('tosw') else native_class
    assert row['symbol'].split('.')[1].lower()==canonical
    if 'compiled_class' in evidence:
        assert evidence['compiled_class'].lower()==canonical
    meta,=[c for c in metadata['classes'] if c['name']==evidence['class']]
    assert meta['vmt']==table and meta['size']==evidence['width']
    identity=old.scene.class_identity(native,table)
    assert identity and identity['name']==meta['name'] and identity['instance_size']==meta['size']
    assert relocs.get(table-76)==3 and old.prior.ptr(native,table-76)==table
    assert dispatch_target(native,table,evidence['slot'],evidence['style'],relocs)==row['va']
    if evidence['style']=='vmt':
        if evidence['slot']==-4:
            assert row['symbol'].lower().endswith('.destroy')
        else:
            assert any(q['address']==row['va'] and q['offset']==evidence['slot']
                       for q in meta['virtual_methods'])
    assert sha(image_bytes(native,row['va'],row['size']))==evidence['native_sha256']
    return identity


from capstone import Cs, CS_ARCH_X86, CS_MODE_32
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_EAX
from struct import unpack
command_decoder=Cs(CS_ARCH_X86,CS_MODE_32)
command_decoder.detail=True
COMMAND_WORD_MASK=0xffffffff

def select_command(pe, start, upper, cmd, relocs):
    assert 0 <= cmd <= 65535
    assert image_bytes(pe,start+26,5)==bytes.fromhex('8bda8945fc')
    assert image_bytes(pe,start+67,3)==bytes.fromhex('0fb7c3')
    pc, eax = start+70, cmd
    trace=[]
    for _ in range(48):
        assert start+70 <= pc < upper and pc not in [r[0] for r in trace]
        ins=next(command_decoder.disasm(image_bytes(pe,pc,min(16,upper-pc)),pc,count=1))
        m, op = ins.mnemonic, ins.operands
        trace.append((pc,ins.bytes.hex(),m,ins.op_str))
        if ins.bytes==bytes.fromhex('8b45fc'):
            return pc,trace
        pc+=ins.size
        if m in ('cmp','sub','add','dec'):
            assert op[0].type==X86_OP_REG and op[0].reg==X86_REG_EAX
            rhs=1 if m=='dec' else op[1].imm & COMMAND_WORD_MASK
            assert m=='dec' or op[1].type==X86_OP_IMM
            add=m=='add'
            res=((eax+rhs) if add else (eax-rhs)) & COMMAND_WORD_MASK
            if m!='dec':
                cf=eax+rhs>COMMAND_WORD_MASK if add else eax<rhs
            zf=(res==0)
            sf=bool(res & 0x80000000)
            of=bool(((~(eax^rhs) if add else (eax^rhs)) & (eax^res)) & 0x80000000)
            if m!='cmp': eax=res
        elif m.startswith('j') and op[0].type==X86_OP_IMM:
            if m=='jmp' or {'je':zf,'jne':not zf,'jg':not zf and sf==of,'jge':sf==of,
                'jl':sf!=of,'jle':zf or sf!=of,'ja':not cf and not zf,'jae':not cf,
                'jb':cf,'jbe':cf or zf}[m]:
                pc=op[0].imm
        elif m=='jmp' and op[0].type==X86_OP_MEM:
            mem=op[0].mem
            assert not mem.base and not mem.segment and mem.index==X86_REG_EAX and mem.scale==4
            cell=mem.disp+4*eax
            assert start+70<=cell<=upper-4 and relocs.get(cell)==3 and relocs.get(ins.address+ins.disp_offset)==3
            pc,=unpack('<I',image_bytes(pe,cell,4))
            trace.append((cell,hex(pc),'table',''))
        else: raise AssertionError(trace)
    raise AssertionError(trace)


COMMAND_SOURCE = 'pascal-synedit78/upstream/SynEdit.pas'
COMMAND_VMT = 0x8AA3A4
EXECUTE_COMMAND = 0x8B59C8
HIGH_LIGHTER_SETTER = 0x8B531C
COMMAND_CASES = {
    0x8BA028: ('ecTab', 612, 'DoTabKey'),
    0x8BAD44: ('ecBlockIndent', 610, 'DoBlockIndent'),
    0x8B37D0: ('ecRedo', 602, 'Redo'),
    0x8BB080: ('ecBlockUnindent', 611, 'DoBlockUnindent'),
    0x8BA62C: ('ecShiftTab', 613, 'DoShiftTabKey'),
}
COMMAND_CHILDREN = {
    0x8A6A38: (0x8BA028, 530, 'synedittextbuffer.tsyneditundolist.addchange'),
    0x8B36E0: (0x8BAD44, 441, 'synedit.tcustomsynedit.insertblock'),
    0x8B3720: (0x8B37D0, 483, 'synedit.removegroupbreak'),
}


def command_cases(pe, start, end, relocs, paint_lock):
    source=(P/COMMAND_SOURCE).read_text(encoding='latin1')
    keys=(P/Path(COMMAND_SOURCE).with_name('SynEditKeyCmds.pas')).read_text(encoding='latin1')
    assert 'TSynEditorCommand = type word;' in keys
    assert 'procedure TCustomSynEdit.ExecuteCommand(Command: TSynEditorCommand;' in source
    assert image_bytes(pe,start+45,3)==bytes.fromhex('8b45fc')
    call,=decode(image_bytes(pe,start+48,5),start+48)
    assert call.mnemonic=='call' and call.operands[0].imm==paint_lock
    assert image_bytes(pe,paint_lock,7)==bytes.fromhex('ff8060020000c3')
    assert image_bytes(pe,start+53,3)==bytes.fromhex('33d255')
    assert image_bytes(pe,start+61,6)==bytes.fromhex('64ff32648922')
    selected={}
    for va,(name,number,callee) in COMMAND_CASES.items():
        assert re.search(rf'(?m)^\s*{name}\s*=\s*{number};',keys)
        assert re.search(rf'(?m)^\s*{name}:\s*(?:begin\s+)?if not ReadOnly then {callee};',source)
        arm,trace=select_command(pe,start,end,number,relocs)
        assert image_bytes(pe,arm,14)==bytes.fromhex('8b45fc8b10ff92d400000084c00f')
        assert image_bytes(pe,arm+14,1)==b'\x85'
        assert image_bytes(pe,arm+19,3)==bytes.fromhex('8b45fc')
        skip,=decode(image_bytes(pe,arm+13,6),arm+13)
        assert skip.mnemonic=='jne' and skip.operands[0].imm==end
        site=arm+22
        action,exit_arm=decode(image_bytes(pe,site,10),site)
        assert action.mnemonic=='call' and exit_arm.mnemonic=='jmp' and exit_arm.operands[0].imm==end
        selected[va]=dict(vmt_slot=312,selector=number,selector_name=name,
                          execute_command=start,operand=site+1,target=action.operands[0].imm,
                          path=trace)
    return selected


def admitted_command_anchor(pe, va, path, ledger, symbol):
    filename=EXPERIMENTS/path/'proof.json'
    document=read(filename)
    proof,=[r for r in document['functions'] if r['va']==va and r['status']=='full_pascal_exact']
    row,=[r for r in ledger['functions'] if r['va']==va]
    assert document['pins']['binary_sha256']==sha(pe.__data__)
    assert filename.relative_to(ROOT).as_posix() in row['proof_sources']
    assert row['ranges']==[[va,va+proof['size']]]
    assert (proof.get('map_symbol') or proof['symbol']).lower()==symbol
    assert sha(image_bytes(pe,va,proof['size']))==proof['native_sha256']
    return proof


def command_edge(pe, parent, offset):
    image=image_bytes(pe,parent+offset-1,5)
    ins,=decode(image,parent+offset-1)
    assert ins.mnemonic=='call'
    return ins.operands[0].imm


def command_native_owners(pe, spec, ledger, catalog):
    relocs=relocation_types(pe)
    vmt=old.scene.class_identity(pe,COMMAND_VMT)
    assert vmt and vmt['name']=='TCustomSynEdit' and vmt['instance_size']==1080
    assert dispatch_target(pe,COMMAND_VMT,312,'vmt',relocs)==EXECUTE_COMMAND
    known=admitted_command_anchor(pe,0x8ACABC,'synedit-78',ledger,'synedit.tcustomsynedit.incpaintlock')
    assert known['size']==7
    paths=command_cases(pe,EXECUTE_COMMAND,0x8B7E0C,relocs,0x8ACABC)
    for va,path in paths.items():
        assert path['target']==va
    callback=admitted_command_anchor(pe,HIGH_LIGHTER_SETTER,'synedit-wordwrap-more-20261117',
                                      ledger,'synedit.tcustomsynedit.sethighlighter')
    edges=[r for r in callback['link_proof']['patches'] if r['native_target']==0x8B9B28]
    assert [(r['offset'],r['kind']) for r in edges]==[(22,'image_immediate'),(50,'image_immediate'),(89,'relative_branch')]
    assert command_edge(pe,HIGH_LIGHTER_SETTER,89)==0x8B9B28
    paths[0x8B9B28]=dict(kind='admitted_Highlighter_setter_callback',
                         setter=HIGH_LIGHTER_SETTER,operand=HIGH_LIGHTER_SETTER+89,patches=edges)
    for va,(parent,offset,symbol) in COMMAND_CHILDREN.items():
        assert command_edge(pe,parent,offset)==va
        paths[va]=dict(kind='typed_call_from_SynEdit_command',symbol=symbol,parent=parent,
                       root=paths[parent],operand=parent+offset)
    native_entries={item['va'] for item in catalog if item['names'] or item['ranges']}
    for row in spec['candidates']:
        if not row.get('synedit_command'):continue
        va=row['va']
        end=va+row['size']
        assert va in paths and va in native_entries
        assert row['native_upper'] in native_entries and end<=row['native_upper']
        assert not any(va<other<end for other in native_entries)
    return paths



VECTOR_SOURCE='pascal-fast-script-98ac/GLVectorFileObjects.pas'
VECTOR_LIST=0x4F6F8C
VECTOR_NATIVE={
    'glvectorfileobjects.getvectorfileformats':0x4F7094,
    'glvectorfileobjects.registervectorfileformat':0x4F70B4,
    'glvectorfileobjects.tvectorfileformatslist.add':0x4F7108,
}


def vector_storage_scope(pe, getter, table, relocs):
    info=old.scene.class_identity(pe,table)
    assert info and info['name']=='TVectorFileFormatsList'
    assert parent_identity(pe,table,relocs)=='tpersistentobjectlist'
    code=image_bytes(pe,getter,32)
    assert code[:2]==bytes.fromhex('833d') and code[6:12]==bytes.fromhex('007511b201a1')
    assert all(relocs.get(getter+x)==3 for x in (2,12,22,27))
    cell=old.prior.ptr(pe,getter+2)
    assert all(old.prior.ptr(pe,getter+x)==cell for x in (22,27))
    assert old.prior.ptr(pe,getter+12)==table-76
    assert relocs.get(table-76)==3 and old.prior.ptr(pe,table-76)==table
    sec=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase)
    assert sec and sec.Name.rstrip(b'\0')==b'BSS' and sec.Characteristics&0x80000000
    ctor=command_edge(pe,getter,17)
    assert dispatch_target(pe,table,12,'vmt',relocs)==ctor
    return dict(table=table,cell=cell,ctor=ctor,list_width=info['instance_size'])


def vector_native_owners(pe, spec, catalog, identities):
    rel=relocation_types(pe)
    start=0x54FA58
    assert identities['oswfile3ds.initialization']=={start}
    cls=old.scene.class_identity(pe,0x54EF64)
    assert cls and cls['name']=='TOSW3DSVectorFile'
    assert rel.get(0x54EF18)==3 and old.prior.ptr(pe,0x54EF18)==0x54EF64
    descs=[b'3D Studio files',b'3D Studio project files']
    extensions=[b'3ds',b'prj']
    register=VECTOR_NATIVE['glvectorfileobjects.registervectorfileformat']
    for i,(ext,desc) in enumerate(zip(extensions,descs)):
        at=start+9+i*21
        assert image_bytes(pe,at,2)==b'\x8b\x0d'
        assert all(rel.get(at+off)==3 for off in (2,7,12))
        assert old.prior.ptr(pe,at+2)==0x54EF18
        for off,val in ((7,desc),(12,ext)):
            literal=ansi_literal(pe,old.prior.ptr(pe,at+off))
            assert literal==b'\xff'*4+len(val).to_bytes(4,'little')+val+b'\0'
        assert command_edge(pe,at,17)==register
    getter=command_edge(pe,register,20)
    add=command_edge(pe,register,29)
    assert getter==VECTOR_NATIVE['glvectorfileobjects.getvectorfileformats']
    assert add==VECTOR_NATIVE['glvectorfileobjects.tvectorfileformatslist.add']
    storage=vector_storage_scope(pe,getter,VECTOR_LIST,rel)
    assert storage==dict(table=VECTOR_LIST,cell=0x902EE8,ctor=0x89DD0C,list_width=28)
    entries={r['va'] for r in catalog if r['names'] or r['ranges']}
    for row in spec['candidates']:
        va=row['va']
        if row['symbol']==VECTOR_FIND_SYMBOL:
            path=vector_lookup_edge(pe,0x4F6C38,0x509468,getter,rel,True)
            assert va==path['find']==VECTOR_FIND
        else:
            assert va==VECTOR_NATIVE[row['symbol']]
        assert va in entries
        assert row['native_upper'] in entries and va+row['size']<=row['native_upper']
        assert not any(va<q<va+row['size'] for q in entries)
    return storage


VECTOR_FIND=0x4F722C
VECTOR_FIND_SYMBOL='glvectorfileobjects.tvectorfileformatslist.findfromfilename'


def adapted_vector_source(original):
    specific="'GLFile'+UpperCase(ext)"
    assert original.count(specific)==1
    trimmed='\n'.join(line.rstrip() for line in original.splitlines()).rstrip()+'\n'
    trimmed=re.sub(r'(?m)^[ \t]+',lambda m:m[0].expandtabs(4),trimmed)
    return trimmed.replace(specific,"'OSWFile'+UpperCase(ext)",1)


def vector_lookup_edge(pe,mesh,start,getter,relocs,original):
    iv=old.scene.class_identity(pe,mesh)
    assert iv['name']==('TOSWBaseMesh' if original else 'TGLBaseMesh')
    slot, off=(208,54) if original else (172,57)
    assert dispatch_target(pe,mesh,slot,'vmt',relocs)==start
    assert command_edge(pe,start,off)==getter
    assert image_bytes(pe,start+off+4,2)==bytes.fromhex('8bd3')
    find=command_edge(pe,start,off+7)
    assert image_bytes(pe,start+off+11,8)==bytes.fromhex('8b4dfcb201ff500c')
    return dict(vmt=mesh,parent=start,slot=slot,get=getter,find=find,find_operand=start+off+7)

class Boundaries:
    def __init__(self,c,n,mapped,identities,text):
        self.images=(c,n)
        self.named=mapped
        self.native=identities
        self.native_aliases=defaultdict(list)
        self.gl_aliases=False
        for symbol in list(identities):
            normalized=normalize(symbol)
            if normalized!=symbol:self.native_aliases[normalized].append(symbol)
        self.by_va=defaultdict(list)
        for symbol,addresses in mapped.items():
            if len(addresses)==1:self.by_va[next(iter(addresses))].append(symbol)
        self.imports=tuple(import_thunks(pe) for pe in self.images)
        self.import_cells=tuple(old.prior.imports(pe) for pe in self.images)
        self.relocs=tuple(relocation_types(pe) for pe in self.images)
        self.runtime=runtime_bindings(text,c,n)
        self.classes=read(META)
        assert self.classes['input_sha256']==sha(n.__data__)
        self.metadata={q['vmt']:q for q in self.classes['classes']}
        self.memo={}
        self.owners={}
        self.dispatch_classes={}
        self.dispatch_enabled=False
        self.helpers=None
        self.map_text=text
        self.storage={}
        self.modules={}
        self.spans=[]

    def vcl_storage(self, entries,index,buttons=True):
        c,n=self.images
        names={}
        for e in entries:names[e['symbol']]=e['address']
        helper=load('_bulk_storage_global_proof',VCL_GLOBALS)
        pairs,report=helper.pin(c,n,names,index,old.prior)
        for a,b in pairs.items():
            evidence=[item for item in report if item['compiled_va']==a or a in item['compiled_cells']]
            assert len(evidence)==1
            self.storage[a,b]=dict(kind='typed_Controls_InitControls_owner',symbol=evidence[0]['symbol'],
                                  initializer_sha256=evidence[0]['native_initializer_sha256'])
        if buttons:self.button_storage(entries)

    def registry_create(self,entries):
        c,n=self.images
        source=REGISTRY_SOURCE.read_text(encoding='latin1')
        assert 'constructor TRegistry.Create;' in source
        symbol='registry.tregistry.create'
        expected=bytes.fromhex('ba010000808bc6e8')
        privilege=bytes.fromhex('c746183f000f00')
        def matches(pe,at):
            return (image_bytes(pe,at+0x12,len(expected))==expected and
                    image_bytes(pe,at+0x1e,len(privilege))==privilege)
        ca,=[at for at in self.named[symbol] if matches(c,at)]
        na,=[at for at in self.native[symbol] if matches(n,at)]
        self.storage[ca,na]=dict(kind='default_TRegistry_Create_register_ABI',symbol=symbol,
                                 signature='constructor TRegistry.Create;',
                                 root='HKEY_CURRENT_USER',access='KEY_ALL_ACCESS')

    def shortcut_stack(self,entries,index):
        c,n=self.images
        names={q['symbol']:q['address'] for q in entries}
        source=(P/'pascal-fast-vcl-117/Menus.pas').read_text(encoding='latin1')
        idr=(EXPERIMENTS/'fast-vcl-129/native-identities.map').read_text(encoding='latin1')
        helper=load('_bulk_owned_menu_stack',MENU_TYPED)
        # Replay the exact class allocation/verification contract. Only the
        # independently scoped Menu initializer is needed in this carrier.
        assert 'ShortCutItems := TMenuItemStack.Create;' in source
        assert 'ShortCutItems: TMenuItemStack;' in source
        assert 'Menus.Initialization_004860E8' in idr
        assert 'Contnrs.TOrderedList.Create_0043A8D4' in idr
        ci,ni=names['Menus.Menus'],0x4860E8
        ct,nt=names['Contnrs.TOrderedList.Create'],0x43A8D4
        assert self.native['contnrs.torderedlist.create']=={nt}
        cv,nv=old.prior.class_identity(c,n,'TMenuItemStack')
        places=[]
        for pe,at,vmt,ctor,rel,limit in zip(
                self.images,(ci,ni),(cv,nv),(ct,nt),self.relocs,
                (min(x for x in names.values() if x>ci),min(int(k) for k in index['ranges'] if int(k)>ni))):
            raw,graph=helper.bounded_body(pe,at,limit,profile='recovery')
            seq=decode(raw,at)
            stores=[]
            for a,b,d,e in zip(seq,seq[1:],seq[2:],seq[3:]):
                if bytes(a.bytes)!=b'\xb2\x01' or bytes(b.bytes)!=b'\xa1'+(vmt-76).to_bytes(4,'little'):continue
                if d.mnemonic!='call' or d.operands[0].imm!=ctor or bytes(e.bytes[:1])!=b'\xa3':continue
                assert rel.get(b.address+1)==rel.get(e.address+1)==3
                value=old.prior.ptr(pe,e.address+1)
                header=pe.get_section_by_rva(value-pe.OPTIONAL_HEADER.ImageBase)
                assert header.Name.rstrip(bytes(1))==b'BSS' and header.Characteristics&0x80000000
                stores.append((value,e.address,sha(raw)))
            term,=stores
            places.append(term)
        (ca,cs,ch),(na,ns,nh)=places
        assert ca==names['Menus.ShortCutItems'] and na==0x900064
        self.storage[ca,na]=dict(kind='typed_TMenuItemStack_initializer',entry=[ci,ni],
                                 store=[cs,ns],initializer_hashes=[ch,nh],ctor=[ct,nt])

    def typed_multimon(self,entries,index):
        c,n=self.images
        source=(P/'pascal-vcl-142/MultiMon.pas').read_text(encoding='latin1')
        assert 'InitApis: array [mmGetSystemMetrics..mmEnumDisplayMonitors] of Boolean;' in source
        assert 'MMAvailable: Boolean;' in source
        assert 'InitApis[mmApi] := True;' in source and 'MMAvailable := True;' in source
        initial=source.split('procedure InitMultiMonStubs;')[1].split('initialization')[0]
        callbacks=re.findall(r'@(\w+)\s*:=\s*@(\w+)\s*;',initial)
        assert len(callbacks)==8 and 'User32Dll := GetModuleHandle(sUser32);' in initial
        names={e['symbol'].lower():e['address'] for e in entries}
        ca,=self.named['multimon.initmultimonstubs']
        na,=self.native['multimon.initmultimonstubs']
        assert na==0x439E74
        stubs=[]
        globals=[]
        for pe,root,rel,upper,fin,api in zip(
                self.images,(ca,na),self.relocs,(ca+100,na+96),(self.finally_at,FINALLY),self.imports):
            raw,graph=old.prior.managed.bounded(pe,root,upper,fin)
            assert len(raw) in (96,100)
            off=0
            if len(raw)==100:
                assert raw[:3]==bytes.fromhex('558bec') and raw[-2:]==b'\x5d\xc3'
                off=3
            at=root+off
            assert image_bytes(pe,at,1)==b'\x68' and image_bytes(pe,at+5,1)==b'\xe8'
            assert image_bytes(pe,at+10,1)==b'\xa3' and rel.get(at+1)==rel.get(at+11)==3
            assert image_bytes(pe,old.prior.ptr(pe,at+1),11)==b'USER32.DLL\0'
            target=at+10+int.from_bytes(image_bytes(pe,at+6,4),'little',signed=True)
            assert api(target)==(b'kernel32.dll',b'GetModuleHandleA')
            owners={'multimon.user32dll':old.prior.ptr(pe,at+11)}
            starts={}
            for k,(variable,callback) in enumerate(callbacks):
                loc=at+15+k*10
                assert image_bytes(pe,loc,2)==bytes.fromhex('c705')
                assert rel.get(loc+2)==rel.get(loc+6)==3
                function=old.prior.ptr(pe,loc+6)
                key='multimon.'+callback.lower()
                allowed=self.named[key] if pe is c else self.native[key]
                assert allowed=={function}
                starts[key]=function
                owners['multimon.'+variable.lower()]=old.prior.ptr(pe,loc+2)
            globals.append(owners)
            stubs.append(dict(root=root,sha256=sha(raw),graph=graph,callbacks=starts))
        self.multimon_callbacks={}
        for key in stubs[0]['callbacks']:
            self.multimon_callbacks[key]=(stubs[0]['callbacks'][key],stubs[1]['callbacks'][key])
        def zero(pe,at,width):
            rva=at-pe.OPTIONAL_HEADER.ImageBase
            sec=pe.get_section_by_rva(rva)
            assert sec and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
            assert 0<=rva-sec.VirtualAddress and rva+width<=sec.VirtualAddress+sec.Misc_VirtualSize
            assert pe.get_memory_mapped_image()[rva:rva+width]==bytes(width)
        for key,left in globals[0].items():
            right=globals[1][key]
            assert names[key]==left
            zero(c,left,4);zero(n,right,4)
            self.storage[left,right]=dict(kind='verified_MultiMon_callback_initializer_slot',symbol=key,stubs=stubs)

        ac,=self.named['multimon.initanapi']
        an=0x439798
        ends=(ac+206,an+206)
        left,cg=old.prior.managed.bounded(c,ac,ends[0],self.finally_at)
        right,ng=old.prior.managed.bounded(n,an,ends[1],FINALLY)
        assert len(left)==len(right)==206
        terms=[]
        shape=((44,164,'multimon.initapis',8),(66,153,'multimon.mmavailable',1))
        for read_off,write_off,symbol,width in shape:
            cells=[]
            for pe,root,rel in zip(self.images,(ac,an),self.relocs):
                assert rel.get(root+read_off)==rel.get(root+write_off)==3
                cell=old.prior.ptr(pe,root+read_off)
                assert old.prior.ptr(pe,root+write_off)==cell
                zero(pe,cell,width)
                cells.append(cell)
            assert cells[0]==names[symbol]
            term=dict(kind='typed_MultiMon_API_state',symbol=symbol,width=width,
                      reader=read_off,writer=write_off,owners=[ac,an])
            terms.append((cells,term))
            self.storage[tuple(cells)]=term
        operand=address_fields(decode(left,ac),ac,c)
        native=address_fields(decode(right,an),an,n)
        pairs={}
        for a,b in zip(operand,native):
            if ac<=a.target<ends[0]:continue
            if self.evidence(a,b,{}):
                pairs[a.target]=b.target
        patches=prove_body(left,ac,c,right,an,n,pairs,finally_handlers=(FINALLY,))
        proof=dict(schema=1,compiled_va=ac,native_va=an,size=206,compiled_sha256=sha(left),native_sha256=sha(right),
                   instruction_sizes=[i.size for i in decode(left,ac)],patches=patches,compiled_finally_handlers=[self.finally_at])
        assert replay_link(left,ac,c,an,proof)==right
        self.storage[ac,an]=dict(kind='complete_MultiMon_InitAnApi_DLL_and_native_replay',link=proof)
        pair,_=terms[0]
        for offset in range(8):
            self.storage[pair[0]+offset,pair[1]+offset]=dict(kind='checked_MultiMon_Boolean_array_element',
                index=offset,width=1,state_owner=an,owner_proof=proof['native_sha256'])

    def taskbar_message(self,entries):
        c,n=self.images
        src=(P/'pascal-fast-vcl-109/Forms.pas').read_text(encoding='latin1')
        assert "RM_TaskBarCreated := RegisterWindowMessage('TaskbarCreated');" in src
        ca,={e['address'] for e in entries if e['symbol'].lower()=='forms.rm_taskbarcreated'}
        na=0x900040
        ni,=self.native['forms.initialization']
        assert ni==0x47DE7C
        ci,={e['address'] for e in entries if e['symbol'] in ('Forms.Forms','Forms.Initialization')}
        records=[]
        for pe,root,storage,r,api in zip(self.images,(ci,ni),(ca,na),self.relocs,self.imports):
            candidates=[]
            for address,t in r.items():
                if t!=3 or not root<address<root+100 or old.prior.ptr(pe,address)!=storage:continue
                first=address-11
                instructions=decode(image_bytes(pe,first,15),first)
                if [i.mnemonic for i in instructions]!=['push','call','mov']:continue
                if image_bytes(pe,address-1,1)!=b'\xa3' or r.get(address-10)!=3:continue
                literal=old.prior.ptr(pe,address-10)
                if image_bytes(pe,literal,15)!=b'TaskbarCreated\0':continue
                thunk=instructions[1].operands[0].imm
                if api(thunk)!=(b'user32.dll',b'RegisterWindowMessageA'):continue
                data=pe.get_section_by_rva(storage-pe.OPTIONAL_HEADER.ImageBase)
                assert data.Name.rstrip(bytes(1))==b'BSS' and data.Characteristics&0x80000000
                candidates.append(dict(initializer=root,store=address,literal=literal,thunk=thunk))
            evidence,=candidates
            records.append(evidence)
        assert records[1]['store']==0x47DE9F
        self.storage[ca,na]=dict(kind='TaskbarCreated_RegisterWindowMessageA_result',width=4,
                                 symbol='Forms.RM_TaskBarCreated',initializers=records)

    def palette16(self,entries):
        c,n=self.images
        src=(P/'pascal-library-retained-vcl-20261121/Graphics.pas').read_text(encoding='latin1')
        assert 'SystemPalette16 := CreateSystemPalette(Pal16);' in src
        sys.path.insert(0,str(EXPERIMENTS/'controls-paired-20261119'))
        helper=load('_bulk_system_palette',EXPERIMENTS/'vcl-palette-sparse-list-20261119/definitions.py')
        mapped=defaultdict(set)
        for q in entries:mapped[q['segment'],q['symbol'].lower()].add(q['address'])
        a,b,evidence=next(helper.palette_and_list(c,n,mapped,self.native))
        assert b==0x8FFD50
        self.storage[a,b]=evidence

    def vcl_exception(self,entries):
        source=(D/'reference/delphi7/Source/Rtl/Common/Classes.pas').read_text(encoding='latin1')
        assert 'EInvalidOperation = class(Exception);' in source
        self.exception_class('EInvalidOperation','Exception')

    def help_manager(self,entries,index):
        c,n=self.images
        source=(P/'pascal-library-frame-help-20261121/HelpIntfs.pas').read_text(encoding='latin1')
        assert re.search(r'HelpManager\s*:\s*THelpManager;',source)
        assert source.count('HelpManager := THelpManager.Create;')==2
        assert source.count('if not Assigned(HelpManager) then')==2
        ca,={q['address'] for q in entries if q['symbol'].lower()=='helpintfs.helpmanager'}
        na=0x8FFE00
        symbol='helpintfs.thelpmanager.create'
        ctor_c,=self.named[symbol]
        ctor_n,=self.native[symbol]
        cv,nv=old.prior.class_identity(c,n,'THelpManager')
        reports=[]
        for owner in ('helpintfs.registerviewer','helpintfs.gethelpsystem'):
            x,=self.named[owner]
            y,=self.native[owner]
            records=[]
            for pe,root,storage,ctor,vmt,rel in zip(self.images,(x,y),(ca,na),(ctor_c,ctor_n),(cv,nv),self.relocs):
                data=image_bytes(pe,root,93)
                matches=[]
                for a in range(len(data)-16):
                    o=root+a
                    if data[a:a+3]!=b'\xb2\x01\xa1' or data[a+7]!=0xe8 or data[a+12]!=0xa3:continue
                    if old.prior.ptr(pe,o+3)!=vmt-76 or old.prior.ptr(pe,o+13)!=storage:continue
                    assert rel.get(o+3)==rel.get(o+13)==3 and rel.get(vmt-76)==3
                    assert o+12+int.from_bytes(data[a+8:a+12],'little',signed=True)==ctor
                    checks=[i for i in range(a-6) if data[i:i+2]==b'\x83\x3d' and
                            old.prior.ptr(pe,root+i+2)==storage and data[i+6]==0]
                    offset,=checks
                    assert rel.get(root+offset+2)==3
                    header=pe.get_section_by_rva(storage-pe.OPTIONAL_HEADER.ImageBase)
                    assert header.Name.rstrip(bytes(1))==b'BSS' and header.Characteristics&0x80000000
                    matches.append(dict(root=root,constructor=ctor,assign=o+13,test=root+offset,vmt=vmt))
                found,=matches
                records.append(found)
            reports.append(dict(owner=owner,compiled=records[0],native=records[1]))
        self.storage[ca,na]=dict(kind='HelpIntfs_lazy_allocated_THelpManager_singleton',width=4,sites=reports)

    def indy_exception(self,entries):
        c,n=self.images
        stack=(P/'pascal-fast-script-98ab/IdStack.pas').read_text(encoding='latin1')
        win=(P/'pascal-fast-script-98ab/IdStackWindows.pas').read_text(encoding='latin1')
        name='EIdStackSetSizeExceeded'
        parent='EIdStackError'
        assert name+' = class ('+parent+');' in stack
        assert win.count('raise '+name+'.Create(RSSetSizeExceeded);')==3
        self.exception_class(name,parent)

    def exception_class(self,name,parent):
        evidence=[]
        cells=[]
        for pe,relocs in zip(self.images,self.relocs):
            def check(vmt,label):
                assert relocs.get(vmt-76)==relocs.get(vmt-44)==3
                assert old.prior.ptr(pe,vmt-76)==vmt
                text=old.prior.ptr(pe,vmt-44)
                assert image_bytes(pe,text,len(label)+1)==bytes([len(label)])+label.encode('ascii')
            candidates=old.prior.base.meta.vmts(pe,name)
            at,=candidates
            check(at,name)
            link=old.prior.ptr(pe,at-36)
            assert relocs.get(at-36)==relocs.get(link)==3
            parent_vmt=old.prior.ptr(pe,link)
            check(parent_vmt,parent)
            width=old.prior.ptr(pe,at-40)
            assert width==old.prior.ptr(pe,parent_vmt-40)
            uses=[a for a,k in relocs.items() if k==3 and old.prior.ptr(pe,a)==at]
            assert at-76 in uses
            cells.append(at-76)
            evidence.append(dict(vmt=at,parent=parent_vmt,size=width))
        record=self.metadata[evidence[1]['vmt']]
        assert record['name']==name and record['parent_name']==parent
        assert evidence[0]['size']==evidence[1]['size']==record['size']
        self.storage[tuple(cells)]=dict(kind='typed_Delphi_exception_class_and_parent',class_name=name,
                                        parent_name=parent,vmt=evidence)

    def combo_guid(self,entries,index):
        c,n=self.images
        source=(P/'pascal-fast-vcl-109/ComCtrls.pas').read_text(encoding='latin1')
        shlobj=(D/'reference/delphi7/Source/Rtl/Win/ShlObj.pas').read_text(encoding='latin1')
        assert 'CoCreateInstance(CLSID_AutoComplete, nil, CLSCTX_INPROC_SERVER,' in source
        assert 'IAutoComplete, FAutoCompleteIntf);' in source
        name='comctrls.tcustomcomboboxex.createwnd'
        compiled,=self.named[name]
        native=0x45FBB4
        ident=[(0x443830,0x45FED4,'00bb2762-6a77-11d0-a535-00c04fd7d062','IAutoComplete'),
               (0,0,'00bb2763-6a77-11d0-a535-00c04fd7d062','CLSID_AutoComplete')]
        assert shlobj.count(ident[0][2])>=1 and ident[1][2] in shlobj.lower()
        a,b,guid,symbol=ident[0]
        value=__import__('uuid').UUID(guid).bytes_le
        accesses=[]
        for pe,start,at,rel in zip(self.images,(compiled,native),(a,b),self.relocs):
            raw=image_bytes(pe,at,16)
            assert raw==value and not any(at+i in rel for i in range(16))
            matches=[k for k,r in rel.items() if r==3 and start<=k<start+800 and old.prior.ptr(pe,k)==at]
            site,=matches
            assert image_bytes(pe,site-1,1)==b'\x68'
            accesses.append(site-start)
        assert accesses[0]==accesses[1]
        self.storage[a,b]=dict(kind='immutable_Delphi_Win32_interface_guid',name=symbol,
                               uuid=guid,byte_order='Win32 GUID little-endian',operand=accesses[0])
        ifaces=[q['address'] for q in entries if q['symbol']=='ShlObj.CLSID_AutoComplete']
        cguid,=ifaces
        p,q=0x4780F4,0x8FBABC
        group=__import__('uuid').UUID(ident[1][2]).bytes_le
        sites=[]
        for pe,start,cell,rel in zip(self.images,(compiled,native),(p,q),self.relocs):
            assert rel.get(cell)==3
            link=old.prior.ptr(pe,cell)
            if pe is c:assert link==cguid
            assert image_bytes(pe,link,16)==group
            assert not any(link+i in rel for i in range(16))
            refs=[at for at,v in rel.items() if v==3 and start<=at<start+800 and old.prior.ptr(pe,at)==cell]
            field,=refs
            sites.append(field-start)
        assert sites[0]==sites[1]
        self.storage[p,q]=dict(kind='relocated_CLSID_AutoComplete_GUID',uuid=ident[1][2],operand=sites[0])


    def focus_messages(self,entries):
        c,n=self.images
        source=(P/'pascal-fast-vcl-109/Forms.pas').read_text(encoding='latin1')
        assert 'FocusMessages: Boolean = True;' in source
        assert 'if not FocusMessages then Exit;' in source
        assert source.count('FocusMessages := False;')==source.count('FocusMessages := True;')==1
        ca,={e['address'] for e in entries if e['symbol']=='Forms.FocusMessages'}
        cr,=self.named['forms.tcustomform.wndproc']
        cw,=self.named['forms.tapplication.wndproc']
        nr,=self.native['forms.tcustomform.wndproc']
        nw,=self.native['forms.tapplication.wndproc']
        na=0x8F3C1C
        observed=[]
        for pe,rel,value,r,w in zip(self.images,self.relocs,(ca,na),(cr,nr),(cw,nw)):
            assert image_bytes(pe,value,1)==b'\x01' and value not in rel
            uses=[k for k,v in rel.items() if v==3 and old.prior.ptr(pe,k)==value]
            a,b,e=sorted(uses)
            assert r<a<r+1069 and w<b<e<w+1747
            assert image_bytes(pe,a-2,2)==b'\x80\x3d' and image_bytes(pe,a+4,1)==b'\x00'
            for site,flag in ((b,bytes(1)),(e,b'\x01')):
                assert image_bytes(pe,site-2,2)==b'\xc6\x05' and image_bytes(pe,site+4,1)==flag
            observed.append([a-r,b-w,e-w])
        assert observed[0][0]==observed[1][0]
        assert observed[0][2]-observed[0][1]==observed[1][2]-observed[1][1]
        self.storage[ca,na]=dict(kind='named_FocusMessages_read_and_two_writers',width=1,
                                 initial=True,compiled_use_offsets=observed[0],native_use_offsets=observed[1])

    def stock_platform(self,entries,index):
        c,n=self.images
        source=LOCALE_SOURCE.read_text(encoding='latin1')
        assert 'Win32Platform := dwPlatformId;' in source and 'if GetVersionEx(OSVersionInfo) then' in source
        records=read(VCL_PIN_DIR/'proof.json')
        assert records['pins']['binary_sha256']==sha(n.__data__)
        term,=[q for q in records['native_boundaries']
               if q.get('symbol')=='SysUtils.Win32Platform' and q.get('kind')=='retained_native_owned_variable']
        old_evidence=term['evidence']
        assert old_evidence['field_offset']==16 and old_evidence['GetVersionEx_record_size']==148
        va,=self.native['sysutils.initplatformid']
        at,=self.named['sysutils.initplatformid']
        assert va==old_evidence['native_owner']
        size=old_evidence['native_size']
        raw=image_bytes(n,va,size)
        assert sha(raw)==old_evidence['native_sha256'] and raw.hex()==old_evidence['native_bytes']
        ca,={r['address'] for r in entries if r['symbol']=='SysUtils.Win32Platform'}
        na=term['native_va']
        values=[]
        for pe,start,cell,rel,imports in zip(self.images,(at,va),(ca,na),self.relocs,self.imports):
            intro=image_bytes(pe,start,23)
            assert intro[:15]==bytes.fromhex('81c46cffffffc704249400000054e8') and intro[19:]==bytes.fromhex('85c07450')
            callee=start+19+int.from_bytes(intro[15:19],'little',signed=True)
            assert imports(callee)==(b'kernel32.dll',b'GetVersionExA')
            store=image_bytes(pe,start+23,9)
            assert store[:5]==bytes.fromhex('8b442410a3')
            assert int.from_bytes(store[5:],'little')==cell and rel.get(start+28)==3
            ref=[x for x,t in rel.items() if t==3 and old.prior.ptr(pe,x)==cell and
                 not pe.get_section_by_rva(x-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000]
            q,=ref
            values.append(q)
        assert [values[1]]==term['native_cells']
        witness=dict(kind='owned_Win32Platform_GetVersionExA_field',width=4,record_width=148,
                     field_offset=16,variable=[ca,na],initializer=[at,va],native_sha256=sha(raw))
        self.storage[ca,na]=witness
        self.storage[tuple(values)]=dict(witness,kind='relocated_Win32Platform_cell')

    def newstyle_controls(self,entries):
        c,n=self.images
        source=VCL_GLOBAL_SOURCE.read_text(encoding='latin1')
        assert re.search(r'NewStyleControls:\s*Boolean;',source)
        assert 'NewStyleControls := Lo(GetVersion) >= 4;' in source
        assert 'Controls.Initialization_00497390' in IDR.read_text(encoding='latin1')
        names={r['symbol']:r['address'] for r in entries}
        assert self.native['controls.initcontrols']=={0x497140}
        pattern=re.compile(rb'\xe8(.{4})\x25\xff\x00\x00\x00\x66\x83\xf8\x04\x0f\x93\x05(.{4})\xe8(.{4})',re.S)
        witnesses=[]
        pointers=[]
        values=[]
        for pe,init,relocs,thunks in zip(self.images,(names['Controls.InitControls'],0x497140),
                                         self.relocs,self.imports):
            matched=[]
            for section in pe.sections:
                if not section.Characteristics&0x20000000:continue
                base=section.VirtualAddress+pe.OPTIONAL_HEADER.ImageBase
                for found in pattern.finditer(section.get_data()):
                    at=base+found.start()
                    if at+26+int.from_bytes(found[3],'little',signed=True)!=init:continue
                    target=at+5+int.from_bytes(found[1],'little',signed=True)
                    assert thunks(target)==(b'kernel32.dll',b'GetVersion') and relocs.get(at+17)==3
                    matched.append((at,int.from_bytes(found[2],'little'),found[0].hex()))
            at,value,data=matched[0]
            assert len(matched)==1
            header=pe.get_section_by_rva(value-pe.OPTIONAL_HEADER.ImageBase)
            assert header.Name.rstrip(bytes(1))==b'BSS' and header.Characteristics&0x80000000
            locations=[a for a,kind in relocs.items() if kind==3 and old.prior.ptr(pe,a)==value and
                       not pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000]
            assert len(locations)<=1
            pointers.append(locations)
            witnesses.append(dict(initializer=at,bytes=data,store=at+17))
            values.append(value)
        assert values==[names['Controls.NewStyleControls'],0x900074]
        frozen=read(VCL_PIN_DIR/'proof.json')
        assert frozen['pins']['binary_sha256']==sha(n.__data__)
        record,=[q for q in frozen['native_boundaries'] if q.get('symbol')=='Controls.NewStyleControls'
                 and q.get('kind')=='retained_native_owned_variable']
        assert record['width']==1 and record['native_va']==values[1]
        prior=record['evidence']
        assert prior['native_initializer']==0x497390 and prior['native_store_sequence']==0x4973AA
        assert witnesses[1]['initializer']==prior['native_store_sequence']
        assert witnesses[1]['bytes']==prior['native_bytes']
        assert pointers[1]==record['native_cells']
        self.storage[tuple(values)]=dict(kind='typed_NewStyleControls_initialization',width=1,witnesses=witnesses)
        if pointers[0]:
            assert len(pointers[1])==1
            a,b=pointers[0][0],pointers[1][0]
            self.storage[a,b]=dict(kind='relocated_pointer_to_NewStyleControls',target=values,
                                   initializer=witnesses)

    def resource_only(self,entries):
        names={r['symbol']:r['address'] for r in entries}
        self.hinstance(names)
        self.resource_loader(names)

    def forms_object_instance(self,entries):
        c,n=self.images
        text=(P/'pascal-fast-vcl-109/Forms.pas').read_text(encoding='latin1')
        assert 'function MakeObjectInstance(Method: TWndMethod): Pointer;' in text
        assert 'Result := Classes.MakeObjectInstance(Method);' in text
        ca,=self.named['forms.makeobjectinstance']
        ni=0x473718
        term,=self.named['classes.makeobjectinstance']
        assert self.native['classes.makeobjectinstance']=={0x42F464}
        # The original wrapper uses a saved result slot. Both pass the same
        # two words of TWndMethod and return EAX with an eight-byte callee pop.
        forms=[
            (c,ca,18,'558becff750cff7508e8','5dc20800',ca+9,term),
            (n,ni,26,'558bec51ff750cff7508e8','8945fc8b45fc595dc20800',ni+10,0x42F464),
        ]
        shapes=[]
        for pe,start,size,first,last,site,call in forms:
            raw=image_bytes(pe,start,size)
            assert raw.startswith(bytes.fromhex(first)) and raw.endswith(bytes.fromhex(last))
            instructions=decode(raw,start)
            fields=address_fields(instructions,start,pe)
            closed_cfg(instructions,start,fields)
            assert len(fields)==1 and fields[0].relative and fields[0].target==call
            assert start+fields[0].offset==site+1
            shapes.append(sha(raw))
        self.storage[ca,ni]=dict(kind='complete_Forms_MakeObjectInstance_delegates',size=[18,26],
                                 abi='two TWndMethod stack words; EAX result; ret 8',sha256s=shapes)

    def dock_flag(self,entries,index):
        c,n=self.images
        source=(P/'pascal-vcl-107/Controls.pas').read_text(encoding='latin1')
        assert 'TreeStreamEndFlag: Integer = -1;' in source
        assert 'if Level = TreeStreamEndFlag then Break;' in source
        assert 'Stream.Write(TreeStreamEndFlag, SizeOf(TreeStreamEndFlag));' in source
        ca,={r['address'] for r in entries if r['symbol']=='Controls.TreeStreamEndFlag'}
        na=0x8F3F74
        load={r['address'] for r in entries if r['symbol']=='Controls.TDockTree.LoadFromStream'}
        store={r['address'] for r in entries if r['symbol']=='Controls.TDockTree.SaveToStream'}
        cl,=load
        cs,=store
        nl,=self.native['controls.tdocktree.loadfromstream']
        ns,=self.native['controls.tdocktree.savetostream']
        witnesses=[]
        for pe,cell,start,end,rel in zip(self.images,(ca,na),(cl,nl),(cs,ns),self.relocs):
            assert image_bytes(pe,cell,4)==bytes.fromhex('ffffffff') and not any(cell+k in rel for k in range(4))
            sites=[x for x,t in rel.items() if t==3 and old.prior.ptr(pe,x)==cell]
            assert len(sites)==2
            a,b=sorted(sites)
            assert start<a<start+700 and end<b<end+327
            assert image_bytes(pe,a-2,2)==bytes.fromhex('3b05') or image_bytes(pe,a-2,2)==bytes.fromhex('3b15')
            assert image_bytes(pe,b-1,1)==b'\xba'
            after=image_bytes(pe,b+4,13)
            assert after.startswith(bytes.fromhex('b9040000008b45fc8b18ff53'))
            assert after[-1] in (0x0C,0x10,0x14,0x18)
            witnesses.append(dict(read=a,write_argument=b))
        self.storage[ca,na]=dict(kind='typed_Dock_tree_signed_terminator',value=-1,width=4,
                                 symbol='Controls.TreeStreamEndFlag',witnesses=witnesses)

    def nested_terminal(self,row,parent_at,child_at,child_va,index,lines,proven):
        c,n=self.images
        root=row['va']
        if not (child_at<parent_at and child_va<root):return None
        unit,_,member=row['symbol'].partition('.')
        bounds=code_symbols(self.map_text,c,unit,allow_methods=True)
        names=[sym for sym in self.by_va[child_at] if sym.startswith(unit.lower()+'.')]
        if len(names)!=1 or child_at not in bounds:return None
        symbol,=names
        child=symbol.rsplit('.',1)[1]
        compound=unit+'.'+member+'.'+child
        chunks=index['ranges'].get(str(child_va),{}).get('chunks',[])
        if not chunks or chunks[0]['start']!=child_va:return None
        size=chunks[-1]['end']-child_va
        upper=min(bounds[child_at]['upper_bound'],parent_at)
        if not 8<=size<=min(upper-child_at,root-child_va,1800):return None
        try:
            code,cg=old.prior.managed.bounded(c,child_at,upper,self.finally_at)
            raw,ng=old.prior.managed.bounded(n,child_va,child_va+size,FINALLY)
            if len(raw)!=size or len(code)!=size:return None
            source=source_ownership(row['source'],compound,[l for pc,l in lines if child_at<=pc<child_at+size])
            assert source['nested_parent'].lower()==member.lower()
            xs=address_fields(decode(code,child_at),child_at,c)
            ys=address_fields(decode(raw,child_va),child_va,n)
            pairs=dict(self.modules)
            deps={}
            for l,r in zip(xs,ys):
                if child_at<=l.target<child_at+size:continue
                witness=self.evidence(l,r,proven)
                if witness:
                    assert pairs.get(l.target,r.target)==r.target
                    pairs[l.target]=r.target
                    deps[str(l.target)]=witness
            patches=prove_body(code,child_at,c,raw,child_va,n,pairs,
                               spans=self.spans,finally_handlers=(FINALLY,))
            link=dict(schema=1,native_va=child_va,compiled_va=child_at,size=size,
                      compiled_sha256=sha(code),native_sha256=sha(raw),
                      instruction_sizes=[i.size for i in decode(code,child_at)],
                      patches=patches,compiled_finally_handlers=[self.finally_at] if cg.get('frames') else [])
            assert replay_link(code,child_at,c,child_va,link)==raw
            return dict(kind='fully_replayed_lexical_Delphi_child',source=source,
                        parent=[parent_at,root],link=link,compiled_cfg=cg,native_cfg=ng,
                        retained_dependencies=deps)
        except (ValueError,AssertionError,KeyError):
            return None

    def dialog_tables(self,entries,index):
        c,n=self.images
        source=(P/'pascal-vcl-142/Dialogs.pas').read_text(encoding='latin1')
        types={}
        for ident in ('TMsgDlgType','TMsgDlgBtn'):
            match=re.search(r'\b'+ident+r'\s*=\s*\(([^)]+)\)',source)
            types[ident]=len(match[1].split(','))
        namespace='Dialogs.'
        owner='dialogs.createmessagedialog'
        ca,=self.named[owner]
        na,=self.native[owner]
        chunks=index['ranges'][str(na)]['chunks']
        size=chunks[-1]['end']-na
        assert 1300<size<1500
        blocks=[address_fields(decode(image_bytes(pe,start,size),start),start,pe)
                for pe,start in zip(self.images,(ca,na))]
        by_offset={field.offset:field for field in blocks[1]}
        known={e['symbol']:e['address'] for e in entries}
        tables={
            'Captions':('TMsgDlgType','Pointer'),
            'IconIDs':('TMsgDlgType','PChar'),
            'ButtonNames':('TMsgDlgBtn','string'),
            'ButtonCaptions':('TMsgDlgBtn','Pointer'),
            'ModalResults':('TMsgDlgBtn','Integer'),
            'ButtonWidths':('TMsgDlgBtn','integer'),
        }
        for table,(enum,t) in tables.items():
            lo=known[namespace+table]
            count=types[enum]
            pattern=table+r'\s*:\s*array\['+enum+r'\]\s+of\s+'+t+r'\b'
            declaration=re.search(pattern,source)
            assert declaration,table
            sites=[left for left in blocks[0] if left.target==lo and not left.relative]
            assert sites,table
            hi,={by_offset[q.offset].target for q in sites}
            for q in sites:
                peer=by_offset[q.offset]
                assert q.kind==peer.kind and q.width==peer.width==4
                assert self.relocs[0].get(ca+q.offset)==self.relocs[1].get(na+q.offset)==3
            if table=='ButtonWidths':
                assert re.search(r'if ButtonWidths\[B\] = 0 then',source)
                assert 'ButtonWidths[B] := Right - Left + 8;' in source
                assert 'ButtonWidth := ButtonWidths[B]' in source
                for pe,root,relocs,at in zip(self.images,(ca,na),self.relocs,(lo,hi)):
                    rva=at-pe.OPTIONAL_HEADER.ImageBase
                    section=pe.get_section_by_rva(rva)
                    assert section and section.Name.rstrip(bytes(1))==b'BSS'
                    assert section.Characteristics&0x80000000 and not section.SizeOfRawData
                    assert rva+4*count<=section.VirtualAddress+section.Misc_VirtualSize
                    # The whole zero-initialized array is private to this
                    # confirmed routine. Do not pair arbitrary writable data.
                    uses=[x for x,kind in relocs.items() if kind==3 and old.prior.ptr(pe,x)==at]
                    assert set(uses)=={root+q.offset for q in sites}
                values=[0]*count
            else:
                left,right=[struct.unpack(f'<{count}I',image_bytes(pe,at,count*4))
                            for pe,at in zip(self.images,(lo,hi))]
                initializer=re.match(r'\s*=\s*\(([^)]*)\);',source[declaration.end():],re.S)
                assert initializer
                terms=[x.strip() for x in initializer[1].split(',')]
                assert len(terms)==count
                values=[]
                for i,(token,a,b) in enumerate(zip(terms,left,right)):
                    ar,br=self.relocs[0].get(lo+4*i),self.relocs[1].get(hi+4*i)
                    if t=='Pointer' and token.lower()!='nil':
                        assert token.startswith('@') and ar==br==3
                        x=resource_string_identity(c,a)
                        y=resource_string_identity(n,b)
                        assert x and y and self.modules.get(x[0])==y[0] and x[1]==y[1],token
                        assert known.get('Consts.'+token[1:],a)==a,token
                        values.append(dict(resource=token,texts={str(k):v for k,v in x[1].items()}))
                    elif t=='string':
                        assert ar==br==3 and token.startswith("'") and token.endswith("'")
                        x,y=ansi_literal(c,a),ansi_literal(n,b)
                        assert x and x==y and x[8:-1]==token[1:-1].encode('latin1'),token
                        values.append(token[1:-1])
                    else:
                        assert ar is None and br is None and a==b
                        if token.lower()=='nil':assert a==0
                        values.append(a)
            self.storage[lo,hi]=dict(kind='declared_Delphi_dialog_table',symbol=namespace+table,
                                     index_type=enum,element_type=t,values=values,
                                     owner=na,relocated_uses=[q.offset for q in sites])

    def tnt_data(self,entries,index):
        c,n=self.images
        directory=EXPERIMENTS/'tnt-application-message-20261119'
        sys.path.insert(0,str(EXPERIMENTS/'controls-paired-20261119'))
        helper=load('_bulk_tnt_application_events',directory/'application_message.py')
        mapped=defaultdict(set)
        names={}
        for entry in entries:
            symbol=entry['symbol']
            mapped[entry['segment'],symbol.lower()].add(entry['address'])
            names[symbol]=entry['address']
        cells,report=helper.TITLE.HINT.GLOBALS.pin(c,n,names,index,helper.v.s)
        app,=[ca for ca,va in cells.items() if va==0x8FC6AC]
        self.storage[app,0x8FC6AC]=dict(kind='TApplication allocation owner',report=[
            row for row in report if row['symbol']=='Forms.Application'])
        for producer in (helper.TITLE.lifecycle(c,n,mapped,app),
                         helper.unit_lifecycle(c,n,mapped),
                         helper.idle_and_message_dispatch(c,n,mapped,index)):
            for ca,na,witness in producer:
                self.storage[ca,na]=witness

    def tnt_control_list(self,entries):
        c,n=self.images
        frozen=read(EXPERIMENTS/'ui-unicode-20261116c/proof.json')
        assert sha(n.__data__)==frozen['pins']['binary_sha256']
        owner,=[r for r in frozen['native_boundaries']
                if r.get('symbol')=='TntControls.WideControlHelpers'
                and r['kind']=='named_initializer_owned_component_list']
        spec=(('compiled_owner','compiled_va','code'),('native_owner','native_va','native'))
        for pe,(root,field,blob) in zip((c,n),spec):
            raw=bytes.fromhex(owner[blob])
            assert image_bytes(pe,owner[root],len(raw))==raw
            targets=[operand for operand in address_fields(decode(raw,owner[root]),owner[root],pe)
                     if operand.target==owner[field] and operand.kind=='image_memory']
            assert len(targets)==1
            assert relocation_types(pe).get(owner[root]+targets[0].offset)==3
        for symbol,key in (('tntcontrols.tntcontrols','compiled_owner'),
                           ('tntcontrols.widecontrolhelpers','compiled_va')):
            assert {e['address'] for e in entries if e['symbol'].lower()==symbol}=={owner[key]}
        self.storage[owner['compiled_va'],owner['native_va']]=dict(
            kind=owner['kind'],symbol=owner['symbol'],compiled_owner=owner['compiled_owner'],
            native_owner=owner['native_owner'],compiled_sha256=sha(bytes.fromhex(owner['code'])),
            native_sha256=sha(bytes.fromhex(owner['native'])))

    def indy_position(self,entries):
        c,n=self.images
        names={e['symbol']:e['address'] for e in entries}
        source=(P/'pascal-network-indy-20261115/IdGlobal.pas').read_text(encoding='latin1')
        assert 'IndyPos: TPosProc = nil;' in source
        assert all(x in source for x in ('if LeadBytes = [] then begin','IndyPos := SBPos;','IndyPos := AnsiPos;'))
        assert re.search(r'(?i)TPosProc\s*=\s*function\s*\(.*?\)\s*:\s*Integer',source,re.S)
        slots=(names['IdGlobal.IndyPos'],0x8F78A8)
        left,right=names['IdGlobal.SBPos'],0x5B0CC8
        raw=[image_bytes(pe,at,6) for pe,at in zip(self.images,(left,right))]
        pos=names['System.@LStrPos']
        assert self.native['system.@lstrpos']=={0x405A04}
        patches=prove_body(raw[0],left,c,raw[1],right,n,{pos:0x405A04})
        assert [i.mnemonic for i in decode(raw[0],left)]==['call','ret']
        pairs=(names['SysUtils.AnsiPos'],0x411B90)
        assert self.native['sysutils.ansipos']=={pairs[1]}
        witnesses=[]
        for pe,slot,sb,ap,rel in zip(self.images,slots,(left,right),pairs,self.relocs):
            sec=pe.get_section_by_rva(slot-pe.OPTIONAL_HEADER.ImageBase)
            assert sec.Characteristics&0x80000000 and image_bytes(pe,slot,4)==bytes(4)
            raw=b'\x75\x0c\xc7\x05'+slot.to_bytes(4,'little')+sb.to_bytes(4,'little')+b'\xeb\x0a\xb8'+ap.to_bytes(4,'little')+b'\xa3'+slot.to_bytes(4,'little')
            found=[]
            for sec in pe.sections:
                if not sec.Characteristics&0x20000000:continue
                data=sec.get_data()
                if data.count(raw)==1:
                    found.append(pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+data.index(raw))
            at,=found
            assert all(rel.get(at+off)==3 for off in (4,8,15,20))
            assert image_bytes(pe,at-7,2)==b'\xb1\x20' and image_bytes(pe,at-5,1)==b'\xe8'
            witnesses.append(dict(branch=at,single_byte=sb,multi_byte=ap,evidence=raw.hex()))
        assert self.native['idglobal.initialization']=={0x5B0D8C} and 0x5B0D8C<witnesses[1]['branch']<0x5B0E20
        self.storage[slots]=dict(kind='typed_IndyPos_selector_with_both_runtime_writers',
                                 initializers=witnesses,single_byte_call=patches)

    def menu_data(self,entries,index):
        c,n=self.images
        names={e['symbol']:e['address'] for e in entries}
        source=(P/'pascal-fast-vcl-117/Menus.pas').read_text(encoding='latin1')
        decl,=re.findall(r"ValidMenuHotkeys:\s*string\s*=\s*'([^']+)'",source)
        data=decl.encode('ascii')
        slots=(names['Menus.ValidMenuHotkeys'],0x8F3D64)
        raw=b'\xff'*4+len(data).to_bytes(4,'little')+data+bytes(1)
        for pe,slot,rel in zip(self.images,slots,self.relocs):
            assert rel.get(slot)==3 and ansi_literal(pe,old.prior.ptr(pe,slot))==raw
            assert pe.get_section_by_rva(slot-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000
        self.storage[slots]=dict(kind='initialized_AnsiString_cell',declaration=decl)
        helper=load('_bulk_menu_popup_list',EXPERIMENTS/'vcl-popup-menu-and-hotkeys-20261120/popup_menu.py')
        slots=(names['Menus.PopupList'],0x900060)
        vmts=old.prior.class_identity(c,n,'TPopupList')
        ctors=(names['System.TObject.Create'],0x404544)
        assert self.native['system.tobject.create']=={ctors[1]}
        records=[helper.popup_allocation(pe,slot,vmt,ctor) for pe,slot,vmt,ctor in zip(self.images,slots,vmts,ctors)]
        self.storage[slots]=dict(kind='typed_TPopupList_initialization',writers=records)
        locale=load('_bulk_menu_locale_initializer',RTL/'typed_locale.py')
        spans,evidence=locale.pin(c,n,names,index,old.prior,LOCALE_SOURCE.read_text(encoding='latin1'),
                                  (RTL/'native-identities.map').read_text(),VCL_PIN_DIR/'proof.json')
        for row,proof in zip(spans,evidence):
            cells=[]
            for pe,value,rel in zip(self.images,(row['rebuilt'],row['native']),self.relocs):
                hits=[at for at,k in rel.items() if k==3 and
                      not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000
                      and old.prior.ptr(pe,at)==value]
                cell,=hits
                cells.append(cell)
            self.storage[tuple(cells)]=dict(kind='typed_locale_reference_cell',initializer=proof)
        left,right=names['Menus.StripHotkey'],0x485E80
        strip=load('_bulk_menu_strip_hotkey',EXPERIMENTS/'ansi-menu-comparison-20261118/strip_hotkey.py')
        report=strip.verify(image_bytes(n,right,150),right,image_bytes(c,left,148),left,
                            {a:b for a,b in self.storage},self.relocs[1],self.relocs[0])
        self.storage[left,right]=dict(kind='proved_retained_StripHotkey_ABI',proof=report)

    def menu_helpers(self,entries,index,events,module):
        c,n=self.images
        assert sha((P/'pascal-fast-vcl-129/Menus.pas').read_bytes())==sha((P/'pascal-fast-vcl-117/Menus.pas').read_bytes())
        sys.path.insert(0,str(EXPERIMENTS/'controls-paired-20261119'))
        symbols=defaultdict(set)
        names={}
        for e in entries:
            symbols[e['segment'],e['symbol'].lower()].add(e['address'])
            names[e['symbol']]=e['address']
        pairs=dict(self.runtime)
        for symbol,values in self.named.items():
            targets=self.native[symbol]
            if len(values)==len(targets)==1:
                pairs.setdefault(next(iter(values)), next(iter(targets)))
        methods=load('_bulk_menu_flags',MENU_FLAGS)
        overloads=load('_bulk_menu_bidi',MENU_BIDI)
        globals_=load('_bulk_menu_app_owners',VCL_GLOBALS)
        probes=(lambda: methods.bindings(c,n,symbols,self.native,self.map_text,pairs),
                lambda: overloads.menu_bindings(c,n,self.map_text,symbols,self.native,pairs))
        for proof in probes:
            try:
                for ca,va,evidence in proof():self.storage[ca,va]=evidence
            except (ValueError,AssertionError,KeyError,StopIteration) as error:
                timed_receipt(events,'binding_helper_refused',module=module,profile='menu_family',error=str(error))
        try:
            known,proof=globals_.pin(c,n,names,index,old.prior)
            for ca,va in known.items():
                witness,=[x for x in proof if x['compiled_va']==ca or ca in x['compiled_cells']]
                self.storage[ca,va]=dict(kind='typed_application_reference_from_initializer',
                                         sha256=witness['native_initializer_sha256'])
        except (ValueError,AssertionError,KeyError,StopIteration) as error:
            timed_receipt(events,'binding_helper_refused',module=module,profile='menu_application',error=str(error))

    def button_storage(self,entries):
        report=read(BUTTON_STATE)
        n=self.images[1]
        sources=(P/'pascal-vcl-142/Buttons.pas').read_text(encoding='latin1')
        for label,target,source in (('ButtonCount',0x8F3858,'ButtonCount: Integer = 0;'),
                                    ('GlyphCache',0x8F3854,'GlyphCache: TGlyphCache = nil;')):
            sym='Buttons.'+label
            if source not in sources:continue
            values={q['address'] for q in entries if q['symbol']==sym and q['segment']==2}
            if len(values)!=1:continue
            at,=values
            witness=[x for x in report['bindings'].values() if x.get('symbol')==sym and
                     x.get('kind')=='Typed VCL initial state and constructor data flow']
            if len(witness)!=1:continue
            donor=next(row for row in report['functions'] if any(p['native_target']==target for p in row['patches']))
            assert sha(image_bytes(n,donor['va'],donor['size']))==donor['native_sha256']
            for pe,addr in zip(self.images,(at,target)):
                s=pe.get_section_by_rva(addr-pe.OPTIONAL_HEADER.ImageBase)
                off=addr-pe.OPTIONAL_HEADER.ImageBase-s.VirtualAddress
                assert s.Characteristics&0x80000000 and not s.Characteristics&0x20000000 and off+4<=s.Misc_VirtualSize
                assert off>=s.SizeOfRawData or image_bytes(pe,addr,4)==bytes(4)
            # Confirm the original writer and the identical source-level access.
            owner='Buttons.'+('TSpeedButton.Create' if label=='ButtonCount' else 'TButtonGlyph.Create')
            co,=self.named[owner.lower()]
            no,=self.native[owner.lower()]
            offsets=(153,) if label=='ButtonCount' else (91,111)
            for pe,start,addr,rels in zip(self.images,(co,no),(at,target),self.relocs):
                for delta in offsets:
                    assert rels.get(start+delta)==3 and old.prior.ptr(pe,start+delta)==addr
                prefix=image_bytes(pe,start+offsets[0]-2,2)
                assert prefix==(b'\xff\x05' if label=='ButtonCount' else b'\x83\x3d')
            self.storage[at,target]=dict(kind='typed_Buttons_state_and_preserved_writer',symbol=sym,
                                         donor=donor['va'],native_sha256=donor['native_sha256'])

    def vcl_assets(self,entries,index,events,module):
        c,n=self.images
        names={e['symbol']:e['address'] for e in entries}
        archived_idr=(VCL_PIN_DIR/'native-idr-evidence.map').read_text(encoding='latin1')
        old_build=P/'pascal-vcl-142'
        for file,args in (
            ('syslocale.py',(old.prior,LOCALE_SOURCE.read_text(encoding='latin1'),archived_idr)),
            ('multimon_state.py',(old.prior,entries,(old_build/'MultiMon.pas').read_text(encoding='latin1'),archived_idr)),
            ('theme_state.py',(old.prior,entries,(old_build/'UxTheme.pas').read_text(encoding='latin1'),
                               (old_build/'Themes.pas').read_text(encoding='latin1'),archived_idr)),
        ):
            helper=load('_bulk_vcl_'+file.replace('.','_'),VCL_PIN_DIR/file)
            try:
                result=helper.pin(c,n,names,index,*args)
            except (ValueError,AssertionError,KeyError) as error:
                timed_receipt(events,'binding_helper_refused',module=module,profile=file,error=str(error))
                continue
            for a,b in result[0].items():
                self.storage[a,b]=dict(kind='validated_pinned_VCL_boundary',verifier=file)
            if len(result)>2:self.spans.extend(result[2])
        for proof,inputs_for_proof in ((self.hinstance,names),(self.glyph_getter,names),(self.resource_loader,names),
                                       (self.contnrs_overload,index),(self.winhelp_interface,names)):
            try:
                proof(inputs_for_proof)
            except (ValueError,AssertionError,KeyError,StopIteration) as error:
                timed_receipt(events,'binding_helper_refused',module=module,profile=proof.__name__,error=str(error))

    def hinstance(self,names):
        c,n=self.images
        a,b=names['SysInit.HInstance'],0x8FD668
        frozen=read(MODULE_PROOF)
        assert frozen['pins']['binary_sha256']==sha(n.__data__)
        assert all(q['module']==b for q in frozen['retained_resource_cells'])
        assert image_bytes(n,0x407DA2,2)==b'\x6a\x00'
        call,store=decode(image_bytes(n,0x407DA4,10),0x407DA4)
        assert call.mnemonic=='call' and call.operands[0].imm==0x407CD4
        assert self.imports[1](0x407CD4)==(b'kernel32.dll',b'GetModuleHandleA')
        assert store.bytes[0]==0xA3 and self.relocs[1][store.address+1]==3
        assert old.prior.ptr(n,store.address+1)==b
        for pe,at in zip(self.images,(a,b)):
            section=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
            assert section.Name.rstrip(bytes(1))==b'BSS' and section.Characteristics&0x80000000
        self.modules[a]=b
        self.storage[a,b]=dict(kind='typed_SysInit_module_handle',native_initializer=store.address)

    def glyph_getter(self,names):
        c,n=self.images
        parser=load('_bulk_published_glyph',GLYPH_RTTI)
        cv,nv=old.prior.class_identity(c,n,'TSpeedButton')
        props=tuple(parser.properties(pe,vmt)['Glyph'] for pe,vmt in zip(self.images,(cv,nv)))
        a,b=names['Buttons.TSpeedButton.GetGlyph'],0x4489D4
        for rel,prop,address in zip(self.relocs,props,(a,b)):
            assert prop['type']=='TBitmap' and prop['get']==address and rel.get(prop['address']+4)==3
        ca=image_bytes(c,a,10)
        na=image_bytes(n,b,10)
        assert ca==na and decode(ca,a)[-1].mnemonic=='ret'
        self.storage[a,b]=dict(kind='published_TSpeedButton_Glyph_getter',properties=list(props),sha256=sha(na))

    def resource_loader(self,names):
        c,n=self.images
        helper=load('_bulk_original_LoadStr_contract',LOAD_STR)
        assert 'function LoadResString(ResStringRec: PResStringRec): string;' in SYSTEM_SOURCE.read_text(encoding='latin1')
        terminals=dict(names)
        if 'System.LoadStr' not in terminals:
            terminals['System.LoadStr']=names['System.LoadResString']
        value,proof=helper.runtime_boundary(n,c,self.map_text,terminals.__getitem__,0x407AE0,
                                            'System.LoadStr',self.native)
        self.storage[value,0x407AE0]=proof

    def contnrs_overload(self,index):
        c,n=self.images
        symbol='contnrs.tobjectlist.create'
        target=0x43A634
        assert target in self.native[symbol]
        chunks=index['ranges'][str(target)]['chunks']
        assert chunks==[dict(start=target,end=target+67)]
        text=CONTNRS.read_text(encoding='latin1')
        assert 'constructor TObjectList.Create(AOwnsObjects: Boolean);' in text
        assert 'FOwnsObjects := AOwnsObjects;' in text
        c_terms,n_terms=self.constructor()
        raw,ng=old.ctor.constructor_body(n,target,target+67,n_terms)
        assert ('mov','byte ptr [esi + 0x10], bl') in [(i.mnemonic,i.op_str) for i in decode(raw,target)]
        bounds=code_symbols(self.map_text,c,'Contnrs',allow_methods=True)
        inherited,=self.named['system.tobject.create']
        assert self.native['system.tobject.create']=={0x404544}
        matches=[]
        for at in sorted(self.named[symbol]):
            try:
                code,cg=old.ctor.constructor_body(c,at,bounds[at]['upper_bound'],c_terms)
                pairs={inherited:0x404544,**dict(zip(c_terms,n_terms))}
                patches=prove_body(code,at,c,raw,target,n,pairs)
            except (ValueError,KeyError,AssertionError):
                continue
            link=dict(schema=1,native_va=target,compiled_va=at,size=len(code),compiled_sha256=sha(code),
                      native_sha256=sha(raw),instruction_sizes=[q.size for q in decode(code,at)],
                      patches=patches,compiled_finally_handlers=[])
            assert replay_link(code,at,c,target,link)==raw
            matches.append((at,link,cg,ng))
        at,link,cg,ng=next(iter(matches))
        assert len(matches)==1
        self.storage[at,target]=dict(kind='exact_compiled_TObjectList_Create_Boolean_overload',
                                     signature='constructor TObjectList.Create(AOwnsObjects: Boolean);',
                                     link=link,compiled_graph=cg,native_graph=ng)

    def winhelp_interface(self,names):
        symbol='WinHelpViewer.HelpViewerIntf'
        source=(P/'pascal-vcl-142/WinHelpViewer.pas').read_text(encoding='latin1')
        assert 'HelpViewerIntf: ICustomHelpViewer;' in source and 'HelpViewerIntf := nil;' in source
        left,right=names[symbol],0x90002C
        start=names['WinHelpViewer.Finalization']
        assert self.native['winhelpviewer.finalization']=={0x46EFD4}
        sites=[]
        for pe,base,cell,helper,rel in zip(self.images,(start,0x46EFD4),(left,right),
                                            (names['System.@IntfClear'],0x40761C),self.relocs):
            for offset in (0x2E,0x42):
                mov,call=decode(image_bytes(pe,base+offset,10),base+offset)
                assert mov.bytes[0]==0xB8 and mov.operands[1].imm==cell and rel.get(mov.address+1)==3
                assert call.mnemonic=='call' and call.operands[0].imm==helper
            sites.append([base+0x2e,base+0x42])
        self.storage[left,right]=dict(kind='typed_WinHelpViewer_interface_finalization',sites=sites)

    def retarget_donors(self,paths,needed,ledger):
        c,n=self.images
        accepted={r['va']:r for r in ledger['functions']}
        scopes={}
        for name in paths:
            path=D/name
            receipt=path.relative_to(ROOT).as_posix()
            archive=read(path)
            if archive.get('pins',{}).get('binary_sha256')!=sha(n.__data__):continue
            for q in archive['functions']:
                va,sz=q['va'],q['size']
                possible=sorted(a for a,b in needed if b==va)
                if not possible or q['status']!='full_pascal_exact' or q.get('cfg_profile'):continue
                mark=accepted.get(va,{})
                if receipt not in mark.get('proof_sources',[]) or mark['ranges']!=[[va,va+sz]]:continue
                symbol=q.get('map_symbol') or q.get('symbol')
                if not symbol:continue
                raw=image_bytes(n,va,sz)
                if sha(raw)!=q['native_sha256']:continue
                unit=symbol.split('.')[0].lower()
                if unit not in scopes:
                    try:scopes[unit]=code_symbols(self.map_text,c,unit,allow_methods=True)
                    except (ValueError,KeyError):scopes[unit]={}
                for at in possible:
                    if at not in self.named[symbol.lower()] or at not in scopes[unit]:continue
                    try:
                        upper=scopes[unit][at]['upper_bound']
                        code,cfg=old.prior.managed.bounded(c,at,upper,self.finally_at)
                        if len(code)!=sz:continue
                        la=address_fields(decode(code,at),at,c)
                        ra=address_fields(decode(raw,va),va,n)
                        pairs=dict(self.modules)
                        for left,right in zip(la,ra):
                            if at<=left.target<at+sz:continue
                            if self.evidence(left,right,{}):
                                assert pairs.get(left.target,right.target)==right.target
                                pairs[left.target]=right.target
                        patches=prove_body(code,at,c,raw,va,n,pairs,spans=self.spans,
                                           finally_handlers=(FINALLY,))
                        link=dict(schema=1,native_va=va,compiled_va=at,size=sz,compiled_sha256=sha(code),
                                  native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],
                                  patches=patches,compiled_finally_handlers=[self.finally_at] if cfg.get('frames') else [])
                        assert replay_link(code,at,c,va,link)==raw
                    except (ValueError,AssertionError,KeyError):
                        continue
                    self.storage[at,va]=dict(kind='fully_replayed_admitted_callee_at_current_MAP',
                                             proof=receipt,symbol=symbol,link=link)
                    self.memo.pop((at,va,'relative_branch'),None)

    def leaf_donors(self,paths,needed,ledger,index):
        c,n=self.images
        accepted={r['va']:r for r in ledger['functions']}
        for name in paths:
            source=D/name
            doc=read(source)
            if doc.get('pins',{}).get('binary_sha256')!=sha(n.__data__):continue
            receipt=source.relative_to(ROOT).as_posix()
            for row in doc['functions']:
                va,size=row['va'],row['size']
                sites=[a for a,b in needed if b==va]
                if not sites or receipt not in accepted.get(va,{}).get('proof_sources',[]):continue
                symbol=row.get('map_symbol') or row['symbol']
                if row.get('status')!='full_pascal_exact' or va not in self.native[symbol.lower()]:continue
                signatures=row.get('source',{})
                signature=signatures.get('signature',signatures.get('declaration'))
                if not signature:continue
                raw=image_bytes(n,va,size)
                fields=address_fields(decode(raw,va),va,n)
                if sha(raw)!=row['native_sha256'] or any(not va<=f.target<va+size for f in fields):continue
                if accepted[va]['ranges']!=[[va,va+size]]:continue
                if any(image_bytes(n,b,size)==raw for b in self.native[symbol.lower()] if b!=va):continue
                for at in sites:
                    if at not in self.named[symbol.lower()]:continue
                    code=image_bytes(c,at,size)
                    if code!=raw:continue
                    patches=prove_body(code,at,c,raw,va,n,{})
                    assert all(p['evidence']=='same_internal_instruction' for p in patches)
                    self.storage[at,va]=dict(kind='admitted_recompiled_exact_leaf',report=receipt,
                        symbol=symbol,signature=signature,size=size,native_sha256=sha(raw))

    def frozen_donors(self, paths, needed, ledger):
        c,n=self.images
        by_va={r['va']:r for r in ledger['functions']}
        native_digest=sha(n.__data__)
        for name in paths:
            path=D/name
            report=read(path)
            if report.get('pins',{}).get('binary_sha256')!=native_digest:continue
            receipt=path.relative_to(ROOT).as_posix()
            for row in report.get('functions',[]):
                if row.get('status')!='full_pascal_exact':continue
                relevant={ (p['compiled_target'],p['native_target']) for p in row.get('patches',[])
                           if p.get('evidence')=='pinned_symbol_binding' and (p['compiled_target'],p['native_target']) in needed}
                if (entry:=(row.get('compiled_va'),row.get('va'))) in needed:
                    relevant.add(entry)
                if not relevant:continue
                va,at,size=row['va'],row['compiled_va'],row['size']
                if receipt not in by_va.get(va,{}).get('proof_sources',[]):continue
                if not isinstance(row.get('native_sha256'),str) or not isinstance(row.get('compiled_sha256'),str):continue
                try:
                    code=image_bytes(c,at,size)
                    raw=image_bytes(n,va,size)
                    if sha(code)!=row['compiled_sha256'] or sha(raw)!=row['native_sha256']:continue
                    keys=('compiled_va','size','compiled_sha256','native_sha256','instruction_sizes',
                          'patches','compiled_finally_handlers','cfg_profile')
                    link=dict(schema=1,native_va=va,**{k:row[k] for k in keys if k in row})
                    if link.get('cfg_profile'):continue
                    assert replay_link(code,at,c,va,link)==raw
                except (ValueError,KeyError,AssertionError):
                    continue
                for pair in sorted(relevant):
                    self.storage.setdefault(pair,dict(kind='replayed_frozen_source_witness',report=receipt,
                        caller=va,compiled_caller=at,native_sha256=row['native_sha256'],compiled_sha256=row['compiled_sha256']))

    def rect_contract(self):
        c,n=self.images
        document=read(RECT)
        term,= [q for q in document['functions'] if q['va']==0x4236A8]
        assert term['map_symbol']=='Classes.Rect' and term['status']=='full_pascal_exact'
        va,size=term['va'],term['size']
        at,=self.named['classes.rect']
        raw=image_bytes(n,va,size)
        code=image_bytes(c,at,size)
        assert sha(raw)==term['native_sha256']
        dependency,=self.named['types.rect']
        assert self.native['types.rect']=={0x407E40}
        patches=prove_body(code,at,c,raw,va,n,{dependency:0x407E40})
        assert {p['native_target'] for p in patches}=={0x407E40}
        self.storage[at,va]=dict(kind='complete_original_Rect_body',size=size,sha256=sha(raw))

    def keyboard_layout_literals(self):
        source=(P/'pascal-vcl-142/Forms.pas').read_text(encoding='latin1')
        text=(('KbLayoutRegkeyFmt',r'System\CurrentControlSet\Control\Keyboard Layouts\%.8x'),
              ('KbLayoutRegSubkey','layout text'))
        ca,=self.named['forms.tscreen.getimes']
        na,=self.native['forms.tscreen.getimes']
        for (sym,value),off in zip(text,(169,240)):
            assert "  "+sym+" = '"+value+"';" in source
            pair=[]
            for pe,start,rel in zip(self.images,(ca,na),self.relocs):
                assert rel.get(start+off)==3
                target=old.prior.ptr(pe,start+off)
                data=value.encode('ascii')+bytes(1)
                assert image_bytes(pe,target,len(data))==data
                assert not pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000
                assert not any(k in rel for k in range(target,target+len(data)))
                pair.append(target)
            self.storage[tuple(pair)]=dict(kind='full_declared_PChar_literal',symbol=sym,contents=value)

    def arrow_key_words(self):
        source=(P/'pascal-vcl-142/Mask.pas').read_text(encoding='latin1')
        win=WIN_CONST.read_text(encoding='latin1')
        assert 'ArrowKey: array[Boolean] of Word = (VK_LEFT, VK_RIGHT);' in source
        assert re.search(r'\bVK_LEFT\s*=\s*(?:\$25|37)\s*;',win)
        assert re.search(r'\bVK_RIGHT\s*=\s*(?:\$27|39)\s*;',win)
        ca,=self.named['mask.tcustommaskedit.setcursor']
        na,=self.native['mask.tcustommaskedit.setcursor']
        offsets=(300,369,414)
        addresses=[]
        for pe,start,rel in zip(self.images,(ca,na),self.relocs):
            data=old.prior.ptr(pe,start+offsets[0])
            assert image_bytes(pe,data,4)==bytes.fromhex('25002700')
            assert [old.prior.ptr(pe,start+k) for k in offsets]==[data]*3
            assert all(rel.get(start+k)==3 for k in offsets)
            assert not any(k in rel for k in range(data,data+4))
            mentions=[r for r,kind in rel.items() if kind==3 and old.prior.ptr(pe,r)==data]
            assert mentions==[start+k for k in offsets]
            fields=address_fields(decode(image_bytes(pe,start,621),start),start,pe)
            uses=[f for f in fields if f.target==data]
            assert [f.offset for f in uses]==list(offsets)
            for f in uses:
                operand=f.offset+start
                assert f.kind=='image_memory'
                ins,=decode(image_bytes(pe,operand-4,8),operand-4)
                assert ins.mnemonic=='movzx' and ins.operands[1].type==X86_OP_MEM and ins.operands[1].size==2
                assert image_bytes(pe,operand-4,4)==bytes.fromhex('0fb70445')
            addresses.append(data)
        self.storage[tuple(addresses)]=dict(kind='bounded_static_VK_key_table',signature='array[Boolean] of Word',
                                            values=[0x25,0x27],call_sites=list(offsets))

    def drag_save_slot(self):
        c,n=self.images
        source=(P/'pascal-vcl-142/Controls.pas').read_text(encoding='latin1')
        assert 'DragSave: TDragObject;' in source
        document=read(DRAG_HOOKS)
        cv,nv=old.prior.class_identity(c,n,'TDragObject')
        addresses=[]
        for i,(pe,table,rels) in enumerate(zip(self.images,(cv,nv),self.relocs)):
            vars_found=[]
            for method,off in (('BeforeDestruction',-24),('AfterConstruction',-28)):
                start=old.prior.ptr(pe,table+off)
                assert rels.get(table+off)==3
                row,=[r for r in document['functions'] if r['name']=='TDragObject.'+method]
                if i:
                    assert start==row['va'] and sha(image_bytes(pe,start,13))==row['native_sha256']
                else:
                    assert self.named['controls.tdragobject.'+method.lower()]=={start}
                assert image_bytes(pe,start+5,3)==b'\x33\xc0\xa3' and rels.get(start+8)==3
                vars_found.append(old.prior.ptr(pe,start+8))
            assert len(set(vars_found))==1
            addresses.append(vars_found[0])
        assert addresses[1]==document['drag_save']['native']
        self.storage[tuple(addresses)]=dict(kind='typed_drag_save_slot_from_two_verified_VMT_hooks',
                                            writer_slots=[-24,-28])

    def type_pair(self, compiled_class, native_class, native_unit):
        key=(compiled_class.lower(),native_class.lower(),native_unit.lower())
        if key in self.owners:return self.owners[key]
        result=None
        cc,nn,nu=key
        classes=[r for r in self.metadata.values() if r['name'].lower()==nn and
                 (r.get('unit') or nu).lower()==nu]
        if len(classes)==1:
            actual=classes[0]
            c,n=self.images
            name=re.search(r'\b'+re.escape(compiled_class)+r'\b',self.map_text,re.I)
            if name:
                vals=old.prior.base.meta.vmts(c,name[0])
                vmt=actual['vmt']
                if len(vals)==1:
                    cv=vals[0]
                    compiled=old.scene.class_identity(c,cv)
                    original=old.scene.class_identity(n,vmt)
                    if original and compiled and original['name']==actual['name'] and original['instance_size']==actual['size']:
                        def parent(pe,table):
                            cell=old.prior.ptr(pe,table-36)
                            return old.scene.class_identity(pe,old.prior.ptr(pe,cell)) if cell else None
                        cparent,nparent=parent(c,cv),parent(n,vmt)
                        def canon(p):
                            name=p['name'].lower()
                            return 'tgl'+name[4:] if name.startswith('tosw') else name
                        if cparent and nparent and canon(cparent)==canon(nparent):
                            result=dict(compiled=compiled,native=original,compiled_parent=cparent['name'],
                                        native_parent=nparent['name'],metadata=actual)
        self.owners[key]=result
        return result


    def gutter_mark_bindings(self,rows):
        c,n=self.images
        for name,width,base in (('TSynGutterMarkView',28,'tobject'),('TSynGutterMarkListView',32,'tlist')):
            at,=old.prior.base.meta.vmts(c,name)
            assert old.scene.class_identity(c,at)['instance_size']==width
            assert parent_identity(c,at,self.relocs[0])==base
        at,=self.named['synedit.tcustomsynedit.paintgutter']
        vmt,=old.prior.base.meta.vmts(c,'TCustomSynEdit')
        assert old.scene.class_identity(c,vmt)['instance_size']==1080
        assert dispatch_target(c,vmt,224,'vmt',self.relocs[0])==at
        self.mark_gutter_compiled=dict(vmt=vmt,gutter=at,slot=224,body_names=self.named)
        b=0x8BCFA4
        a,=self.named['synguttermarkviews.tsynguttermarkview.getisbookmark']
        x=image_bytes(c,a,8)
        y=image_bytes(n,b,8)
        assert x==y==bytes.fromhex('837818000f9dc0c3')
        for pe,at,bb in ((c,a,x),(n,b,y)):
            seq=decode(bb,at)
            assert not address_fields(seq,at,pe)
            closed_cfg(seq,at,(),())
        self.storage[a,b]=dict(kind='identical_compiled_Mark_IsBookmark_predicate',bookmark_number_offset=24,sha256=sha(y))



    def gutter_terminal_map(self,entries,manifest,ledger):
        c,n=self.images
        primary={
            0x8ADA78:(382,'synedit.drawmark',{
                179:(0x47ECB0,34,'imglist.tcustomimagelist.draw',None),
                355:(0x8A51F0,215,'syneditmiscclasses.tsyninternalimage.draw','native_editor')}),
            0x8ADC18:(2067,'synedit.tcustomsynedit.paintgutter',{
                44:(0x8BCE5C,58,'synedit.tcustomsynedit.rowtoline','native_row'),
                128:(0x4236A8,38,'classes.rect','native_rectangle'),
                323:(0x8AC1C8,4,'synedit.tcustomsynedit.getfont','base'),
                398:(0x43A1F4,7,'math.max','native_math'),
                432:(0x8BCE20,58,'synedit.tcustomsynedit.linetorow','native_editor'),
                561:(0x8A43DC,110,'syneditmiscclasses.tsyngutter.formatlinenumber','native_editor'),
                1197:(0x8A4984,263,'syneditmiscclasses.tsynglyph.draw','native_editor')}),
        }
        proof_ledger={q['va']:q for q in ledger['functions']}
        names=defaultdict(set)
        for r in entries:names[r['segment'],r['symbol'].lower()].add(r['address'])
        source=(P/'pascal-synedit78/upstream/SynEdit.pas').read_text(encoding='latin1')
        assert "fInternalImage := TSynInternalImage.Create( HINSTANCE," in source
        h,=names[2,'sysinit.hinstance']
        store=0x407DA4
        call,write=decode(image_bytes(n,store,10),store)
        assert image_bytes(n,store-2,2)==b'\x6A\0' and call.operands[0].imm==0x407CD4
        assert self.imports[1](0x407CD4)==(b'kernel32.dll',b'GetModuleHandleA')
        assert write.bytes[0]==0xA3 and self.relocs[1][write.address+1]==3
        orig=old.prior.ptr(n,write.address+1)
        assert orig==0x8FD668
        for pe,a in ((c,h),(n,orig)):
            sec=pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase)
            assert sec.Name.rstrip(b'\0')==b'BSS' and sec.Characteristics&0x80000000
        self.storage[h,orig]=dict(kind='typed_SysInit_module_handle',native_initializer=write.address)
        for va,(size,symbol,targets) in primary.items():
            ca,=self.named[symbol]
            f=[{q.offset:q for q in address_fields(decode(image_bytes(pe,at,size),at),at,pe)}
               for pe,at in ((c,ca),(n,va))]
            for off,(native,length,terminal,proof) in targets.items():
                a,b=f[0][off].target,f[1][off].target
                assert f[0][off].relative and f[1][off].relative
                assert b==native and a in self.named[terminal]
                compare=[]
                for pe,start in ((c,a),(n,b)):
                    raw=image_bytes(pe,start,length)
                    ins=decode(raw,start)
                    fields=address_fields(ins,start,pe)
                    cfg=closed_cfg(ins,start,fields,())
                    canon=bytearray(raw)
                    for q in fields:
                        canon[q.offset:q.offset+q.width]=bytes(q.width)
                    compare.append((raw,canon))
                assert compare[0][1]==compare[1][1] and len(compare[1][0])==length
                if proof:
                    if proof=='base':
                        report=None
                        rows=[f for l in [manifest['pascal'],*manifest['pascal_layers']] for f in l['functions']]
                    else:
                        report=GUTTER_REPORTS[proof]
                        rows=read(report)['functions']
                        assert report.relative_to(ROOT).as_posix() in proof_ledger[b]['proof_sources']
                    previous,=[q for q in rows if q['va']==b]
                    digest=previous.get('native_sha256') or previous['baseline_sha256']
                    assert previous['size']==length and sha(compare[1][0])==digest
                    assert proof_ledger[b]['ranges']==[[b,b+length]]
                elif native==0x47ECB0:
                    # Only this overload adds the stored drawing style and
                    # image type before invoking the fuller overload.
                    assert compare[0][0]==compare[1][0]
                    assert len(compare[1][0])==34 and compare[1][0][-3:]==bytes.fromhex('c20c00')
                    assert self.native[terminal]>={native,0x47ECD4}
                    report=None
                self.storage[a,b]=dict(kind='complete_SynEdit_gutter_compatible_callee_scope',
                    compiled_map_symbol=terminal,caller=va,operand_offset=off,
                    compiled_sha256=sha(compare[0][0]),native_sha256=sha(compare[1][0]),
                    native_scope_length=length,frozen_proof=report.relative_to(D).as_posix() if report else None)


    def gutter_color_helpers(self):
        c,n=self.images
        a,=self.named['syneditmiscprocs.syndrawgradient']
        b=0x8A33F8
        pairs=[{f.offset:f for f in address_fields(decode(image_bytes(pe,at,521),at),at,pe)}
               for pe,at in ((c,a),(n,b))]
        seen=[]
        for off,va,sz,symbol,signature in (
            (31,0x408FC4,1,'windows.getrvalue','EAX COLORREF low byte'),
            (46,0x408FC8,4,'windows.getgvalue','EAX COLORREF bits 8 through 15'),
            (61,0x408FCC,4,'windows.getbvalue','EAX COLORREF bits 16 through 23'),
            (165,0x8A2E44,19,'syneditmiscprocs.minmax','register Integer clamp EAX/EDX/ECX'),
        ):
            lc,nc=pairs[0][off],pairs[1][off]
            assert lc.relative and nc.relative and lc.target in self.named[symbol] and nc.target==va
            at=lc.target
            x,y=image_bytes(c,at,sz),image_bytes(n,va,sz)
            witness={}
            for pe,entry,body in ((c,at,x),(n,va,y)):
                ins=decode(body,entry)
                fs=address_fields(ins,entry,pe)
                closed_cfg(ins,entry,fs,())
            if va==0x8A2E44:
                prev,=[r for r in read(EXPERIMENTS/'synedit-78/proof.json')['functions'] if r['va']==va]
                assert (prev.get('native_sha256') or prev['baseline_sha256'])==sha(y) and prev['size']==19
                rules={}
                fs=[address_fields(decode(body,entry),entry,pe)
                    for pe,entry,body in ((c,at,x),(n,va,y))]
                assert len(fs[0])==len(fs[1])==2
                for f,g,which in zip(*fs,('math.min','math.max')):
                    assert f.offset==g.offset and f.relative and g.relative
                    assert f.target in self.named[which] and g.target in self.native[which]
                    val,other=[image_bytes(pe,q.target,7) for pe,q in zip(self.images,(f,g))]
                    assert val==other and val[-1:]==b'\xc3'
                    for pe,q in zip(self.images,(f,g)):
                        pieces=decode(val,q.target)
                        assert all(h.relative and q.target<=h.target<q.target+7 for h in address_fields(pieces,q.target,pe))
                        closed_cfg(pieces,q.target,address_fields(pieces,q.target,pe),())
                    rules[f.target]=g.target
                patches=prove_body(x,at,c,y,va,n,rules)
                witness=dict(schema=1,native_va=va,compiled_va=at,size=19,
                    compiled_sha256=sha(x),native_sha256=sha(y),instruction_sizes=[i.size for i in decode(x,at)],
                    patches=patches,compiled_finally_handlers=[])
                assert replay_link(x,at,c,va,witness)==y
            else:
                assert x==y and not address_fields(decode(x,at),at,c)
                assert not address_fields(decode(y,va),va,n)
            self.storage[at,va]=dict(kind='complete_gutter_color_helper_ABI',link=witness,
                map_symbol=symbol,scope_size=sz,abi=signature,full_body_sha256=sha(y))


    def synedit_command_compiled_owners(self, rows, ledger):
        c,n=self.images
        vmt,=old.prior.base.meta.vmts(c,'TCustomSynEdit')
        assert old.scene.class_identity(c,vmt)['instance_size']==1080
        start,=self.named['synedit.tcustomsynedit.executecommand']
        assert dispatch_target(c,vmt,312,'vmt',self.relocs[0])==start
        paint_lock,=self.named['synedit.tcustomsynedit.incpaintlock']
        # The outer finally address is at +34, and the following source-mapped
        # end-of-case cleanup begins with its FS-chain restoration.
        outer=old.prior.ptr(c,start+35)
        assert self.relocs[0].get(start+35)==3
        end=outer-0x60
        assert image_bytes(c,end,8)==bytes.fromhex('33c05a5959648910')
        paths=command_cases(c,start,end,self.relocs[0],paint_lock)
        for va,(_,_,name) in COMMAND_CASES.items():
            assert self.named['synedit.tcustomsynedit.'+name.lower()]=={paths[va]['target']}
        parent,=self.named['synedit.tcustomsynedit.sethighlighter']
        callback=command_edge(c,parent,89)
        assert self.named['synedit.tcustomsynedit.highlighterattrchanged']=={callback}
        prev=admitted_command_anchor(n,HIGH_LIGHTER_SETTER,'synedit-wordwrap-more-20261117',
                                     ledger,'synedit.tcustomsynedit.sethighlighter')
        patches=prev['link_proof']['patches']
        code,raw=[image_bytes(pe,at,96) for pe,at in zip(self.images,(parent,HIGH_LIGHTER_SETTER))]
        for p in patches:
            off=p['offset']
            if off in (22,50):
                assert p['width']==4
                assert self.relocs[0].get(parent+off)==3
                assert old.prior.ptr(c,parent+off)==callback
        def without_fields(body):
            result=bytearray(body)
            for p in patches:
                off=p['offset']
                result[off:off+p['width']]=bytes(p['width'])
            return result
        assert without_fields(code)==without_fields(raw)
        paths[0x8B9B28]=dict(kind='source_mapped_Highlighter_setter_callback',
                             setter=parent,operand=parent+89,target=callback)
        for va,(native,offset,symbol) in COMMAND_CHILDREN.items():
            parent=paths[native]['target']
            target=command_edge(c,parent,offset)
            assert target in self.named[symbol]
            paths[va]=dict(kind='source_mapped_typed_callee',symbol=symbol,
                           parent=parent,operand=parent+offset,target=target)
        self.synedit_command_compiled=paths


    def synedit_command_admitted(self, paths, needed, ledger):
        c,n=self.images
        accepted={r['va']:r for r in ledger['functions']}
        for relpath in paths:
            path=D/relpath
            archive=read(path)
            if archive.get('pins',{}).get('binary_sha256')!=sha(n.__data__):continue
            receipt=path.relative_to(ROOT).as_posix()
            for q in archive['functions']:
                va,sz=q['va'],q['size']
                possible=sorted(a for a,b in needed if b==va)
                if not possible or q['status']!='full_pascal_exact':continue
                mark=accepted.get(va,{})
                if receipt not in mark.get('proof_sources',[]) or mark['ranges']!=[[va,va+sz]]:continue
                symbol=(q.get('map_symbol') or q.get('symbol') or '').lower()
                if not symbol:continue
                for a in possible:
                    current=[key for key in self.by_va[a] if key==symbol]
                    if va==0x8A1304 and symbol=='synedittypes.displaycoord':
                        current=[key for key in self.by_va[a] if key=='synedittypes.buffercoord']
                    if len(current)!=1:continue
                    try:
                        pair=[self.command_scope_signature(pe,at,sz) for pe,at in zip(self.images,(a,va))]
                        assert sha(pair[1][0])==q['native_sha256']
                        assert pair[0][1:]==pair[1][1:]
                    except (ValueError,KeyError,AssertionError):continue
                    self.storage[a,va]=dict(kind='retained_admitted_SynEdit_callee_same_instruction_ABI',
                                            receipt=receipt,compiled_map_symbol=current[0],accepted_symbol=symbol,
                                            scope_size=sz,compiled_sha256=sha(pair[0][0]),native_sha256=q['native_sha256'],
                                            abi_evidence=pair[0][2])
                    self.memo.pop((a,va,'relative_branch'),None)

    @staticmethod
    def command_scope_signature(pe,at,size):
        raw=image_bytes(pe,at,size)
        ins=decode(raw,at)
        fields=address_fields(ins,at,pe)
        canon=bytearray(raw)
        for f in fields:
            canon[f.offset:f.offset+f.width]=bytes(f.width)
        tails=[(i.address-at,i.bytes.hex()) for i in ins if i.mnemonic=='ret']
        assert tails
        return raw,canon,tails,[(f.offset,f.width,f.kind) for f in fields]

    def synedit_command_retained_undo(self, index):
        c,n=self.images
        va=0x8A6A38
        path='pascal-synedit78/upstream/SynEditTextBuffer.pas'
        declaration='procedure TSynEditUndoList.AddChange(AReason: TSynChangeReason; const AStart,'
        source=(P/path).read_text('latin1')
        assert declaration in source
        assert 'AEnd: TBufferCoord; const ChangeText: string; SelMode: TSynSelectionMode);' in source
        name='synedittextbuffer.tsyneditundolist.addchange'
        a,=self.named[name]
        assert self.synedit_command_compiled[va]['target']==a
        assert self.synedit_command_native[va]['parent']==0x8BA028
        assert index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+180),dict(start=va+203,end=va+212)]
        signatures=[self.command_scope_signature(pe,at,212) for pe,at in zip(self.images,(a,va))]
        assert signatures[0][1:]==signatures[1][1:]
        assert signatures[0][2]==[(209,'c20c00')]
        self.storage[a,va]=dict(kind='retained_exact_undo_method_entry_and_register_stack_contract',
                                 symbol=name,source=path,argument_registers=['Self','AReason','AStart'],
                                 stack_bytes=12,scope_size=212,scope_hashes=[sha(q[0]) for q in signatures])
        self.memo.pop((a,va,'relative_branch'),None)



    def synedit_command_retained_selection(self, ledger):
        c,n=self.images
        va=0x8AC3B0
        prior=admitted_command_anchor(n,va,'ui-synedit-20261116c',ledger,'synedit.tcustomsynedit.getseltext')
        assert prior['size']==1244
        a,=self.named['synedit.tcustomsynedit.getseltext']
        source=(P/COMMAND_SOURCE).read_text('latin1')
        assert 'function TCustomSynEdit.GetSelText: string;' in source
        assert 'property SelText: string read GetSelText write SetSelTextExternal;' in source
        ca=self.synedit_command_compiled[0x8BA028]['target']
        signature=dict(frames=1,constructor=False,epilogue='5f5e5b8be55dc3',expanded_finally=True)
        cut=code_symbols(self.map_text,c,'synedit',allow_methods=True)[a]['upper_bound']
        proofs=[]
        for pe,start,upper,size,caller,handler in (
            (c,a,cut,1243,ca,self.finally_at),(n,va,va+1244,1244,0x8BA028,FINALLY),
        ):
            assert image_bytes(pe,start+41,7)==bytes.fromhex('8955f88945fc33')
            assert image_bytes(pe,caller+484,6)==bytes.fromhex('8d55c88b45fc')
            assert command_edge(pe,caller,491)==start
            assert image_bytes(pe,caller+495,3)==bytes.fromhex('8b45c8')
            raw,graph=scoped_body(pe,start,upper,dict(signature,size=size),handler,())
            proofs.append(dict(size=size,sha256=sha(raw),graph=graph))
        self.storage[a,va]=dict(kind='retained_Delphi_AnsiString_selection_result',
                                map_symbol='synedit.tcustomsynedit.getseltext',
                                frozen_receipt='experiments/ui-synedit-20261116c/proof.json',
                                argument_registers=['Self','var AnsiString result'],return_cleanup=0,
                                call_operand_offset=491,scopes=proofs)
        self.memo.pop((a,va,'relative_branch'),None)

    def synedit_command_strcat(self, index):
        c,n=self.images
        a,=self.named['sysutils.strcat']
        va=0x40D77C
        assert self.native['sysutils.sub_0040d77c']=={va}
        assert index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+31)]
        source=(P/'pascal-fast-rtl-123/SysUtils.pas').read_text('latin1')
        assert 'function StrCat(Dest: PChar; const Source: PChar): PChar;' in source
        graphs=[]
        for pe,at,raw,calls,which in (
            (c,a,'53568bf28bd88bc3e8000000008bd6e8000000008bc35e5bc3',(9,16),0),
            (n,va,'5356518bf28bd88bc3e8000000008bd6e800000000891c248b04245a5e5bc3',(10,17),1),
        ):
            expected=bytes.fromhex(raw)
            code=image_bytes(pe,at,len(expected))
            ins=decode(code,at)
            fs=address_fields(ins,at,pe)
            assert [(f.offset,f.width,f.relative) for f in fs]==[(off,4,True) for off in calls]
            canon=bytearray(code)
            for f,name in zip(fs,('sysutils.strend','sysutils.strcopy')):
                lookup=self.native if which else self.named
                assert lookup[name]=={f.target}
                canon[f.offset:f.offset+f.width]=bytes(f.width)
            assert canon==expected
            graphs.append(closed_cfg(ins,at,fs,()))
        self.storage[a,va]=dict(kind='retained_Borland_StrCat_PChar_register_contract',
                                ABI='EAX Dest, EDX Source, result EAX, no stack arguments',graphs=graphs)
        self.memo.pop((a,va,'relative_branch'),None)

    def synedit_command_literals(self):
        source=(P/COMMAND_SOURCE).read_text(encoding='latin1')
        for va,(symbol,size,literals) in {
            0x8BA028:('synedit.tcustomsynedit.dotabkey',1525,(
                (914,0x8BA628,b'\x09\0',b'\xff\xff\xff\xff\x01\0\0\0','TSynTabChar'),)),
            0x8BAD44:('synedit.tcustomsynedit.doblockindent',723,(
                (286,0x8BB020,b'\x09\0',b'\xff\xff\xff\xff\x01\0\0\0','Spaces := #9;'),
                (308,0x8BB02C,b'\r\n\0',b'\xff\xff\xff\xff\x02\0\0\0','Spaces+#13#10'),)),
            0x8BB080:('synedit.tcustomsynedit.doblockunindent',1027,(
                (383,0x8BB484,b'\r\n\0',b'','#13#10'),)),
            0x8B36E0:('synedit.tcustomsynedit.insertblock',60,(
                (44,0x8B371C,b'\x80\0',b'','StatusChanged([scSelection]);'),)),
        }.items():
            c,n=self.images
            a,=self.named[symbol]
            for off,va_literal,data,header,text in literals:
                assert text in source
                if text=='TSynTabChar':
                    assert 'TSynTabChar = #9;' in (P/Path(COMMAND_SOURCE).with_name('SynEditTypes.pas')).read_text('latin1')
                points=[]
                for pe,at,relocs in zip(self.images,(a,va),self.relocs):
                    assert relocs.get(at+off)==3
                    pointer=old.prior.ptr(pe,at+off)
                    assert at+size<=pointer<len(data)+len(header)+at+size+32
                    assert image_bytes(pe,pointer-len(header),len(header)+len(data))==header+data
                    section=pe.get_section_by_rva(pointer-pe.OPTIONAL_HEADER.ImageBase)
                    assert section and not section.Characteristics&0x80000000
                    assert all(i not in relocs for i in range(pointer-len(header),pointer+len(data)))
                    points.append(pointer)
                assert points[1]==va_literal
                self.storage[tuple(points)]=dict(kind='source_declared_immutable_SynEdit_literal',
                                                 symbol=symbol,offset=off,source_expression=text,
                                                 data=data.hex(),header=header.hex())



    def vector_format_dependencies(self, entries, manifest, ledger, native_storage):
        c,n=self.images
        methods={}
        for key in VECTOR_NATIVE:
            at,=self.named[key]
            methods[key]=at
        register=methods['glvectorfileobjects.registervectorfileformat']
        get=methods['glvectorfileobjects.getvectorfileformats']
        add=methods['glvectorfileobjects.tvectorfileformatslist.add']
        assert command_edge(c,register,20)==get and command_edge(c,register,29)==add
        cv,=old.prior.base.meta.vmts(c,'TVectorFileFormatsList')
        storage=vector_storage_scope(c,get,cv,self.relocs[0])
        key='glvectorfileobjects.vvectorfileformats'
        assert [r['address'] for r in entries if r['segment']==2 and r['symbol'].lower()==key]==[storage['cell']]
        source=(P/VECTOR_SOURCE).read_text('latin1')
        assert 'vVectorFileFormats : TVectorFileFormatsList;' in source
        assert 'vVectorFileFormats:=TVectorFileFormatsList.Create;' in source
        assert 'vVectorFileFormats.Free;' in source
        for left,right in ((storage['cell'],native_storage['cell']),(cv-76,VECTOR_LIST-76)):
            self.storage[left,right]=dict(kind='typed_TVectorFileFormatsList_original_storage',
                                          compiled=storage,native=native_storage)
        a,b=storage['ctor'],native_storage['ctor']
        assert storage['list_width']==24 and native_storage['list_width']==28
        assert self.named['persistentclasses.tpersistentobjectlist.create']=={a}
        ch,nh=self.constructor()
        profiles=[dict(size=size,epilogue='5e5bc3',frames=0,constructor=True) for size in (60,64)]
        left,lcfg=scoped_body(c,a,a+60,profiles[0],self.finally_at,ch)
        right,rcfg=scoped_body(n,b,b+64,profiles[1],FINALLY,nh)
        assert right[18:22]==bytes.fromhex('c6461801')
        # The original constructor owns and initializes the additional native
        # Boolean field. The recovered getter calls the same original entry.
        def erase(image,at,raw):
            result=bytearray(raw)
            for f in address_fields(decode(raw,at),at,image):
                result[f.offset:f.offset+f.width]=bytes(f.width)
            return result
        x,y=erase(c,a,left),erase(n,b,right)
        assert x==y[:18]+y[22:]
        self.storage[a,b]=dict(kind='retained_original_TPersistentObjectList_constructor',
                               compiled=lcfg,native=rcfg,width=[24,28],
                               native_field_initializer=dict(offset=24,type='Boolean',value=True))
        a,=self.named['persistentclasses.tpersistentobjectlist.add']
        b=0x89DD90
        assert command_edge(c,add,98)==a and command_edge(n,VECTOR_NATIVE['glvectorfileobjects.tvectorfileformatslist.add'],98)==b
        mark,=[r for r in ledger['functions'] if r['va']==b]
        adopted,=[q for part in [manifest['pascal'],*manifest['pascal_layers']] if part.get('module')=='persistent_list'
                   for q in part['functions'] if q['va']==b]
        assert mark['ranges']==[[b,b+44]] and adopted['map_symbol']=='StorageList.TStorageList.Add'
        assert adopted['baseline_sha256']==sha(image_bytes(n,b,44))
        pair=[self.command_scope_signature(pe,at,44) for pe,at in ((c,a),(n,b))]
        assert pair[0][1:]==pair[1][1:]
        self.storage[a,b]=dict(kind='retained_TPersistentObjectList_Add_from_pinned_layer',size=44,
                               ABI='EAX list, EDX object, returned EAX list index',
                               compiled_sha256=sha(pair[0][0]),native_sha256=sha(pair[1][0]))
        self.vector_owners=dict(compiled=methods,native=VECTOR_NATIVE)


    def vector_format_lookup_bindings(self, entries, ledger):
        c,n=self.images
        nv=0x4F6C38
        cv,=old.prior.base.meta.vmts(c,'TGLBaseMesh')
        load_stream,=self.named['glvectorfileobjects.tglbasemesh.loadfromstream']
        nc=self.vector_owners['native']['glvectorfileobjects.getvectorfileformats']
        cc=self.vector_owners['compiled']['glvectorfileobjects.getvectorfileformats']
        mappings=[vector_lookup_edge(pe,vmt,parent,getter,relocs,j) for j,(pe,vmt,parent,getter,relocs)
                  in enumerate(zip(self.images,(cv,nv),(load_stream,0x509468),(cc,nc),self.relocs))]
        at,=self.named[VECTOR_FIND_SYMBOL]
        va=VECTOR_FIND
        assert [q['find'] for q in mappings]==[at,va]
        self.vector_owners['compiled'][VECTOR_FIND_SYMBOL]=at
        self.vector_owners['native'][VECTOR_FIND_SYMBOL]=va
        self.vector_lookup=mappings
        wrapped=admitted_command_anchor(n,0x4F7194,'fast-script-98ad',ledger,'glvectorfileobjects.tvectorfileformatslist.findext')
        finder,=self.named['glvectorfileobjects.tvectorfileformatslist.findext']
        assert command_edge(c,at,74)==finder and command_edge(n,va,74)==0x4F7194
        clauses=[self.command_scope_signature(pe,addr,152) for pe,addr in ((c,finder),(n,0x4F7194))]
        assert sha(clauses[1][0])==wrapped['native_sha256'] and clauses[0][1:]==clauses[1][1:]
        self.storage[finder,0x4F7194]=dict(kind='admitted_TVectorFileFormatsList_FindExt_same_scope',size=152,
                        compiled_sha256=sha(clauses[0][0]),native_sha256=wrapped['native_sha256'])
        fn,=self.named['system.loadresstring']
        native_loader=0x407AE0
        assert self.native['system.loadstr']=={native_loader}
        source=(P/VECTOR_SOURCE).read_text('latin1')
        assert 'EInvalidVectorFile = class(Exception);' in source
        assert 'EInvalidVectorFile.CreateFmt(glsUnknownExtension,' in source
        native_res_expected='Unknown file extension (%s), maybe you forgot to add the support unit to your uses? (%s?)'
        pair=[]
        cl=[]
        loader_graphs=[]
        for j,(pe,start,ld,rel) in enumerate(zip(self.images,(at,va),(fn,native_loader),self.relocs)):
            assert all(rel.get(start+off)==3 for off in (112,141,156))
            prefix=old.prior.ptr(pe,start+112)
            assert ansi_literal(pe,prefix)==b'\xff'*4+b'\x07\0\0\0OSWFile\0'
            cell=old.prior.ptr(pe,start+141)
            assert rel.get(cell)==3
            descriptor=old.prior.ptr(pe,cell)
            module,strings=resource_string_identity(pe,descriptor)
            assert strings=={0:native_res_expected}
            assert rel.get(descriptor)==3 and old.prior.ptr(pe,descriptor)==module
            if j:
                assert cell==0x8FBFA4 and module==0x8FD668
            else:
                assert [r['address'] for r in entries if r['segment']==2 and r['symbol'].lower()=='sysinit.hinstance']==[module]
            pair.append(cell)
            exc=old.prior.ptr(pe,start+156)
            assert rel.get(exc)==rel.get(exc+32)==rel.get(exc+40)==3
            identity=old.prior.ptr(pe,exc)
            assert identity==exc+76
            assert old.prior.ptr(pe,exc+32)==identity
            assert image_bytes(pe,identity,19)==b'\x12EInvalidVectorFile'
            assert old.prior.ptr(pe,exc+36)==12
            ancestor=old.prior.ptr(pe,exc+40)
            assert rel.get(ancestor)==3
            ancestor_vmt=old.prior.ptr(pe,ancestor)
            field=ancestor_vmt-44
            assert rel.get(field)==3
            assert image_bytes(pe,old.prior.ptr(pe,field),10)==b'\x09Exception'
            cl.append(exc)
            assert command_edge(pe,start,146)==ld
            length=86+j
            body=image_bytes(pe,ld,length)
            save=8+j
            assert body[save:save+7]==bytes.fromhex('8bf28bd885db74')
            linkage=command_edge(pe,ld,50+j)
            assert self.imports[j](linkage)==(b'user32.dll',b'LoadStringA')
            ins=decode(body,ld)
            fs=address_fields(ins,ld,pe)
            assert body[-1:]==b'\xc3'
            loader_graphs.append(closed_cfg(ins,ld,fs,()))
        self.storage[tuple(pair)]=dict(kind='typed_Delphi_GLStrings_UnknownExtension_resource_record',
                                      text=native_res_expected)
        self.storage[tuple(cl)]=dict(kind='relocated_EInvalidVectorFile_class_storage',
                                    instance_size=12,parent='Exception')
        self.storage[fn,native_loader]=dict(kind='retained_Delphi_System_LoadResString_ABI',
                      ABI='EAX PResStringRec, EDX AnsiString result slot',imports='user32.LoadStringA',graphs=loader_graphs)

    def owner_pair(self,row,at):
        if row.get('vector_format'):
            name=row['symbol'].lower()
            assert self.vector_owners['compiled'][name]==at and self.vector_owners['native'][name]==row['va']
            if name==VECTOR_FIND_SYMBOL:
                return dict(kind='paired_VectorFileFormats_lookup_from_LoadFromStream',paths=self.vector_lookup)
            return dict(kind='typed_Delphi_vector_format_registration',
                        original_initializer=0x54FA58,owner=row['va'],compiled_entry=at)
        if row.get('synedit_command'):
            compiled=self.synedit_command_compiled[row['va']]
            assert compiled['target']==at
            return dict(kind='paired_SynEdit_command_owner',native=self.synedit_command_native[row['va']],
                        compiled=compiled)
        if row.get('mark_gutter'):
            assert self.named[row['symbol'].lower()]=={at}
            return dict(self.gutter_native[row['va']],compiled_vmt=self.mark_gutter_compiled['vmt'],
                        compiled_gutter=self.mark_gutter_compiled['gutter'],
                        compiled_symbol=row['symbol'],compiled_entry=at)

        if row.get('multimon_callback'):
            scope=self.multimon_callbacks[row['symbol'].lower()]
            assert scope==(at,row['va'])
            return dict(kind='paired_typed_MultiMon_initializer_callback',variable=row['multimon_slot'],
                        compiled=at,native=row['va'])
        if row.get('incoming'):
            witness=self.incoming_owners[row['va']]
            assert witness['edge']['compiled_target']==at
            c=self.images[0]
            assert sha(image_bytes(c,at,row['size']))==row['compiled_sha256']
            assert sha(image_bytes(c,witness['parent_compiled'],witness['parent_size']))==witness['parent_hash']
            return witness
        if row.get('nested_owner'):
            witness=self.lexical_owners[row['va']]
            proof=witness['link']
            assert at==proof['compiled_va']
            code=image_bytes(self.images[0],at,proof['size'])
            assert sha(code)==proof['compiled_sha256']
            assert replay_link(code,at,self.images[0],row['va'],proof)==image_bytes(self.images[1],row['va'],proof['size'])
            return witness
        if (witness:=row.get('dispatch')):
            c,n=self.images
            r,s=self.relocs
            original=native_dispatch_owner(n,row,self.classes,s)
            name=witness.get('compiled_class',witness['class'])
            unit,decl,_=row['symbol'].split('.')
            assert name.lower()==decl.lower()
            cv,=old.prior.base.meta.vmts(c,name)
            compiled=old.scene.class_identity(c,cv)
            assert compiled and compiled['name']==name
            assert compiled['instance_size']==original['instance_size']
            assert r.get(cv-76)==3 and old.prior.ptr(c,cv-76)==cv
            assert parent_identity(c,cv,r)==parent_identity(n,witness['vmt'],s)
            assert dispatch_target(c,cv,witness['slot'],witness['style'],r)==at
            return dict(kind='paired_Delphi_dispatch_owner',compiled=compiled,native=original,
                        slot=witness['slot'],style=witness['style'])
        ns=row['native_name'].lower()
        cs=row['symbol'].lower()
        if row.get('reference_system_body'):
            ref=SYSTEM_SOURCE.read_text(encoding='latin1')
            source=(P/row['source']).read_text(encoding='latin1')
            member=ns.split('.',1)[1]
            assert ns=='system.'+member and cs=='stocksystemtext.'+member
            pattern=r'(?ims)^function '+re.escape(member)+r'\([^\n]*Cardinal[^\n]*\): Cardinal;.*?^end;'
            original,=re.findall(pattern,ref[ref.lower().index('\nimplementation'):])
            extracted,=re.findall(pattern,source[source.lower().index('\nimplementation'):])
            assert original==extracted
            return dict(kind='published_Delphi_System_body_preserved_in_standalone_unit',
                        member=member,reference=SYSTEM_SOURCE.relative_to(D).as_posix(),
                        declaration=original.splitlines()[0],sha256=sha(original.encode('latin1')))
        if ns==cs:return dict(kind='independent_native_name')
        cparts,nparts=row['symbol'].split('.'),row['native_name'].split('.')
        if len(cparts)!=3 or len(nparts)!=3 or normalize(ns)!=cs:return None
        pair=self.type_pair(cparts[1],nparts[1],nparts[0])
        if not pair:return None
        cv,nv=pair['compiled']['vmt'],pair['native']['vmt']
        meta=pair['metadata']
        basic={k:v for k,v in pair.items() if k!='metadata'}
        c,n=self.images
        offs=[item['offset'] for item in meta['virtual_methods'] if item['address']==row['va']]
        if cparts[2].lower()=='destroy':offs.append(-4)
        for off in offs:
            if (self.relocs[0].get(cv+off)==self.relocs[1].get(nv+off)==3 and
                old.prior.ptr(c,cv+off)==at and old.prior.ptr(n,nv+off)==row['va']):
                return dict(basic,kind='paired_native_and_source_dispatch_slot',slot=off)
        props=[p for p in (meta.get('properties') or []) if any(
            (p.get(k) or {}).get('kind')=='Static' and p[k]['value']==row['va'] for k in ('get','set'))]
        if props:
            try:
                parser=load('_bulk_GLScene_published_owner',GLYPH_RTTI)
                cpp=parser.properties(c,cv)
                npp=parser.properties(n,nv)
                for prop in props:
                    name=prop['name']
                    for role,delta in (('get',4),('set',8)):
                        if prop[role]!={'kind':'Static','value':row['va']}:continue
                        if name not in cpp or name not in npp:continue
                        cp,np=cpp[name],npp[name]
                        if cp['kind']!=np['kind']:continue
                        a,b=cp['type'],np['type']
                        if a.lower()!=b.lower() and a.lower().replace('tgl','tosw',1)!=b.lower():continue
                        ca,na=cp['address']+delta,np['address']+delta
                        if (self.relocs[0].get(ca)==self.relocs[1].get(na)==3 and
                            old.prior.ptr(c,ca)==at and old.prior.ptr(n,na)==row['va']):
                            return dict(basic,kind='paired_published_property_accessor',role=role,property=name,type=[a,b])
            except (ValueError,KeyError,AssertionError):pass
        if pair['compiled']['instance_size']==meta['size']:
            return dict(basic,kind='independent_native_name_and_paired_class_extent')
        return None

    def named_alias(self,a,b):
        matches=[]
        for cs in self.by_va[a]:
            observed=[name for name in self.native_aliases.get(cs,[]) if self.native[name]=={b}]
            for ns in observed:
                row=dict(symbol=cs,native_name=ns,va=b)
                owner=self.owner_pair(row,a)
                if owner:matches.append(owner)
        return matches[0] if len(matches)==1 else None

    def dispatch_binding(self,a,b):
        c,n=self.images
        r,s=self.relocs
        for symbol in self.by_va[a]:
            bits=symbol.split('.')
            if len(bits)!=3:continue
            unit,cls,method=bits
            key=cls.lower()
            if key not in self.dispatch_classes:
                def canonical(name):
                    name=name.lower()
                    return 'tgl'+name[4:] if name.startswith('tosw') else name
                classes=[m for m in self.metadata.values() if canonical(m['name'])==key]
                by_name=old.prior.base.meta.vmts(c,cls)
                pair=None
                if len(classes)==len(by_name)==1:
                    meta,=classes
                    cv,=by_name
                    nv=meta['vmt']
                    try:
                        actual=old.scene.class_identity(n,nv)
                        compiled=old.scene.class_identity(c,cv)
                        assert actual and compiled
                        assert actual['name']==meta['name'] and compiled['name'].lower()==key
                        assert actual['instance_size']==compiled['instance_size']==meta['size']
                        assert r.get(cv-76)==s.get(nv-76)==3
                        assert old.prior.ptr(c,cv-76)==cv and old.prior.ptr(n,nv-76)==nv
                        assert parent_identity(c,cv,r)==parent_identity(n,nv,s)
                        pair=(cv,nv,meta)
                    except (ValueError,AssertionError,KeyError,TypeError):
                        pass
                self.dispatch_classes[key]=pair
            pair=self.dispatch_classes[key]
            if not pair:continue
            cv,nv,meta=pair
            slots=[x['offset'] for x in meta['virtual_methods'] if x['address']==b]
            if method.lower()=='destroy':slots.append(-4)
            for off in slots:
                if r.get(cv+off)==s.get(nv+off)==3 and old.prior.ptr(c,cv+off)==a and old.prior.ptr(n,nv+off)==b:
                    return dict(kind='paired_Delphi_virtual_call_identity',compiled_vmt=cv,native_vmt=nv,
                                class_name=meta['name'],slot=off,symbol=symbol)
        return None

    def constructor(self):
        if self.helpers is None:
            c,n=self.images
            pairs=old.ctor.runtime_pairs(self.map_text,c,n,D)
            self.helpers=tuple(zip(*(pairs['System.'+name] for name in ('@ClassCreate','@AfterConstruction'))))
            self.runtime.update(zip(*self.helpers))
        return self.helpers

    def class_pair(self,a,b):
        if self.relocs[0].get(a)!=3 or self.relocs[1].get(b)!=3:return None
        try:
            cv,nv=[old.prior.ptr(pe,at) for pe,at in zip(self.images,(a,b))]
            cc,nc=[old.scene.class_identity(pe,at) for pe,at in zip(self.images,(cv,nv))]
        except (ValueError,TypeError):return None
        if not cc or not nc or nv not in self.metadata:return None
        name=cc['name']
        expected=(name,name.replace('TGL','TOSW',1)) if name.startswith('TGL') else (name,)
        if nc['name'] not in expected or cc['instance_size']!=nc['instance_size']:return None
        if self.metadata[nv]['name']!=nc['name'] or self.metadata[nv]['size']!=nc['instance_size']:return None
        return dict(kind='relocated_typed_class_cell',compiled=cc,native=nc)

    def evidence(self, left,right,proved):
        a,b=left.target,right.target
        if proved.get(a)==b:return dict(kind='complete_proved_body')
        key=(a,b,left.kind)
        if key in self.memo:return self.memo[key]
        result=None
        if self.runtime.get(a)==b:result=dict(kind='pinned_Delphi_runtime')
        elif (a,b) in self.storage:result=self.storage[a,b]
        elif left.relative or left.kind=='image_immediate' and self.by_va[a]:
            terms=[name for name in self.by_va[a] if self.native[name]=={b}]
            if terms:result=dict(kind='unique_named_MAP_and_native_identity',symbols=terms)
            elif self.dispatch_enabled and (owner:=self.dispatch_binding(a,b)):
                result=owner
            elif self.gl_aliases and (owner:=self.named_alias(a,b)):
                result=dict(kind='paired_GLScene_alias_terminal',owner=owner)
            else:
                ca,na=[hook(at) for hook,at in zip(self.imports,(a,b))]
                if ca is not None and ca==na:
                    result=dict(kind='matched_relocated_import',name=[part.decode('ascii') for part in ca])
        elif left.kind=='image_memory' and a in self.import_cells[0] and self.import_cells[0][a]==self.import_cells[1].get(b):
            result=dict(kind='same_import_address_table_entry',identity=list(self.import_cells[0][a]))
        else:
            result=self.class_pair(a,b)
            if result is None and self.modules and left.kind=='image_memory' and left.read_width==4:
                if self.relocs[0].get(a)==3 and self.relocs[1].get(b)==3:
                    try:
                        x,y=[resource_string_identity(pe,old.prior.ptr(pe,at))
                             for pe,at in zip(self.images,(a,b))]
                    except ValueError:
                        x=y=None
                    if x and y and self.modules.get(x[0])==y[0] and x[1]==y[1]:
                        result=dict(kind='resource_cell_and_module',texts={str(k):v for k,v in x[1].items()},
                                    compiled_module=x[0],native_module=y[0])
        self.memo[key]=result
        return result


def variant(native,compiled,index,row,at,bounds,lines,boundaries,proven):
    va,size=row['va'],row['size']
    native_owner=boundaries.owner_pair(row,at)
    if not native_owner:raise LinkFailure('unconfirmed_native_alias_owner')
    profile=row.get('scoped_cleanup')
    dense=case_checker(row.get('cfg'))
    if dense:
        code,cgraph,cg,cf=dense.bounded(compiled,at,bounds[at]['upper_bound'],(boundaries.finally_at,))
        raw,ngraph,ng,nf=dense.bounded(native,va,row['native_upper'],(FINALLY,))
    elif profile:
        c_terms,n_terms=boundaries.constructor() if profile['constructor'] else ((),())
        code,cgraph=scoped_body(compiled,at,bounds[at]['upper_bound'],profile,boundaries.finally_at,c_terms)
        raw,ngraph=scoped_body(native,va,row['native_upper'],profile,FINALLY,n_terms)
    else:
        try:
            code,cgraph=old.prior.managed.bounded(compiled,at,bounds[at]['upper_bound'],boundaries.finally_at)
            raw,ngraph=old.prior.managed.bounded(native,va,va+size,FINALLY)
        except LinkFailure:
            if not row['symbol'].lower().endswith('.create'):raise
            c_terms,n_terms=boundaries.constructor()
            code,cgraph=old.ctor.constructor_body(compiled,at,bounds[at]['upper_bound'],c_terms)
            raw,ngraph=old.ctor.constructor_body(native,va,va+size,n_terms)
    if len(raw)!=size or len(code)!=size:
        raise LinkFailure('body_size_differs',f'{len(code)} vs {len(raw)} expected {size}')
    if not dense:
        cg,ng=decode(code,at),decode(raw,va)
        cf,nf=address_fields(cg,at,compiled),address_fields(ng,va,native)
    if [i.size for i in cg]!=[i.size for i in ng]:raise LinkFailure('instruction_boundaries_differ')
    if len(cf)!=len(nf):raise LinkFailure('address_operand_layout_differs')
    actual_lines=[line for pc,line in lines if at<=pc<at+len(code)]
    owner=source_ownership(row['source'],row.get('lexical_symbol',row['symbol']),actual_lines)
    bindings=dict(boundaries.modules)
    evidence={}
    for l,r in zip(cf,nf):
        if at<=l.target<at+size:continue
        witness=boundaries.evidence(l,r,proven)
        if not witness and l.relative and boundaries.nested_enabled:
            witness=boundaries.nested_terminal(row,at,l.target,r.target,index,lines,proven)
        if witness:
            assert bindings.get(l.target,r.target)==r.target
            bindings[l.target]=r.target
            evidence[l.target]=witness
    if dense:
        patches,cs,ns=dense.prove(code,at,compiled,raw,va,native,bindings,
                                          spans=boundaries.spans,finally_handlers=(FINALLY,))
        assert cs==cgraph and ns==ngraph
    else:
        patches=prove_body(code,at,compiled,raw,va,native,bindings,spans=boundaries.spans,finally_handlers=(FINALLY,))
    link=dict(schema=1,native_va=va,compiled_va=at,size=size,compiled_sha256=sha(code),native_sha256=sha(raw),
              instruction_sizes=[i.size for i in cg],patches=patches,
              compiled_finally_handlers=[boundaries.finally_at] if cgraph.get('frames') or cgraph.get('seh') else [])
    if dense:
        link.update(cfg_profile=dense.PROFILE,compiled_case_shape=cgraph,native_case_shape=ngraph)
        if dense.PROFILE!=d7_case_link.PROFILE:
            paths=(Path(dense.__file__),CASE_FINALLY.with_name('case_finally_envelope.py'))
            link['checker_sha256']={path.name:sha(path.read_bytes()) for path in paths}
        assert dense.replay(code,at,compiled,va,link)==raw
    else:
        assert replay_link(code,at,compiled,va,link)==raw
    if pool:=row.get('overload_pool'):
        for other in pool:
            if other==va:continue
            spans=index['ranges'].get(str(other),{}).get('chunks',[])
            if spans!=[dict(start=other,end=other+size)]:continue
            # A native overload with the same code and complete candidate
            # link would leave the source ABI assignment ambiguous.
            try:
                alternative,graph=old.prior.managed.bounded(native,other,other+size,FINALLY)
                if len(alternative)!=size:continue
                prove_body(code,at,compiled,alternative,other,native,bindings,
                           spans=boundaries.spans,finally_handlers=(FINALLY,))
            except (ValueError,KeyError,AssertionError):
                continue
            raise LinkFailure('ambiguous_native_overload',hex(other))
        native_owner=dict(native_owner,overload_pool=pool,signature=owner['signature'],
                          map_lines=owner['map_lines'])
    chunks=index['ranges'].get(str(va),{}).get('chunks',[])
    assert chunks or row.get('dispatch') or row.get('incoming') or row.get('multimon_callback') or row.get('mark_gutter') or row.get('synedit_command') or row.get('vector_format')
    indexed=sum(q['end']-q['start'] for q in chunks)
    assert 0<=indexed<=size
    return dict(**link,va=va,name=row['symbol'].partition('.')[2],symbol=row['symbol'],
                code=code.hex(),native=raw.hex(),graph=cgraph,native_graph=ngraph,source=owner,
                native_name=row['native_name'],native_owner=native_owner,native_chunks=chunks,indexed_bytes=indexed,
                outside_index_bytes=size-indexed,
                bindings={str(k):v for k,v in evidence.items()},status='full_pascal_exact')


def timed_receipt(path,event,**data):
    if path:
        with Path(path).open('a',encoding='utf-8') as stream:
            stream.write(json.dumps(dict(time=datetime.now().astimezone().isoformat(),event=event,**data))+'\n')


def run(module,args):
    directory=EXPERIMENTS/module
    source_plan=Path(args.plan) if args.plan else directory/'selection.json'
    spec=read(source_plan)
    native,index,manifest,pins=old.base.p.inputs()
    ledger=read(ROOT/'recovery/accepted.json')
    catalog=read(D/'reference/native_index_v2.json')['rows']
    claims=read(Path(args.claims))['claims'] if args.claims else []
    seed,=[s for s in manifest['pascal_layers'] if s.get('module')==spec['carrier']]
    if probe:=spec.get('separate_probe'):
        entry=Path(probe['path'])
        assert not entry.is_absolute() and entry.suffix.lower()=='.dpr'
        assert entry.parent.parts==(f'pascal-{module}',)
        assert sha((P/entry).read_bytes())==probe['sha256']
        sources=[r for r in seed['sources'] if not r['path'].lower().endswith('.dpr')]
        for extra in spec.get('standalone_sources',[]):
            unit=Path(extra['path'])
            assert unit.parent==entry.parent and unit.suffix.lower()=='.pas'
            assert sha((P/unit).read_bytes())==extra['sha256']
            sources.append(extra)
        search={Path(r['path']).parent.as_posix() for r in sources}
        for replacement in spec.get('variant_sources',[]):
            original=replacement['original']
            unit=Path(replacement['path'])
            assert unit.parent==entry.parent and unit.name==Path(original['path']).name
            assert original in sources
            assert sha((P/original['path']).read_bytes())==original['sha256']
            data=(P/unit).read_bytes()
            assert sha(data)==replacement['sha256']
            body=data.decode('latin1')
            directive=replacement.get('directive')
            if replacement.get('vector_format_variant'):
                assert original['path']==VECTOR_SOURCE
                original_text=(P/VECTOR_SOURCE).read_text('latin1')
                assert adapted_vector_source(original_text)==body
                reduced=original_text
            elif replacement.get('mark_gutter_view'):
                assert original==spec['mark_gutter']['source']
                original_text=(P/original['path']).read_text(encoding='latin1')
                assert adapted_gutter_read_view(original_text)==body
                reduced=original_text
            elif directive is not None:
                assert directive in ('$W+','$O-')
                pattern=r'(?im)(^implementation\b)\n'+re.escape('{'+directive+'}')
                reduced,count=re.subn(pattern,r'\1',body,count=1)
                assert count==1
            else:
                declaration='function Retain'+unit.stem+'Bodies(Index: Integer): Pointer;'
                implementation=r'\n'+re.escape(declaration)+r'\nbegin\n  case Index of\n[\s\S]+?\nend;\n\n(?=initialization)'
                reduced,count=re.subn(implementation,'',body,count=1,flags=re.I)
                assert count==1 and reduced.count(declaration)==1
                reduced=reduced.replace(declaration+'\n\n','',1)
            assert reduced==(P/original['path']).read_text(encoding='latin1')
            sources.remove(original)
            sources.append(dict(path=replacement['path'],sha256=replacement['sha256']))
            search.add(unit.parent.as_posix())
        search=sorted(search)
        seed=dict(seed,sources=sorted([*sources,probe],key=lambda r:r['path']),
                  source_directory=entry.parent.as_posix(),entry_point=entry.name,
                  output_image=entry.with_suffix('.dll').name,unit_directories=search)
    can_install=free_ranges(spec,manifest,ledger,claims,replay=not args.plan)
    identities=identity_inventory(native,catalog)
    catalog_va={row['va']:row for row in catalog}
    frozen=[(int(va),c['start'],c['end']) for va,entry in index['ranges'].items() for c in entry['chunks']]
    native_meta=None
    if any('dispatch' in r for r in spec['candidates']):
        native_meta=read(META)
        assert native_meta['input_sha256']==sha(native.__data__)
        native_reloc=relocation_types(native)
        native_entries={m['address'] for c in native_meta['classes']
                        for m in c['virtual_methods']+c['dynamic_methods']}
        native_entries.update(old.prior.ptr(native,c['vmt']-4) for c in native_meta['classes']
                              if native_reloc.get(c['vmt']-4)==3)
    command_native=command_native_owners(native,spec,ledger,catalog) if spec.get('synedit_commands') else {}
    vector_native=vector_native_owners(native,spec,catalog,identities) if spec.get('vector_formats') else None
    gutter_native={}
    if settings:=spec.get('mark_gutter'):
        details=read(META)
        assert details['input_sha256']==sha(native.__data__)
        gutter_native=gutter_mark_native_owners(native,spec['candidates'],details,settings)
    cases=[]
    lexical_owners={}
    incoming_owners={}
    for row in spec['candidates']:
        e=row['va']+row['size']
        if not can_install(row['va'],e):continue
        owner=index['ranges'].get(str(row['va']),{}).get('chunks',[])
        if row.get('vector_format'):
            assert all(row['va']<=q['start']<q['end']<=e for q in owner)
            assert not any(other!=row['va'] and row['va']<hi and lo<e for other,lo,hi in frozen)
        elif row.get('synedit_command'):
            assert row['va'] in command_native
            assert all(row['va']<=q['start']<q['end']<=e for q in owner)
            assert not any(other!=row['va'] and row['va']<hi and lo<e for other,lo,hi in frozen)
        elif row.get('mark_gutter'):
            assert row['va'] in gutter_native
            assert all(row['va']<=q['start']<q['end']<=e for q in owner)
            assert not any(other!=row['va'] and row['va']<hi and lo<e for other,lo,hi in frozen)
            assert not any(row['va']<q['va']<e and (q['names'] or q['ranges']) for q in catalog)
        elif row.get('multimon_callback'):
            init=0x439E74
            source=(P/'pascal-vcl-142/MultiMon.pas').read_text(encoding='latin1')
            assignments=re.findall(r'@(\w+)\s*:=\s*@(\w+)\s*;',source.split('procedure InitMultiMonStubs;')[1])
            eidx,=[k for k,(name,fn) in enumerate(assignments)
                   if name==row['multimon_slot'] and row['symbol']=='multimon.'+fn.lower()]
            assert len(assignments)==8
            orig=init+15+eidx*10
            assert image_bytes(native,orig,2)==bytes.fromhex('c705')
            assert relocation_types(native).get(orig+6)==3
            assert old.prior.ptr(native,orig+6)==row['va']
            assert identities[row['native_name'].lower()]=={row['va']}
            if any(q['start']<row['va'] or q['end']>e for q in owner):continue
            if any(other!=row['va'] and row['va']<hi and lo<e for other,lo,hi in frozen):continue
            if any(row['va']<q['va']<e and (q['names'] or q['ranges']) for q in catalog):continue
            assert e<=row['native_upper']
        elif row.get('incoming'):
            incoming_owners[row['va']]=admitted_incoming_owner(native,row,ledger)
            if any(q['start']<row['va'] or q['end']>e for q in owner):continue
            if any(other!=row['va'] and row['va']<hi and lo<e for other,lo,hi in frozen):continue
            if any(row['va']<q['va']<e and (q['names'] or q['ranges']) for q in catalog):continue
            assert row['va']+row['size']<=row['native_upper']
        elif row.get('nested_owner'):
            if owner!=[dict(start=row['va'],end=e)]:continue
            lexical_owners[row['va']]=accepted_lexical_owner(native,row,ledger)
        elif row.get('dispatch'):
            try:
                native_dispatch_owner(native,row,native_meta,native_reloc)
                assert not any(row['va']<x<e for x in native_entries)
                assert not any(other!=row['va'] and row['va']<hi and lo<e for other,lo,hi in frozen)
                assert not any(row['va']<q['va']<e and (q['names'] or q['ranges']) for q in catalog)
                assert all(row['va']<=q['start'] and q['end']<=e for q in owner)
            except (ValueError,AssertionError,KeyError) as error:
                if not args.plan:raise
                timed_receipt(args.events,'rejected_owner',module=module,va=row['va'],symbol=row['symbol'],error=repr(error))
                continue
        elif row.get('scoped_cleanup') or row.get('cfg') in CASE_PROFILES:
            if not owner or any(q['start']<row['va'] or q['end']>e for q in owner):continue
            if row['native_upper'] not in catalog_va or e>row['native_upper']:continue
            if any(row['va']<q['va']<e and (q['names'] or q['ranges']) for q in catalog):continue
            if any(other!=row['va'] and row['va']<hi and lo<e for other,lo,hi in frozen):continue
        elif owner!=[dict(start=row['va'],end=e)]:continue
        native_name=row['native_name'].lower()
        if not (row.get('dispatch') or row.get('nested_owner') or row.get('incoming') or row.get('mark_gutter') or row.get('synedit_command') or row.get('vector_format')):
            expected=set(row.get('overload_pool',[row['va']]))
            if row['va'] not in expected or identities[native_name]!=expected:continue
            if len(expected)>1:
                def typed_group_member(addr):
                    item=catalog_va.get(addr,{})
                    return any(name.lower()==native_name for name in item.get('names',[]))
                if not all(typed_group_member(v) for v in expected):continue
            if not row.get('reference_system_body'):
                if row['symbol'].lower()!=normalize(native_name):continue
                if row['symbol'].lower()!=native_name and len(native_name.split('.'))!=3:continue
            elif not (native_name.startswith('system.') and
                      row['symbol'].lower()=='stocksystemtext.'+native_name.split('.',1)[1]):
                continue
        if row['source'] not in {r['path'] for r in seed['sources']}:continue
        cases.append(row)
    assert cases,'No free, independently named source candidates'
    timed_receipt(args.events,'compilation_started',module=module,eligible=len(cases))
    if args.resume_archive:
        assert args.plan and not directory.exists()
        home=Path(args.resume_archive).resolve()
        assert home.parent==ROOT/'.local' and home.name.startswith('bk-')
        for source in seed['sources']:
            assert sha((home/source['path']).read_bytes())==source['sha256']
        artifacts=home/seed['source_directory']/'build'
        pe_bytes=(artifacts/seed['output_image']).read_bytes()
        map_bytes=(artifacts/Path(seed['entry_point']).with_suffix('.map')).read_bytes()
        compiled,text,seconds=load_pe(pe_bytes),map_bytes.decode('latin1'),0
        timed_receipt(args.events,'reused_fresh_archive',module=module,archive=str(home),
                      dll_sha256=sha(pe_bytes),map_sha256=sha(map_bytes))
    else:
        home=ROOT/'.local'/('bk-'+uuid4().hex[:7])
        if spec.get('font_carrier'):
            assert seed['module']=='synedit-font-and-highlighter-data-20261120'
            trusted=EXPERIMENTS/'synedit-font-and-highlighter-data-20261120'
            prior=load('_recovery_exact_historical_font_carrier',trusted/'verify.py')
            started=perf_counter()
            compiled,text=prior.carrier(home,seed,True)
            seconds=perf_counter()-started
        else:
            compiled,text,seconds=compile_sources(home,seed,manifest)
        timed_receipt(args.events,'compilation',module=module,seconds=seconds,archive=str(home))
    started=perf_counter()
    entries=map_entries(text,compiled)
    mapped=defaultdict(set)
    symbols={}
    for row in entries:
        if row['segment']==1:
            symbol=row['symbol']
            mapped[symbol.lower()].add(row['address'])
            symbols[row['address'],symbol.lower()]=symbol
    boundaries=Boundaries(compiled,native,mapped,identities,text)
    boundaries.gutter_native=gutter_native
    boundaries.lexical_owners=lexical_owners
    boundaries.incoming_owners=incoming_owners
    boundaries.gl_aliases=bool(spec.get('gl_aliases'))
    boundaries.dispatch_enabled=any(row.get('dispatch') for row in cases)
    boundaries.nested_enabled=bool(spec.get('nested_terminals'))
    boundaries.finally_at,=mapped['system.@handlefinally']
    assert boundaries.runtime.get(boundaries.finally_at,FINALLY)==FINALLY
    if vector_native:
        boundaries.vector_format_dependencies(entries,manifest,ledger,vector_native)
        if spec.get('vector_format_lookup'):
            boundaries.vector_format_lookup_bindings(entries,ledger)
    if command_native:
        boundaries.synedit_command_native=command_native
        boundaries.synedit_command_compiled_owners(cases,ledger)
        boundaries.synedit_command_literals()
    if spec.get('vcl_storage'):
        boundaries.vcl_storage(entries,index)
    if spec.get('vcl_assets'):
        boundaries.vcl_assets(entries,index,args.events,module)
    if spec.get('menu_helpers'):
        boundaries.menu_helpers(entries,index,args.events,module)
    for option,method,parameters in (
        ('typed_multimon',boundaries.typed_multimon,(entries,index)),
        ('vcl_exception',boundaries.vcl_exception,(entries,)),
        ('help_manager',boundaries.help_manager,(entries,index)),
        ('taskbar_message',boundaries.taskbar_message,(entries,)),
        ('palette16',boundaries.palette16,(entries,)),
        ('indy_exception',boundaries.indy_exception,(entries,)),
        ('combo_guid',boundaries.combo_guid,(entries,index)),
        ('focus_messages',boundaries.focus_messages,(entries,)),
        ('stock_platform',boundaries.stock_platform,(entries,index)),
        ('newstyle_controls',boundaries.newstyle_controls,(entries,)),
        ('resource_only',boundaries.resource_only,(entries,)),
        ('forms_globals',boundaries.vcl_storage,(entries,index,False)),
        ('forms_object_instance',boundaries.forms_object_instance,(entries,)),
        ('dock_flag',boundaries.dock_flag,(entries,index)),
        ('shortcut_stack',boundaries.shortcut_stack,(entries,index)),
        ('registry_create',boundaries.registry_create,(entries,)),
        ('mark_gutter',boundaries.gutter_mark_bindings,(cases,)),
        ('gutter_terminal_map',boundaries.gutter_terminal_map,(entries,manifest,ledger)),
        ('gutter_terminal_map',boundaries.gutter_color_helpers,()),
        ('dialog_tables',boundaries.dialog_tables,(entries,index)),
        ('tnt_data',boundaries.tnt_data,(entries,index)),
        ('tnt_data',boundaries.tnt_control_list,(entries,)),
        ('indy_position',boundaries.indy_position,(entries,)),
        ('menu_data',boundaries.menu_data,(entries,index)),
    ):
        if spec.get(option):
            try:
                method(*parameters)
            except (AssertionError,ValueError,KeyError,StopIteration) as error:
                timed_receipt(args.events,'binding_helper_refused',module=module,profile=option,error=repr(error))
    if spec.get('vcl_literals'):
        for helper in (boundaries.rect_contract,boundaries.keyboard_layout_literals,
                       boundaries.arrow_key_words,boundaries.drag_save_slot):
            try:
                helper()
            except (ValueError,AssertionError,KeyError,StopIteration) as error:
                timed_receipt(args.events,'binding_helper_refused',module=module,profile=helper.__name__,error=str(error))
    if spec.get('donor_files') or spec.get('leaf_donors') or spec.get('retarget_donors'):
        needed=set()
        for row in cases:
            va,size=row['va'],row['size']
            for at in mapped[row['symbol'].lower()]:
                try:
                    mode=case_checker(row.get('cfg'))
                    if mode:
                        _,_,_,left=mode.bounded(compiled,at,at+size,(boundaries.finally_at,))
                        _,_,_,right=mode.bounded(native,va,va+size,(FINALLY,))
                    else:
                        left=address_fields(decode(image_bytes(compiled,at,size),at),at,compiled)
                        right=address_fields(decode(image_bytes(native,va,size),va),va,native)
                    needed.update((x.target,y.target) for x,y in zip(left,right)
                                  if (x.offset,x.kind)==(y.offset,y.kind) and not va<=y.target<va+size)
                except ValueError:continue
        if spec.get('donor_files'):
            boundaries.frozen_donors(spec['donor_files'],needed,ledger)
        if spec.get('leaf_donors'):
            boundaries.leaf_donors(spec['leaf_donors'],needed,ledger,index)
        if spec.get('retarget_donors'):
            boundaries.retarget_donors(spec['retarget_donors'],needed,ledger)
        if command_native:
            boundaries.synedit_command_admitted(spec['retarget_donors'],needed,ledger)
            boundaries.synedit_command_retained_undo(index)
            for helper in (lambda: boundaries.synedit_command_retained_selection(ledger),
                           lambda: boundaries.synedit_command_strcat(index)):
                try:
                    helper()
                except (AssertionError,ValueError,KeyError) as error:
                    timed_receipt(args.events,'binding_helper_refused',module=module,profile='SynEdit command',error=repr(error))
    tables={}
    lines={}
    accepted=[]
    proven={}
    failed=[]
    for row in cases:
        va,size,raw_symbol=row['va'],row['size'],row['symbol'].lower()
        unit=raw_symbol.split('.',1)[0]
        tries=[]
        successes=[]
        try:
            if unit not in tables:
                tables[unit]=code_symbols(text,compiled,unit,allow_methods=True)
                lines[unit]=old.scene.line_table(text,compiled,unit)
            ats=sorted(mapped[raw_symbol])
            if not ats:raise LinkFailure('ambiguous_symbol_missing')
            if len(ats)>8:raise LinkFailure('ambiguous_symbol_count')
            for at in ats:
                if row.get('synedit_command') and at!=boundaries.synedit_command_compiled[va]['target']:continue
                if at not in tables[unit] or (row.get('ordinal') is not None and ats.index(at)!=row['ordinal']):continue
                candidate=dict(row,symbol=symbols[at,raw_symbol])
                try:
                    proof=variant(native,compiled,index,candidate,at,tables[unit],lines[unit],boundaries,proven)
                    successes.append((at,ats.index(at),proof))
                except (ValueError,KeyError,AssertionError) as error:
                    tries.append(str(error) or type(error).__name__)
            if len(successes)!=1:
                raise LinkFailure('ambiguous_symbol' if len(successes)>1 else 'no_link', ' | '.join(tries))
        except (ValueError,KeyError,AssertionError) as error:
            reason=str(error) or type(error).__name__
            failed.append(dict(va=va,size=size,symbol=raw_symbol,error=reason))
            timed_receipt(args.events,'candidate',module=module,va=va,size=size,symbol=raw_symbol,error=reason)
            continue
        at,ordinal,proof=successes[0]
        assert proven.get(at,va)==va
        proven[at]=va
        accepted.append((dict(row,ordinal=ordinal),proof))
        timed_receipt(args.events,'candidate',module=module,va=va,size=size,symbol=raw_symbol,proved=True)
        print(f'PROVED {va:08X} {size:5d} {proof["symbol"]}',flush=True)
    elapsed=perf_counter()-started
    stats=dict(module=module,eligible=len(cases),proved_bodies=len(accepted),proved_bytes=sum(r['size'] for _,r in accepted),
               compile_seconds=seconds,proof_seconds=elapsed,failures=failed)
    timed_receipt(args.events,'proofs',**stats)
    print(json.dumps(dict(stats,failures=len(failed))),flush=True)
    if not accepted:
        if not args.plan:raise ValueError('Frozen proofs no longer pass')
        return
    selection=dict(spec,candidates=[r for r,_ in accepted])
    rows=[r for _,r in accepted]
    layer=dict(seed,module=module,origin='recovered_pascal',claim='Full exact independent Delphi Pascal body proofs.',functions=[])
    for row in rows:
        va=row['va']
        link={k:row[k] for k in ('schema','native_va','compiled_va','size','compiled_sha256','native_sha256',
                                 'instruction_sizes','patches','compiled_finally_handlers')}
        if row.get('cfg_profile'):
            link.update({key:row[key] for key in ('cfg_profile','compiled_case_shape','native_case_shape')})
            if 'checker_sha256' in row:link['checker_sha256']=row['checker_sha256']
        item=dict(name=row['name'],unit=row['symbol'].split('.')[0],va=va,size=row['size'],
                  indexed_bytes=row['indexed_bytes'],file_offset=native.get_offset_from_rva(va-manifest['image_base']),
                  baseline_sha256=row['native_sha256'],instructions=len(row['instruction_sizes']),link_proof=link)
        if len(mapped[row['symbol'].lower()])==1:item['map_symbol']=row['symbol']
        layer['functions'].append(item)
    doc=dict(module=module,functions=rows,accepted_count=len(rows),full_native_bytes=stats['proved_bytes'],
             indexed_bytes=sum(r['indexed_bytes'] for r in rows),
             outside_index_bytes=sum(r['outside_index_bytes'] for r in rows),
             sources={r['path']:r['sha256'] for r in seed['sources']},
             pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
             source_edit_tested=False,runtime_tested=False)
    if args.plan and args.proof_only:
        target=Path(args.proof_only).resolve()
        assert target.parent.is_relative_to(ROOT/'.local')
        target.write_bytes(encoded(dict(selection=selection,layer=layer,proof=doc)))
        return
    if args.plan:
        assert not directory.exists()
        directory.mkdir()
        if Path(__file__).resolve().parent!=directory:
            (directory/'verify.py').write_bytes(VERIFIER)
        (directory/'selection.json').write_bytes(encoded(selection))
        installed_plan=directory/'selection.json'
        # The proof stores stable checksums of the final installed inputs.
        inventory=inputs_after_install(directory/'verify.py',installed_plan)
        (directory/'inputs-sha256.json').write_bytes(encoded(inventory))
        (directory/'proof.json').write_bytes(encoded(doc))
        (directory/'README.md').write_text(
            '# Fresh Delphi Pascal bodies\n\n'
            f'The {seed["source_directory"]} carrier proves {len(rows)} original bodies covering {stats["proved_bytes"]} unique bytes. '
            'Each proof records the exact source declaration, detailed MAP, complete CFG, relocation witnesses and native replay. '
            'Retained routines and class cells remain original dependencies.\n\n'
            'Run verify.py with the recovery interpreter. For an edit, use the source paths in proof.json, rebuild the recovered EXE, '
            'then exercise the owning unit through the application. Source-edit and runtime stages are pending.\n',encoding='utf-8',newline='\n')
        existing=[s for s in manifest['pascal_layers'] if s.get('module')==module]
        assert not existing
        manifest['pascal_layers'].append(layer)
        (P/'project.json').write_bytes(encoded(manifest))
    else:
        assert selection==spec
        assert read(directory/'inputs-sha256.json')==inputs(source_plan)
        assert encoded(doc)==(directory/'proof.json').read_bytes()
        assert [s for s in manifest['pascal_layers'] if s.get('module')==module]==[layer]


def inputs_after_install(verifier, selection):
    inventory=inputs(selection)
    if Path(__file__).resolve()!=verifier.resolve():
        inventory.pop(Path(__file__).resolve().relative_to(D).as_posix(),None)
        inventory[verifier.relative_to(D).as_posix()]=sha(verifier.read_bytes())
    return inventory


if __name__=='__main__':
    if sys.flags.optimize:raise RuntimeError('Proofs require Python assertions')
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--module',default=HERE.name)
    parser.add_argument('--plan')
    parser.add_argument('--claims')
    parser.add_argument('--events')
    parser.add_argument('--resume-archive')
    parser.add_argument('--proof-only')
    args=parser.parse_args()
    run(args.module,args)
