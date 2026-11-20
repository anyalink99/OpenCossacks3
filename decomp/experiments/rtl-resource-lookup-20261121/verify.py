"""Reproduce the SysUtils string resource lookup with the pinned Delphi 7 carrier."""

import argparse
import importlib.util
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SHARED = EXP / 'delphi-file-dialog-20261120'
BATCH = EXP / 'rtl-probe123-batch-20261120/verify.py'
NAME = 'SysUtils.FindStringResource'
CALLBACK = EXP / 'delphi-stock-rtl-resources-20261120/proof.json'
DECLARATION = 'function FindStringResource(Ident: Integer): string;'
VA = 0x40CCA4


def verify_bindings(compiled, native, mapped, idr, v, require, read):
    from address_link import address_fields, closed_cfg, relocation_types
    from runtime_slots import slot

    source = v.D / 'reference/delphi7/Source/Rtl/Sys/System.pas'
    system = source.read_text(encoding='latin1')
    prototypes = ('procedure EnumResourceModules(Func: TEnumModuleFunc; Data: Pointer);',
                  'procedure EnumResourceModules(Func: TEnumModuleFuncLW; Data: Pointer);')
    require(all(prototype in system for prototype in prototypes)
            and 'EnumResourceModules(TEnumModuleFuncLW(Func), Data);' in system
            and 'if not Func(DelayLoadResourceModule(CurModule), Data) then Exit;' in system,
            'Different EnumResourceModules overload declarations or callback ABI')

    runtime_record = EXP / 'object-graph-04/bindings.json'
    cinit, = mapped[1, 'system.@initializerecord']
    ninit = read(runtime_record)['System.@InitializeRecord']
    require(ninit == 0x406154, 'Different proved Delphi InitializeRecord ABI')
    yield cinit, ninit, dict(symbol='System.@InitializeRecord',
                            witness=runtime_record.relative_to(ROOT).as_posix())

    layouts = []
    for pe, cell in ((compiled, 0x4055CC), (native, 0x40CC48)):
        rtti = slot(pe, cell)
        data = v.image_bytes(pe, rtti, 26)
        require(data[:18] == bytes.fromhex('0e0854537472446174610800000001000000')
                and data[22:] == b'\x04\x00\x00\x00'
                and v.image_bytes(pe, slot(pe, slot(pe, rtti+18)), 8) == b'\x0a\x06String',
                'Different Delphi TStrData record or managed field')
        layouts.append(dict(rtti=rtti, width=8, ansi_string_offset=4))
    yield 0x4055CC, 0x40CC48, dict(symbol='SysUtils.TStrData', layouts=layouts)

    def function(pe, at, size):
        raw = v.image_bytes(pe, at, size)
        instructions = v.decode(raw, at)
        fields = address_fields(instructions, at, pe)
        closed_cfg(instructions, at, fields)
        return instructions, dict(size=size, sha256=v.sha(raw), fields=[vars(f) for f in fields])

    compiled_enum, compiled_long = sorted(mapped[1, 'system.enumresourcemodules'])
    native_enum, native_long = 0x407434, 0x40743C
    require(compiled_long == compiled_enum + 8, 'Different TEnumModuleFunc adapter MAP pair')
    cm, = mapped[2, 'system.libmodulelist']
    cd, = mapped[1, 'system.delayloadresourcemodule']
    nd, = idr['system.delayloadresourcemodule']
    nm = 0x8F203C
    abi_trace = (
        (compiled, compiled_long, 42, """
push ebx
push esi
push edi
mov edi, edx
mov esi, eax
mov ebx, dword ptr [{module:#x}]
test ebx, ebx
je {end:#x}
mov eax, ebx
call {delay:#x}
mov edx, edi
call esi
test al, al
je {end:#x}
mov ebx, dword ptr [ebx]
test ebx, ebx
jne {loop:#x}
pop edi
pop esi
pop ebx
ret
""", cm, cd, 38, 17),
        (native, native_long, 53, """
push ebx
push esi
push edi
push ecx
mov esi, edx
mov ebx, eax
mov edi, esp
mov eax, dword ptr [{module:#x}]
mov dword ptr [edi], eax
cmp dword ptr [edi], 0
je {end:#x}
mov eax, dword ptr [edi]
call {delay:#x}
mov edx, esi
call ebx
test al, al
je {end:#x}
mov eax, dword ptr [edi]
mov eax, dword ptr [eax]
mov dword ptr [edi], eax
cmp dword ptr [edi], 0
jne {loop:#x}
pop edx
pop edi
pop esi
pop ebx
ret
""", nm, nd, 48, 22),
    )
    enumerators = []
    for pe, at, size, expected, module, delay, end, loop in abi_trace:
        trace = expected.strip().format(module=module, delay=delay, end=at+end, loop=at+loop).splitlines()
        instructions, proof = function(pe, at, size)
        require([(i.mnemonic+' '+i.op_str).rstrip() for i in instructions] == trace
                and len(proof['fields']) == 5
                and {f['target'] for f in proof['fields']} == {module, delay, at+end, at+loop},
                'Different callback ABI, module cursor, or stop branch')
        require(any(f['target'] == module and f['read_width'] == 4
                    and relocation_types(pe).get(at+f['offset']) == 3 for f in proof['fields']),
                'Missing relocated module list load')
        enumerators.append(dict(proof, trace=trace, entry=at, module_list=module))
    left = v.image_bytes(compiled, compiled_enum, 6)
    right = v.image_bytes(native, native_enum, 6)
    patch = v.prove_body(left, compiled_enum, compiled, right, native_enum, native,
                         {compiled_long: native_long})
    yield compiled_enum, native_enum, dict(symbol=prototypes[0], adapter_patches=patch,
                                           callback_loops=enumerators)

    callback_path = EXP/'delphi-stock-rtl-resources-20261120/proof.json'
    callback, = (item for item in read(callback_path)['functions'] if item['va'] == 0x40CC68)
    require(callback['symbol'].casefold() == 'sysutils.enumstringmodules'
            and v.sha(v.image_bytes(native, callback['va'], callback['size'])) == callback['native_sha256'],
            'Different accepted EnumStringModules callback')
    ccallback, = mapped[1,'sysutils.enumstringmodules']
    require(idr['sysutils.enumstringmodules'] == {callback['va']},
            'Different native EnumStringModules entry')
    yield ccallback, callback['va'], dict(symbol=callback['symbol'],
                                        witness=callback_path.relative_to(ROOT).as_posix(),
                                        bytes=callback['size'], sha256=callback['native_sha256'])


