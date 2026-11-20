"""Verify the two Delphi Exception constructors with managed string cleanup."""

import argparse
import importlib.util
from pathlib import Path
import tempfile
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SHARED = EXP/'delphi-file-dialog-20261120'
BATCH = EXP/'rtl-probe123-batch-20261120/verify.py'
NATIVE_FINALLY = 0x404D1C

# Symbol, native entry, length, declaration, managed temporaries, unlink, frame release.
SCOPE = (
    ('SysUtils.Exception.CreateFmt', 0x410E10, 128,
     'constructor Exception.CreateFmt(const Msg: string; const Args: array of const);', 1, 0x44, 0x6C),
    ('SysUtils.Exception.CreateResFmt', 0x410ECC, 147,
     'constructor Exception.CreateResFmt(ResStringRec: PResStringRec; const Args: array of const);',
     2, 0x51, 0x7E),
)


def graph(v, require, pe, at, bound, size, locals_count, unlink, release, handler, runtime):
    from address_link import address_fields, closed_cfg, relocation_types
    from capstone.x86_const import X86_OP_MEM, X86_REG_FS

    raw = v.image_bytes(pe, at, size)
    code = v.decode(raw, at)
    fields = address_fields(code, at, pe)
    offsets = {i.address-at: i for i in code}
    padding = bound-at-size
    require(padding in (0,1) and (not padding or v.image_bytes(pe, at+size, padding) == b'\x90'),
            'Independent constructor bound differs')
    guard = 6 + 2*locals_count
    allocate = guard+7
    register = allocate+11
    cleanup = unlink+13
    landing = release-18
    continuation = landing+7
    require(raw[:allocate] == bytes.fromhex('558bec') + b'\x6a\x00'*locals_count
            + bytes.fromhex('53565784d2740883c4f0')
            and offsets[allocate].mnemonic == 'call' and offsets[allocate].operands[0].imm == runtime[0]
            and raw[allocate+5:register] == bytes.fromhex('8bf18bda8bf8'),
            'Wrong allocation guard, parameter homes, or managed locals')
    ptr = lambda offset: (at+offset).to_bytes(4,'little')
    require(raw[register:register+14] == bytes.fromhex('33c05568') + ptr(landing)
            + bytes.fromhex('64ff30648920')
            and raw[unlink:cleanup] == bytes.fromhex('33c05a595964891068') + ptr(continuation),
            'Different Delphi SEH registration or normal cleanup continuation')
    require(raw[landing-1] == 0xc3 and offsets[landing].mnemonic == 'jmp'
            and offsets[landing].size == 5 and offsets[landing].operands[0].imm == handler
            and offsets[landing+5].mnemonic == 'jmp' and offsets[landing+5].size == 2
            and offsets[landing+5].operands[0].imm == at+cleanup,
            'Different managed-string handler thunk')
    require(raw[continuation:release-5] == bytes.fromhex('8bc784db740f')
            and offsets[release-5].mnemonic == 'call' and offsets[release-5].operands[0].imm == runtime[1]
            and raw[release:] == bytes.fromhex('648f050000000083c40c8bc75f5e5b')
            + b'\x59'*locals_count + bytes.fromhex('5dc20800'),
            'Wrong saved DL flag, post-construction cleanup, or RET 8 ABI')
    reloc = relocation_types(pe)
    require(reloc.get(at+register+4) == reloc.get(at+unlink+9) == 3,
            'Finally entry and normal cleanup continuation must both be HIGHLOW')
    fs_sites = {i.address-at for i in code for op in i.operands
                if op.type == X86_OP_MEM and op.mem.segment == X86_REG_FS}
    require(fs_sites == {register+8, register+11, unlink+5, release}, 'Unexpected FS access')
    closed_cfg(code, at, fields, (handler,))
    return raw, dict(entry=at, end=at+size, upper_bound=bound, registration=register, unlink=unlink,
                     cleanup=cleanup, handler=landing, continuation=continuation, fs_sites=sorted(fs_sites),
                     fields=[vars(f) for f in fields], instructions=[[i.address-at,i.size] for i in code])


