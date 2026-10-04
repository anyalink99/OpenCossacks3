"""Experimental placement of grown, position-independent Pascal leaf bodies.

This is an explicit edited-image build, not a recovery/equivalence verdict.
Only the generated primitive ABI is supported. Calls, SEH, x87, image references,
new relocations, short entry slots and known interior incoming references fail.
Unknown indirect callers are not proven by this static experiment.
"""
import argparse
import json
from pathlib import Path
import struct
import subprocess

import capstone
from capstone.x86_const import X86_OP_IMM

from address_link import LinkFailure, image_bytes, load_pe, relocation_types, sha
from behavior_batch import body_from_export, primitive_safe
from fixed_image import ROOT, TARGET, compile_pascal, inside, write_json
from primitive_recovery import generate_source


def align(value, boundary):
    if boundary <= 0 or boundary & (boundary-1):
        raise ValueError('Invalid PE alignment')
    return (value+boundary-1) & -boundary


def append_code_section(data, code):
    """Append RX code without moving old sections or modifying their RVAs."""
    pe=load_pe(data)
    if pe.FILE_HEADER.Machine!=0x14c or pe.OPTIONAL_HEADER.Magic!=0x10b:
        raise ValueError('Out-of-line placement requires PE32 x86')
    if not code or len(code)>1024*1024:
        raise ValueError('Invalid added code size')
    if any(s.Name.rstrip(b'\0')==b'.c3text' for s in pe.sections):
        raise ValueError('Added section already exists')
    if pe.get_overlay_data_start_offset() is not None:
        raise ValueError('Overlay relocation is unsupported')
    if pe.OPTIONAL_HEADER.DATA_DIRECTORY[4].VirtualAddress:
        raise ValueError('Certificate table changes are unsupported')
    header=pe.sections[-1].get_file_offset()+40
    first_raw=min(s.PointerToRawData for s in pe.sections if s.SizeOfRawData)
    if header+40>min(first_raw,pe.OPTIONAL_HEADER.SizeOfHeaders) or any(data[header:header+40]):
        raise ValueError('No verified unused section-header slot')
    file_alignment=pe.OPTIONAL_HEADER.FileAlignment
    section_alignment=pe.OPTIONAL_HEADER.SectionAlignment
    rva=align(max(s.VirtualAddress+max(s.Misc_VirtualSize,s.SizeOfRawData) for s in pe.sections),section_alignment)
    raw=align(len(data),file_alignment)
    raw_size=align(len(code),file_alignment)
    size_image=align(rva+len(code),section_alignment)
    if size_image>0xffffffff or raw+raw_size>0xffffffff:
        raise ValueError('PE placement overflows 32 bits')
    result=bytearray(data)
    result.extend(bytes(raw+raw_size-len(result)))
    result[raw:raw+len(code)]=code
    struct.pack_into('<8sIIIIIIHHI',result,header,b'.c3text\0',len(code),rva,raw_size,raw,0,0,0,0,0x60000020)
    struct.pack_into('<H',result,pe.FILE_HEADER.get_field_absolute_offset('NumberOfSections'),len(pe.sections)+1)
    for name,value in (('SizeOfImage',size_image),('SizeOfCode',pe.OPTIONAL_HEADER.SizeOfCode+raw_size),('CheckSum',0)):
        struct.pack_into('<I',result,pe.OPTIONAL_HEADER.get_field_absolute_offset(name),value)
    check=load_pe(bytes(result))
    if (check.OPTIONAL_HEADER.AddressOfEntryPoint!=pe.OPTIONAL_HEADER.AddressOfEntryPoint or
        [(s.VirtualAddress,s.PointerToRawData,s.SizeOfRawData) for s in check.sections[:-1]]!=
        [(s.VirtualAddress,s.PointerToRawData,s.SizeOfRawData) for s in pe.sections]):
        raise ValueError('Old PE layout changed')
    return result,{'va':pe.OPTIONAL_HEADER.ImageBase+rva,'rva':rva,'raw_offset':raw,
                   'raw_size':raw_size,'code_size':len(code),'size_of_image':size_image}


