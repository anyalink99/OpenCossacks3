"""Camera-only edited placement: explicit native ABI, x87 scalar constants, PE fixups.

The default graph profile stays unchanged. Edited SEH, arbitrary managed data,
indirect control flow, image pointer literals and undeclared callees reject.
One source-pinned scalar PresetApply recipe reuses its proven native RTTI slot.
Only original accepted entry points are replaced; compiler placeholders never run.
"""
import json,struct,re
from decimal import Decimal
from pathlib import Path
from collections import defaultdict
import capstone
from address_link import (LinkFailure,address_fields,decode,image_bytes,load_pe,
                         prove_body,readonly_literal,relocation_types,sha)
from fixed_image import ROOT,compile_pascal,inside,pascal_sets,write_json
from graph_link import bounded_body,code_symbols
from library_batch import map_entries,unique_names
from out_of_line import append_code_section,incoming_references
from recovery_seh import runtime_bindings
from rtl_catalog import canonical

def record_layout(pe,slot):
    relocs=relocation_types(pe)
    def pointer(at):
        if relocs.get(at)!=3:raise LinkFailure('camera_rtti_pointer_not_relocated')
        return struct.unpack('<I',image_bytes(pe,at,4))[0]
    at=pointer(slot);kind,length=image_bytes(pe,at,2)
    if kind!=14 or not 0<length<128:raise LinkFailure('camera_rtti_not_record')
    cursor=at+2+length;size,count=struct.unpack('<II',image_bytes(pe,cursor,8));cursor+=8
    if not 0<size<=4096 or count>16:raise LinkFailure('camera_rtti_unbounded')
    fields=[]
    for _ in range(count):
        info=pointer(pointer(cursor));kind=image_bytes(pe,info,1)[0];offset=struct.unpack('<I',image_bytes(pe,cursor+4,4))[0]
        if kind!=10 or offset+4>size:raise LinkFailure('camera_rtti_field_changed')
        fields.append({'offset':offset,'kind':'AnsiString'});cursor+=8
    return {'size':size,'managed_fields':fields}

def check_interface(project,settings):
    directory=inside(project,settings['source_directory']);unit=settings['camera_unit']
    for source in settings['sources']:
        if source['path'].lower().endswith('.dpr')and sha(inside(project,source['path']).read_bytes())!=source['sha256']:
            raise LinkFailure('camera_exports_changed')
        # Frame compilation imports private copies of Motion/Presets for their
        # native types and call ABI. They are dependencies, not additional edit
        # entry points: changing one must not bypass its owning unit's contract.
        if source['path'].lower().endswith('.pas')and Path(source['path']).stem.lower()!=unit.lower():
            if sha(inside(project,source['path']).read_bytes())!=source['sha256']:
                raise LinkFailure('camera_dependency_source_changed',source['path'])
    source=(directory/(unit+'.pas')).read_text(encoding='utf-8')
    parts=source.split('\nimplementation\n',1)
    if len(parts)!=2 or sha(parts[0].encode('utf-8'))!=settings['camera_interface_sha256']:
        raise LinkFailure('camera_public_abi_changed')

def focal_weight_contract(project,settings,row):
    """One scalar edit in a managed wrapper; never infer lifetime from call counts.

    The complete CameraPresets unit must equal the pinned accepted source,
    except for the positive decimal multiplier on TargetFocalLength. Thus all
    record copies, string ownership, their arguments and control flow remain
    the reviewed Pascal statements. This does not authorize other managed edits.
    """
    if settings['camera_unit']!='CameraPresets' or row['name']!='PresetApply':
        raise LinkFailure('camera_managed_edit_not_supported')
    name=settings['source_directory']+'/CameraPresets.pas'
    expected=next(s['sha256']for s in settings['sources']if s['path']==name)
    canonical=inside(ROOT/'recovered',name).read_bytes()
    if sha(canonical)!=expected:raise LinkFailure('camera_managed_template_changed')
    # Match the entire unit: a comment containing a forged function declaration
    # must not make a textual function extractor approve a different real body.
    original=canonical.decode('utf-8').replace('\r\n','\n')
    current=inside(project,name).read_text(encoding='utf-8')
    assignment='A^.Camera^.TargetFocalLength:=Value^.FocalLength;'
    if original.count(assignment)!=1:raise LinkFailure('camera_managed_template_changed')
    before,after=original.split(assignment)
    pattern=(re.escape(before)+'A\\^\\.Camera\\^\\.TargetFocalLength:=Value\\^\\.FocalLength\\*\\('
             +r'([0-9]+(?:\.[0-9]+)?)'+r'\);'+re.escape(after))
    match=re.fullmatch(pattern,current)
    if not match or not Decimal('0.125')<=Decimal(match[1])<=Decimal('8'):
        raise LinkFailure('camera_managed_edit_not_supported')
    return {'kind':'preset_apply_focal_weight','weight':match[1],
            'canonical_source_sha256':expected,'managed_statements_unchanged':True,
            'whole_unit_template':True}