def verify(work, install):
    start = perf_counter()
    spec = importlib.util.spec_from_file_location('_exception_shared', SHARED/'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_exception_maps')
    v, require, read = helper.v, helper.require, helper.read
    batch = v.load('_exception_source', BATCH)
    from error_maps import INPUTS as RESOURCE_INPUTS, load_resource_body

    native, index, manifest, pins = v.s.base.p.inputs()
    layer = helper.layer_seed(manifest)
    plans = perf_counter()
    compiled, text = shared.compile_owned(helper, work, layer)
    build = perf_counter()
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, at in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(at,16))
    native_entries = {at for addresses in idr.values() for at in addresses}
    bounds = v.code_symbols(text, compiled, 'SysUtils', allow_methods=True)
    source_path = work/helper.CARRIER/'SysUtils.pas'
    lines = helper.source_check.vcl.scene.line_table(text, compiled, 'SysUtils')
    sources = batch.source_index(source_path)
    handlers = next(iter(mapped[1,'system.@handlefinally'])), NATIVE_FINALLY
    runtime = v.ctor.runtime_pairs(text, compiled, native, v.D)
    runtimes = tuple(zip(*(runtime[name] for name in ('System.@ClassCreate','System.@AfterConstruction'))))
    resource = load_resource_body(compiled, native, mapped, idr)
    layers = manifest['pascal'], *manifest['pascal_layers']
    installed = [(r['va'], r['va']+r['size']) for item in layers if item.get('module') != HERE.name
                 for r in item['functions']]
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    report_path = HERE/'proof.json'
    pin_path = HERE/'inputs-sha256.json'
    witness = report_path.relative_to(ROOT).as_posix()

    rows, functions = [], []
    for name, va, size, signature, count, unlink, release in SCOPE:
        key, end = name.casefold(), va+size
        require(idr[key] == {va}, 'Ambiguous native constructor entry')
        ca, = mapped[1,key]
        require(index['ranges'][str(va)]['chunks'] == [dict(start=va,end=end)]
                and not any(ch['start']<end and va<ch['end'] for other,item in index['ranges'].items()
                            if int(other)!=va for ch in item['chunks']), 'Native constructor owner differs')
        require(not any(lo<end and va<hi for lo,hi in installed), 'Installed constructor interval overlaps')
        for row in ledger:
            if any(lo<end and va<hi for lo,hi in row['ranges']):
                require(row['va']==va and row['ranges']==[[va,end]] and witness in row['proof_sources'],
                        'Other ledger owner overlaps constructor')
        source = batch.source_owner(sources, lines, key, ca, size)
        require(source['declaration'] == signature and source['parent'] is None, 'Wrong Pascal overload')
        code, cg = graph(v, require, compiled, ca, bounds[ca]['upper_bound'], size, count, unlink, release,
                         handlers[0], runtimes[0])
        raw, ng = graph(v, require, native, va, min(at for at in native_entries if at>va), size,
                        count, unlink, release, handlers[1], runtimes[1])
        pairs, evidence = batch.candidate_targets(
            helper, shared, entries, mapped, idr, compiled, native, (key,ca,va,code,raw), {})
        if count == 2:
            pairs[resource[0]] = resource[1]
            evidence[resource[0]] = dict(compiled=resource[0], native=resource[1],
                                         symbol='System.LoadResString', abi='PResStringRec argument and AnsiString result')
        patches = v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=(NATIVE_FINALLY,))
        used = {patch['compiled_target'] for patch in patches if patch['evidence']=='pinned_symbol_binding'}
        row = dict(symbol=name, map_symbol=name, name=name.partition('.')[2], va=va, compiled_va=ca, size=size,
                   native_chunks=[dict(start=va,end=end)], indexed_bytes=size, outside_index_bytes=0,
                   code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
                   graph=cg, native_graph=ng, instruction_sizes=[size for _,size in cg['instructions']],
                   compiled_finally_handlers=[handlers[0]], patches=patches,
                   source=dict(source, path=f'{helper.CARRIER}/SysUtils.pas'),
                   bindings={a:evidence[a] for a in sorted(used)}, profile='ordinary', status='full_pascal_exact')
        link = v.proof(row)
        require(v.replay_link(code,ca,compiled,va,link)==raw,'Exact constructor replay differs')
        rows.append(row)
        functions.append(dict(unit='SysUtils', name=row['name'], map_symbol=name, va=va, size=size,
                              indexed_bytes=size, instructions=len(row['instruction_sizes']),
                              baseline_sha256=row['native_sha256'], link_proof=link,
                              file_offset=native.get_offset_from_rva(va-manifest['image_base'])))

    total = sum(r['size'] for r in rows)
    report = dict(module=HERE.name, functions=rows, accepted_count=len(rows), indexed_bytes=total,
                  outside_index_bytes=0, full_native_bytes=total, source_edit_completed=False, runtime_tested=False,
                  pins={key: value for key, value in pins.items() if key!='manifest_sha256'},
                  sources={r['path']:r['sha256'] for r in layer['sources']})
    layer.update(module=HERE.name, claim='Stock Delphi format and resource-format exception constructors.',
                 functions=functions)
    paths = (Path(__file__), SHARED/'verify.py', BATCH, v.D/'reference/library_matches.json', *RESOURCE_INPUTS,
             *(v.D/'recovered'/r['path'] for r in layer['sources']))
    hashes = {'decomp/'+key: value for key,value in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix():helper.digest(p) for p in paths})
    existing = [item for item in layers if item.get('module')==HERE.name]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing==[layer] and report_path.read_bytes()==v.ENC(report) and read(pin_path)==hashes,
                'Fresh proof or pinned inputs differ')
    print(f'{len(rows)} constructors, {total} exact bytes; '
          f'selection/setup {plans-start:.3f}s, compile {build-plans:.3f}s, proof {perf_counter()-build:.3f}s')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path)
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7exception-') as folder:
            verify(Path(folder)/'p', args.install)