def incoming_references(pe,index):
    """Scan indexed branches once, including references from sibling entries."""
    pointers=[]
    for at,kind in relocation_types(pe).items():
        if kind==3:
            pointers.append((int.from_bytes(image_bytes(pe,at,4),'little'),at))
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    md.detail=True
    spans={(part['start'],part['end']) for row in index['ranges'].values() for part in row['chunks']}
    branches=[]
    for lo,hi in sorted(spans):
        for ins in md.disasm(image_bytes(pe,lo,hi-lo),lo):
            if ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP):
                branches.extend((op.imm & 0xffffffff,ins.address,lo,hi)
                                for op in ins.operands if op.type==X86_OP_IMM)
    return {'pointers':pointers,'branches':branches,'span_count':len(spans)}


def check_entry(pe,index,va,size,references=None):
    if size<5:
        raise LinkFailure('entry_slot_shorter_than_rel32_jump')
    if index['ranges'].get(str(va),{}).get('chunks')!=[{'start':va,'end':va+size}]:
        raise LinkFailure('native_entry_ownership_not_complete')
    if any(va<=at<va+size for at in relocation_types(pe)):
        raise LinkFailure('entry_slot_contains_relocations')
    references=references or incoming_references(pe,index)
    # Relocated data/code pointers cover VMTs, callbacks, literal image pointers.
    for target,at in references['pointers']:
        if va<target<va+size:
            raise LinkFailure('relocated_pointer_enters_body_interior',hex(at))
    for target,at,lo,hi in references['branches']:
        if lo==va and hi==va+size:
            continue
        if va<target<va+size:
            raise LinkFailure('known_branch_enters_body_interior',hex(at))
    return {'indexed_spans_checked':references['span_count'],'relocated_pointers_checked':len(relocation_types(pe)),
            'unknown_indirect_entries_proven_absent':False}


def place_leaf(data,index,row,code,pointer_input):
    pe=load_pe(data)
    original=image_bytes(pe,row['va'],row['size'])
    if sha(original)!=row['baseline_sha256']:
        raise ValueError('Baseline entry bytes changed')
    primitive_safe(original,row['va'],pe,pointer_input)
    evidence=check_entry(pe,index,row['va'],row['size'])
    result,section=append_code_section(data,code)
    # Code must be position independent at its final game-image address too.
    primitive_safe(code,section['va'],load_pe(bytes(result)),pointer_input)
    displacement=section['va']-(row['va']+5)
    if not -(1<<31)<=displacement<(1<<31):
        raise ValueError('Entry jump is outside rel32 range')
    offset=pe.get_offset_from_rva(row['va']-pe.OPTIONAL_HEADER.ImageBase)
    if offset!=row['file_offset']:
        raise ValueError('Entry file offset changed')
    thunk=b'\xe9'+struct.pack('<i',displacement)+b'\x90'*(row['size']-5)
    result[offset:offset+row['size']]=thunk
    check=load_pe(bytes(result))
    if image_bytes(check,section['va'],len(code))!=code:
        raise ValueError('Placed body does not match compiler output')
    return bytes(result),{'entry_va':row['va'],'old_size':row['size'],'new_size':len(code),
                          'entry_thunk_hex':thunk.hex(),'section':section,'entry_checks':evidence}