def edited_body(pe,va,upper,image_bindings=None):
    image_bindings=image_bindings or {}
    code,fields=bounded_body(pe,va,upper,profile='recovery')
    for ins in decode(code,va):
        # A5 has Capstone's implicit ES destination, not an FS exception frame.
        # Admit it only for the source-pinned managed recipe; explicit segment
        # prefixes, REP and other string instructions remain blocked.
        record_copy=image_bindings and bytes(ins.bytes)==b'\xa5'
        if any(op.type==3 and op.mem.segment for op in ins.operands)and not record_copy:
            raise LinkFailure('camera_edited_seh_not_supported')
        if ins.group(capstone.CS_GRP_CALL)or ins.group(capstone.CS_GRP_JUMP):
            if len(ins.operands)!=1 or ins.operands[0].type!=2:raise LinkFailure('camera_edited_indirect_control_flow')
    for field in fields:
        if not field.relative:
            if field.target in image_bindings:
                if field.kind!='image_memory' or not field.literal_read or field.read_width!=4:
                    raise LinkFailure('camera_managed_type_operand_changed')
                continue
            if field.kind!='image_memory'or not field.literal_read or field.read_width not in (2,4,8,10):
                raise LinkFailure('camera_edited_image_reference_not_scalar_read')
            if readonly_literal(pe,field.target,field.read_width)is None:raise LinkFailure('camera_edited_writable_literal')
    return code,fields

def return_abi(code,va):
    return sorted({int(i.op_str,0)if i.op_str else 0 for i in decode(code,va)if i.group(capstone.CS_GRP_RET)})

def check_camera_entry(native,index,row,references):
    va,size=row['va'],row['size']
    if size<5:raise LinkFailure('camera_entry_shorter_than_jump')
    if index['ranges'].get(str(va),{}).get('chunks')!=[{'start':va,'end':va+size}]:
        raise LinkFailure('camera_entry_owner_not_indexed_complete')
    # Retain all old bytes after the 5-byte thunk, so their loader relocations
    # remain valid. The overwritten prefix must contain none.
    if any(va<=at<va+5 for at in relocation_types(native)):raise LinkFailure('camera_entry_prefix_relocated')
    for target,at in references['pointers']:
        if va<target<va+size:raise LinkFailure('camera_interior_pointer_entry',hex(at))
    for target,at,lo,hi in references['branches']:
        if (lo,hi)!=(va,va+size)and va<target<va+size:raise LinkFailure('camera_interior_branch_entry',hex(at))
    return {'indexed_spans_checked':references['span_count'],'old_tail_retained':True,
            'unknown_indirect_entries_proven_absent':False}

def relocation_directory(native):
    directory=native.OPTIONAL_HEADER.DATA_DIRECTORY[5]
    raw=image_bytes(native,native.OPTIONAL_HEADER.ImageBase+directory.VirtualAddress,directory.Size)
    cursor=0
    while cursor<len(raw):
        if not any(raw[cursor:]):break
        if cursor+8>len(raw):raise LinkFailure('camera_old_reloc_truncated')
        page,length=struct.unpack_from('<II',raw,cursor)
        if length<8 or length%4 or cursor+length>len(raw):raise LinkFailure('camera_old_reloc_block_invalid')
        for at in range(cursor+8,cursor+length,2):
            entry=struct.unpack_from('<H',raw,at)[0]
            if entry>>12 not in (0,3):raise LinkFailure('camera_old_reloc_kind_unsupported')
        cursor+=length
    return raw[:cursor]