def verify(work, install):
    spec = importlib.util.spec_from_file_location('_relative_path_shared', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_relative_path_maps')
    v, require, read = helper.v, helper.require, helper.read
    batch = v.load('_relative_path_source', BATCH)
    native, index, manifest, pins = v.s.base.p.inputs()
    layer = shared.configuration(helper, manifest, 'rtl-resource-lookup', 'RTLResourceLookupProbe.dpr')
    compiled, text = shared.compile_owned(helper, work, layer)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, address in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    key = NAME.casefold()
    ca, = mapped[1, key]
    chunk, = index['ranges'][str(VA)]['chunks']
    end = chunk['end']
    size = end - VA
    named_entries = {address for values in idr.values() for address in values}
    require(chunk['start'] == VA and not any(VA < address < end for address in named_entries),
            'Native resource lookup extent differs')
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    occupied = [(r['va'], r['va'] + r['size']) for layer_item in layers if layer_item.get('module') != HERE.name
                for r in layer_item['functions']]
    require(not any(lo < end and VA < hi for lo, hi in occupied), 'Installed body overlaps the helper')
    report_path = HERE / 'proof.json'
    pinned_path = HERE / 'inputs-sha256.json'
    relative = report_path.relative_to(ROOT).as_posix()
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if any(lo < end and VA < hi for lo, hi in row['ranges']):
            require(row['va'] == VA and row['ranges'] == [[VA, end]] and relative in row['proof_sources'],
                    'Another ledger owner overlaps the helper')

    source_file = work / helper.CARRIER / 'SysUtils.pas'
    source_lines = helper.source_check.vcl.scene.line_table(text, compiled, 'SysUtils')
    source = batch.source_owner(batch.source_index(source_file), source_lines, key, ca, size)
    require(source['declaration'] == DECLARATION and source.get('parent') is None,
            'Different compiled FindStringResource signature')
    bounds = v.code_symbols(text, compiled, 'SysUtils', allow_methods=True)
    raw = v.image_bytes(native, VA, size)
    code = v.image_bytes(compiled, ca, size)
    pairs, evidence = batch.candidate_targets(
        helper, shared, entries, mapped, idr, compiled, native, (key, ca, VA, code, raw), {})
    for left, right, detail in verify_bindings(compiled, native, mapped, idr, v, require, read):
        require(pairs.get(left, right) == right, 'Conflicting previously proved lookup binding')
        pairs[left] = right
        evidence[left] = detail
    target = dict(symbol=NAME, va=VA, size=size, native_chunks=[chunk], native_bound=end)
    row = helper.reg.prove_owner(target, compiled, native, ca, bounds, mapped, index,
                                 pairs)
    row['source'] = dict(source, path=f'{helper.CARRIER}/SysUtils.pas')
    used = {patch['compiled_target'] for patch in row['patches'] if patch['evidence'] == 'pinned_symbol_binding'}
    report = dict(module=HERE.name, functions=[row], accepted_count=1, full_native_bytes=size,
                  indexed_bytes=size, outside_index_bytes=0,
                  sources={q['path']:q['sha256'] for q in layer['sources']},
                  bindings={a:dict(evidence[a], compiled=a, native=pairs[a]) for a in sorted(used)},
                  pins={name:digest for name,digest in pins.items() if name != 'manifest_sha256'},
                  source_edit_completed=False, runtime_tested=False)
    layer.update(module=HERE.name, claim='Delphi managed string resource lookup.',
                 functions=[dict(unit='SysUtils', name=row['name'], map_symbol=NAME, va=VA,
                                 size=size, indexed_bytes=size, baseline_sha256=row['native_sha256'],
                                 link_proof=v.proof(row), instructions=len(row['instruction_sizes']),
                                 file_offset=native.get_offset_from_rva(VA - manifest['image_base']))])
    hashes = {'decomp/'+name: digest for name,digest in helper.inventory().items()}
    inputs = (Path(__file__), SHARED/'verify.py', BATCH, CALLBACK,
              EXP/'object-graph-04/bindings.json',
              v.D/'reference/delphi7/Source/Rtl/Sys/System.pas',
              *(v.D/'recovered'/item['path'] for item in layer['sources']))
    hashes.update({path.relative_to(ROOT).as_posix(): helper.digest(path) for path in inputs})
    existing = [item for item in layers if item.get('module') == HERE.name]
    if install:
        require(not existing and not report_path.exists() and not pinned_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pinned_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
        require(read(pinned_path) == hashes, 'Pinned inputs differ')
    print(f'{NAME}: {size} exact native bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path)
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7paths-') as folder:
            verify(Path(folder)/'p', args.install)


if __name__ == '__main__':
    main()