def run(project,layer,name,index_path,output,allow_source_edits=False):
    manifest=json.loads((project/'project.json').read_text(encoding='utf-8'))
    settings=next((s for s in manifest.get('pascal_layers',[]) if s.get('source_directory')=='pascal-'+layer),None)
    if not settings or settings.get('origin')=='stock_dcu':
        raise ValueError('Only generated primitive source layers are supported')
    row=next((r for r in settings['functions'] if r['name']==name and r.get('origin')=='generated_pascal_template'),None)
    if row is None:
        raise ValueError('Function is not an accepted generated primitive')
    candidates=json.loads((project/('build/'+layer+'-candidates.json')).read_text(encoding='utf-8'))
    candidate=next(r for r in candidates if r['name']==name)
    baseline_sources=generate_source(candidates)
    # Baseline generator output must reproduce source pins before trusting an
    # editable interface or a candidate manifest. A changed generator cannot
    # silently reinterpret an old source contract.
    for source in settings['sources']:
        path=inside(project,source['path'])
        baseline=baseline_sources[path.name].encode('utf-8')
        if sha(baseline)!=source['sha256']:
            raise ValueError('Generated baseline source contract changed')
        actual=path.read_bytes()
        if not allow_source_edits and sha(actual)!=source['sha256']:
            raise ValueError('Source edit requires --allow-source-edits')
        if path.suffix.lower()=='.dpr' and actual!=baseline:
            raise ValueError('Primitive project/export ABI changed')
        if path.suffix.lower()=='.pas' and actual.split(b'\nimplementation\n',1)[0]!=baseline.split(b'\nimplementation\n',1)[0]:
            raise ValueError('Primitive type/interface ABI changed')
    data=(project/'build/cossacks.exe').read_bytes()
    index=json.loads(index_path.read_text(encoding='utf-8'))
    if sha(data)!=TARGET or index['snapshot']['sha256']!=TARGET or sha(index_path.read_bytes())!=manifest['index_sha256']:
        raise ValueError('Out-of-line baseline/index changed')
    compiled=compile_pascal(project,settings)
    address,code=body_from_export(compiled,name)
    pointer_input=candidate['template']['kind'] in ('field_get','field_set','field_chain','constant_field_set')
    primitive_safe(code,address,compiled,pointer_input)
    result,placement=place_leaf(data,index,row,code,pointer_input)
    protected={ROOT/'game/cossacks.exe',project/'build/cossacks.exe'}
    if output.resolve() in {p.resolve() for p in protected} or output.exists():
        raise ValueError('Output must be a new file, not a baseline overwrite')
    output.parent.mkdir(parents=True,exist_ok=True)
    output.write_bytes(result)
    report={'schema':1,'status':'experimental_edited_image_built','baseline_sha256':TARGET,
            'sha256':sha(result),'function':name,'layer':layer,'placement':placement,
            'compiled_body_sha256':sha(code),'source_sha256':{s['path']:sha(inside(project,s['path']).read_bytes()) for s in settings['sources']},
            'output':str(output),'whole_file_byte_exact':False,'runtime_tested':False,
            'equivalence_proven':False,'scope':'Generated call-free x86 primitives only; unknown indirect callers remain a risk'}
    worker=ROOT/'.local/behavior-worker/pe_leaf_worker.exe'
    if worker.exists():
        memory=primitive_safe(code,address,compiled,pointer_input)
        payload=struct.pack('<IIIIII',0xc3450001,row['va']-manifest['image_base'],len(code),memory,64,int(pointer_input))+code
        plan=output.with_suffix('.leaf.bin')
        plan.write_bytes(payload)
        executed=subprocess.run([str(worker),str(output),str(plan)],capture_output=True,text=True,timeout=15)
        if executed.returncode:
            raise RuntimeError('Placed leaf verification failed (image retained): '+executed.stdout+executed.stderr)
        report['placed_leaf_verification']={**json.loads(executed.stdout),'worker_sha256':sha(worker.read_bytes())}
    write_json(output.with_suffix('.json'),report)
    print(json.dumps(report,ensure_ascii=False,indent=2),flush=True)
    return report


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,default=ROOT/'.local/automation')
    parser.add_argument('--layer',default='primitives-fields')
    parser.add_argument('--function',required=True)
    parser.add_argument('--index',type=Path,default=ROOT/'reference/native_ranges.json')
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--allow-source-edits',action='store_true')
    opts=parser.parse_args(args)
    run(opts.project.resolve(),opts.layer,opts.function,opts.index.resolve(),opts.output.resolve(),opts.allow_source_edits)


if __name__=='__main__':
    main()