def make_relocations(rvas):
    pages=defaultdict(list)
    if len(rvas)!=len(set(rvas)):raise LinkFailure('camera_duplicate_relocation')
    for rva in sorted(rvas):pages[rva&~0xfff].append(0x3000|(rva&0xfff))
    out=bytearray()
    for page,entries in sorted(pages.items()):
        if len(entries)%2:entries.append(0)
        out.extend(struct.pack('<II',page,8+len(entries)*2))
        out.extend(struct.pack('<'+'H'*len(entries),*entries))
    return bytes(out)

def place(data,index,changed):
    native=load_pe(data);references=incoming_references(native,index);blob=bytearray();offsets={};literals={}
    for body in changed:
        body['entry_checks']=check_camera_entry(native,index,body['row'],references)
        blob.extend(b'\x90'*((-len(blob))%16));offsets[body['va']]=len(blob);blob.extend(body['code'])
        for field in body['fields']:
            if not field.relative:
                if field.target in body.get('image_bindings',{}):continue
                literal=readonly_literal(body['pe'],field.target,field.read_width)
                if literal is None:raise LinkFailure('camera_literal_lost_readonly_identity')
                key=(field.read_width,literal)
                if key not in literals:literals[key]=None
    for key in literals:
        blob.extend(bytes((-len(blob))%16));literals[key]=len(blob);blob.extend(key[1])
    _,section=append_code_section(data,blob);base=section['va'];new_rvas=[];placements=[]
    for body in changed:
        original=body['code'];linked=bytearray(original);placed=base+offsets[body['va']];patches=[]
        boundaries={i.address for i in decode(original,body['va'])}
        for field in body['fields']:
            if field.relative:
                if body['va']<=field.target<body['va']+len(original):
                    if field.target not in boundaries:raise LinkFailure('camera_internal_edge_not_instruction')
                    target=placed+field.target-body['va']
                else:
                    target=body['bindings'].get(field.target)
                    if target is None:raise LinkFailure('camera_undeclared_callee',hex(field.target))
                value=target-(placed+field.offset+field.width)
                if not -(1<<(field.width*8-1))<=value<(1<<(field.width*8-1)):raise LinkFailure('camera_branch_overflow')
                encoded=value.to_bytes(field.width,'little',signed=True)
            else:
                if field.width!=4:raise LinkFailure('camera_absolute_operand_width')
                if field.target in body.get('image_bindings',{}):
                    target=body['image_bindings'][field.target]
                else:
                    literal=readonly_literal(body['pe'],field.target,field.read_width)
                    target=base+literals[(field.read_width,literal)]
                encoded=struct.pack('<I',target)
                new_rvas.append(placed+field.offset-native.OPTIONAL_HEADER.ImageBase)
            linked[field.offset:field.offset+field.width]=encoded
            patches.append({'offset':field.offset,'width':field.width,'relative':field.relative,'compiled_target':field.target,'placed_target':target})
        if [i.size for i in decode(linked,placed)]!=[i.size for i in decode(original,body['va'])]:raise LinkFailure('camera_placement_instruction_layout_changed')
        offset=offsets[body['va']];blob[offset:offset+len(linked)]=linked
        placements.append({'name':body['row']['name'],'entry_va':body['row']['va'],'old_size':body['row']['size'],
          'compiled_va':body['va'],'placed_va':placed,'new_size':len(linked),'compiled_sha256':sha(original),'placed_sha256':sha(linked),
          'patches':patches,'entry_checks':body['entry_checks'],
          **({'managed_edit_contract':body['managed_edit_contract']}if body.get('managed_edit_contract')else {})})
    blob.extend(bytes((-len(blob))%4));reloc_offset=len(blob)
    reloc=relocation_directory(native)+make_relocations(new_rvas);blob.extend(reloc)
    result,section=append_code_section(data,blob)
    directory=native.OPTIONAL_HEADER.DATA_DIRECTORY[5]
    struct.pack_into('<II',result,directory.get_file_offset(),section['rva']+reloc_offset,len(reloc))
    for row in placements:
        thunk=b'\xe9'+struct.pack('<i',row['placed_va']-row['entry_va']-5)
        offset=native.get_offset_from_rva(row['entry_va']-native.OPTIONAL_HEADER.ImageBase)
        result[offset:offset+5]=thunk;row['entry_thunk_hex']=thunk.hex()
    final=load_pe(bytes(result));relocs=relocation_types(final)
    for rva in new_rvas:
        if relocs.get(final.OPTIONAL_HEADER.ImageBase+rva)!=3:raise LinkFailure('camera_missing_new_loader_fixup')
    for at,kind in relocation_types(native).items():
        if relocs.get(at)!=kind:raise LinkFailure('camera_old_loader_fixup_lost')
    if image_bytes(final,base,len(blob))!=bytes(blob):raise LinkFailure('camera_payload_changed')
    return bytes(result),{'section':section,'placements':placements,'new_highlow_relocations':new_rvas,
      'literal_pool':[{'size':k[0],'hex':k[1].hex(),'placed_va':base+offset}for k,offset in literals.items()],
      'relocation_directory':{'rva':section['rva']+reloc_offset,'size':len(reloc)}}

def apply_camera(project,manifest,rebuilt,coverage):
    native=load_pe(bytes(rebuilt));index=json.loads((Path(__file__).resolve().parents[2]/'reference/native_ranges.json').read_text(encoding='utf-8'))
    if sha((Path(__file__).resolve().parents[2]/'reference/native_ranges.json').read_bytes())!=manifest['index_sha256']:raise LinkFailure('camera_native_index_changed')
    changed=[];proofs=[];all_rows=[]
    for settings in pascal_sets(manifest):
        if settings.get('module')!='camera':continue
        check_interface(project,settings);pe=compile_pascal(project,settings);directory=inside(project,settings['source_directory'])
        maps=(directory/'build/Pilot.map').read_text(encoding='utf-8');names=unique_names(map_entries(maps,pe))
        symbols=code_symbols(maps,pe,settings['camera_unit'],allow_methods=True)
        bindings={names[canonical(r['symbol'])]:r['native_va']for r in settings['camera_bindings']if canonical(r['symbol'])in names}
        runtime=runtime_bindings(maps,pe,native);record_bindings={}
        if settings.get('camera_managed_record_proof'):
            preset=next(r for r in settings['functions']if r['name']=='PresetAdd');sym=symbols[names[canonical(preset['map_symbol'])]]
            _,fields=bounded_body(pe,sym['va'],sym['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
            slots=[f.target for f in fields if f.kind=='image_memory'];assert len(slots)==1
            old=settings['camera_managed_record_proof']
            if record_layout(pe,slots[0])!=old['layout']or record_layout(native,old['native_slot'])!=old['layout']:raise LinkFailure('camera_managed_record_layout_changed')
            bindings[slots[0]]=old['native_slot']
            record_bindings[slots[0]]=old['native_slot']
        for row in settings['functions']:
            all_rows.append(row);va=names[canonical(row['map_symbol'])];symbol=symbols[va]
            original=image_bytes(native,row['va'],row['size'])
            if sha(original)!=row['baseline_sha256']:raise LinkFailure('camera_baseline_entry_changed',row['name'])
            code,fields=bounded_body(pe,va,symbol['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
            try:
                patches=prove_body(code,va,pe,original,row['va'],native,bindings,finally_handlers=tuple(runtime.values()))
                proofs.append({'name':row['name'],'status':'unchanged_exact','patches':patches})
            except LinkFailure:
                image_bindings={};contract=None
                # Only an already-present record type operand can use the
                # narrow source contract. New metadata/literals stay rejected.
                metadata=[f for f in fields if not f.relative and f.target in record_bindings]
                if metadata:
                    contract=focal_weight_contract(project,settings,row)
                    old_fields=address_fields(decode(original,row['va']),row['va'],native)
                    old_metadata=[f for f in old_fields if not f.relative and f.target in record_bindings.values()]
                    if len(metadata)!=1 or len(old_metadata)!=1:
                        raise LinkFailure('camera_managed_type_reference_count_changed')
                    image_bindings=record_bindings
                code,fields=edited_body(pe,va,symbol['upper_bound'],image_bindings)
                if return_abi(code,va)!=return_abi(original,row['va']):raise LinkFailure('camera_return_stack_abi_changed')
                changed.append({'row':row,'va':va,'code':code,'fields':fields,'bindings':bindings,'pe':pe,
                                'image_bindings':image_bindings,'managed_edit_contract':contract})
    placement={}
    if changed:
        image,placement=place(bytes(rebuilt),index,changed);rebuilt[:]=image
    result=dict(coverage)
    for key,amount in [('pascal_recompiled_bodies',len(all_rows)),('pascal_recompiled_bytes',sum(r['size']for r in all_rows)),
                       ('nasm_reassembled_bytes',-sum(r['size']for r in all_rows)),('nasm_reassembled_instructions',-sum(r['instructions']for r in all_rows))]:
        result[key]=result.get(key,0)+amount
    # Maintain the baseline split for indexed instructions that were opaque to NASM.
    for row in all_rows:
        for chunk in manifest['chunks']:
            for fallback in chunk['fallbacks']:
                if row['va']<=fallback['va']<row['va']+row['size']:
                    result['nasm_reassembled_bytes']+=fallback['size'];result['nasm_reassembled_instructions']+=1;result['opaque_indexed_instruction_bytes']-=fallback['size']
    report={'status':'edited_camera_image_built'if changed else 'unchanged_camera_exact','changed_bodies':len(changed),
      'unchanged_bodies':len(proofs),'sha256':sha(rebuilt),'unchanged_proofs':proofs,**placement,
      'claim':'Intentional source edit, not a recovery proof. Only accepted camera entries and read-only scalar constants are placed; the source-pinned focal recipe may reuse proven native preset RTTI; native boundaries remain native.'}
    write_json(project/'build/camera-edit-report.json',report)
    return result

def verify_image(data,report,baseline):
    """Reconstruct exactly the declared camera edit and loader-fixup directory."""
    from fixed_image import TARGET
    if sha(baseline)!=TARGET or report.get('status')!='edited_camera_image_built'or sha(data)!=report.get('sha256'):
        raise LinkFailure('camera_runtime_provenance_changed')
    pe=load_pe(data);old=load_pe(baseline);section=report['section']
    payload=image_bytes(pe,section['va'],section['code_size'])
    rebuilt,actual=append_code_section(baseline,payload)
    if actual!=section:raise LinkFailure('camera_runtime_section_changed')
    directory=report['relocation_directory'];rvas=report['new_highlow_relocations']
    expected_relocs=relocation_directory(old)+make_relocations(rvas)
    if directory['size']!=len(expected_relocs)or image_bytes(pe,old.OPTIONAL_HEADER.ImageBase+directory['rva'],directory['size'])!=expected_relocs:
        raise LinkFailure('camera_runtime_loader_fixups_changed')
    struct.pack_into('<II',rebuilt,old.OPTIONAL_HEADER.DATA_DIRECTORY[5].get_file_offset(),directory['rva'],directory['size'])
    owned=[];expected_fixups=[]
    for entry in report['placements']:
        va=entry['entry_va'];placed=entry['placed_va'];size=entry['new_size']
        if entry['old_size']<5 or any(lo<va+5 and va<hi for lo,hi in owned):raise LinkFailure('camera_runtime_entry_overlap')
        owned.append((va,va+5))
        if not section['va']<=placed<placed+size<=section['va']+section['code_size']:raise LinkFailure('camera_runtime_body_outside_section')
        body=image_bytes(pe,placed,size)
        if sha(body)!=entry['placed_sha256']:raise LinkFailure('camera_runtime_body_hash_changed')
        thunk=b'\xe9'+struct.pack('<i',placed-va-5)
        if thunk.hex()!=entry['entry_thunk_hex']:raise LinkFailure('camera_runtime_thunk_changed')
        offset=old.get_offset_from_rva(va-old.OPTIONAL_HEADER.ImageBase);rebuilt[offset:offset+5]=thunk
        expected_fixups.extend(placed+p['offset']-old.OPTIONAL_HEADER.ImageBase for p in entry['patches']if not p['relative'])
    if sorted(rvas)!=sorted(expected_fixups):raise LinkFailure('camera_runtime_fixup_ownership_changed')
    if bytes(rebuilt)!=data:raise LinkFailure('camera_runtime_undeclared_image_changes')
    return {'kind':'camera_source_edit','baseline_sha256':TARGET,'placement_report':report,'original_equivalence_proven':False}
