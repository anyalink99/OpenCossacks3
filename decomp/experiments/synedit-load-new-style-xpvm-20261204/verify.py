"""Fresh Delphi 7.1 (delphi71-xpvm) compile, source ownership, full exception CFG and exact replay of LoadNewStyle.

    python decomp/experiments/synedit-load-new-style-xpvm-20261204/verify.py [--install]

The carrier is pascal-synedit79/SynLoadNewStyleProbe.dpr compiled by the pinned delphi71-xpvm toolchain
(decomp/recovered/tools/Delphi71-xpvm, rebuilt and compared here by tools/delphi71_xpvm.py). The body proof is the
exception-frame profile d7-except-pop-leave-v1 (decomp/toolchain/c3/d7_except_pop_leave.py: the SHA-pinned
d7-except-compiler-tail-v4 walk and link with the pop form of a try leave admitted; replayed by the installer head
d7_case_record_copy_install._RULES_WAVE) with the frozen early-finally witnesses (the exception witness core plus the
@TryFinallyExit ABI); the only new evidence is the paired Pal16 colour table (pal16.py).
"""
import argparse
from bisect import bisect_right
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
PROFILE_TOOL = ROOT / 'tools/delphi71_xpvm.py'
PROFILE_MODULE = ROOT / 'tools/d7_lifter/toolchain71_xpvm.py'
XPVM = ROOT / 'decomp/recovered/tools/Delphi71-xpvm'
UNWIND_SHA256 = '4a5daf8f2c6e7aed0b5345e91749b9cb07afc5e9dc3659af406a93ab76aeb307'


def read(path):
    return json.loads(path.read_bytes())


def toolchain(require, settings):
    """The layer compiles with the rebuilt delphi71-xpvm compiler and the Delphi 7.1 libraries."""
    spec = importlib.util.spec_from_file_location('_delphi71_xpvm', PROFILE_TOOL)
    delphi71_xpvm = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(delphi71_xpvm)
    files, code, labels = delphi71_xpvm.build_tree()
    delphi71_xpvm.check(files, code, labels)
    manifest = read(XPVM / 'manifest.json')
    pins = {'tools/Delphi71-xpvm/' + row['path']: row['sha256'] for row in manifest['files']}
    for name, data in files.items():
        require(sha256((XPVM / 'bin' / name).read_bytes()).hexdigest() == sha256(data).hexdigest(),
                'Committed delphi71-xpvm file differs from its reproducible build: ' + name)
    require(settings['compiler'] == 'tools/Delphi71-xpvm/bin/DCC32.EXE'
            and settings['compiler_sha256'] == pins[settings['compiler']]
            and {q['path']: q['sha256'] for q in settings['compiler_support']} == pins
            and settings['library_directory'] == 'tools/Delphi71/lib'
            and all(q['path'].startswith('tools/Delphi71/lib/') for q in settings['libraries']),
            'Layer does not use the delphi71-xpvm profile')
    return dict(profile=manifest['profile'], compiler_sha256=settings['compiler_sha256'],
                official_dcc32_sha256=manifest['inputs']['official_dcc32']['sha256'],
                shim_code_sha256=manifest['shim']['code_sha256'])


def verify(work, install):
    spec = importlib.util.spec_from_file_location('_except_shared', EXP / 'delphi-file-dialog-20261120/verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_prove_delphi_multiframe')
    v = helper.v
    require = helper.require
    batch = v.load('_except_pascal_signatures', EXP / 'rtl-probe123-batch-20261120/verify.py')
    unwind = EXP / 'delphi-early-finally-unwind-20261121/witnesses.py'
    require(sha256(unwind.read_bytes()).hexdigest() == UNWIND_SHA256, 'Different frozen early finally witnesses')
    witnesses = v.load('_lns_scoped_addresses', unwind)
    palette = v.load('_lns_palette_type', HERE / 'pal16.py')
    import d7_except_pop_leave as frames

    native, index, manifest, pins = v.s.base.p.inputs()
    case_path = HERE / 'cases.json'
    config = read(case_path)
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    ledger_path = ROOT / 'recovery/accepted.json'
    ledger = read(ledger_path)['functions']
    proof_path = HERE / 'proof.json'
    proof_ref = proof_path.relative_to(ROOT).as_posix()
    pin_path = HERE / 'inputs-sha256.json'
    layer_names = {f"{HERE.name}-{row['serial']:02}" for row in config['carriers'].values()}
    present = [row for row in layers if row.get('module') in layer_names]
    if install:
        require(not present and not proof_path.exists() and not pin_path.exists(), 'Batch already installed')
        require(sha256(ledger_path.read_bytes()).hexdigest() == config['ledger_sha256']
                and sha256((v.D / 'recovered/project-manifest.json').read_bytes()).hexdigest() == config['manifest_sha256'],
                'Different local ownership base')
    retained = [row for row in layers if row not in present]
    installed = {r['va']: r for layer in retained for r in layer['functions']}
    accepted = {r['va']: r for r in ledger if proof_ref not in r['proof_sources']}
    owned = [(a, b) for r in accepted.values() for a, b in r['ranges']]
    owned.extend((r['va'], r['va'] + r['size']) for layer in retained for r in layer['functions'])
    indexed = [(r['start'], r['end'], int(va)) for va, p in index['ranges'].items() for r in p['chunks']]
    maps = [ROOT / p for p in config['native_maps']]
    idr = defaultdict(set)
    for path in maps:
        for symbol, va in shared.IDR_LINE.findall(path.read_text(encoding='latin1')):
            idr[symbol.casefold()].add(int(va, 16))
    starts = sorted({at for addresses in idr.values() for at in addresses} | {int(va) for va in index['ranges']})
    stock = read(v.D / 'reference/library_matches.json')
    native_runtimes = witnesses.NATIVE_RUNTIMES
    additions, rows = [], []
    runtime_evidence = {}
    inputs = {
        Path(__file__), case_path, HERE / 'pal16.py', PROFILE_TOOL, PROFILE_MODULE,
        XPVM / 'manifest.json', XPVM / 'xpvm_stub.asm', ROOT / 'tools/d7_lifter/toolchain71.py',
        v.D / 'recovered/tools/Delphi71/manifest.json',
        v.D / 'reference/delphi7/Source/Vcl/Graphics.pas', v.D / 'reference/delphi7/Source/Rtl/Sys/System.pas',
        Path(witnesses.__file__), Path(frames.__file__), v.D / 'toolchain/c3/d7_except_emitted_tails.py',
        v.D / 'toolchain/c3/d7_except_link_v4.py', v.D / 'toolchain/c3/d7_case_record_copy_install.py',
        v.D / 'toolchain/c3/address_link.py', EXP / 'delphi-exception-data-bindings-20261121/witnesses.py',
        Path(shared.__file__), Path(batch.__file__), v.D / 'reference/library_matches.json',
        v.D / 'reference/delphi_metadata.json', *maps,
        EXP / 'delphi-except-multiframe-20261121/witnesses.py', EXP / 'save-replay-01/runtime_identity.py',
        EXP / 'official-vcl-142/object_globals.py', EXP / 'delphi-editor-marks-and-socket-lists-20261121/witnesses.py',
        EXP / 'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py',
        Path(helper.source_check.vcl.scene.__file__),
    }
    for slug, selection in config['carriers'].items():
        settings = selection['settings']
        profile = toolchain(require, settings)
        directory = work / selection['folder']
        compiled, text = shared.compile_owned(helper, directory, settings)
        exported = v.s.base.b.b.b.map_entries(text, compiled)
        mapped, _ = helper.symbols(exported)
        compiled_runtimes = {role: next(iter(mapped[1, name])) for role, name in witnesses.RUNTIME_NAMES.items()
                             if len(mapped[1, name]) == 1}
        candidates = []
        for row in selection['candidates']:
            va, size, name = row['va'], row['size'], row['label']
            end = va + size
            require([va, end] in config['checked_sync_intervals'] and not any(a < end and va < b for a, b in owned)
                    and not any(a < end and va < b for a, b, key in indexed if key != va),
                    'Overlapping installed or indexed scope')
            owned.append((va, end))
            ca, = mapped[1, name]
            label, = set(r['symbol'] for r in exported
                         if r['segment'] == 1 and r['address'] == ca and r['symbol'].casefold() == name)
            unit = label.split('.')[0]
            upper = v.code_symbols(text, compiled, unit, allow_methods=True)[ca]['upper_bound']
            native_upper = starts[bisect_right(starts, va)]
            require(row['profile'] == 'frame_stack', 'Unsupported profile')
            code, cg, ins, cf = frames.bounded(compiled, ca, upper, compiled_runtimes)
            raw, ng, _, nf = frames.bounded(native, va, native_upper, native_runtimes)
            require(len(code) == len(raw) == size and len(cf) == len(nf) and cg == ng,
                    'Different complete Delphi exception graph or extent')
            require(cg['pop_leaves'] and cg['early_finally'], 'Not the pop-leave profile scope')
            p, = (Path(q['path']) for q in settings['sources'] if Path(q['path']).stem.casefold() == unit.casefold()
                  and q['path'].casefold().endswith('.pas'))
            source = batch.source_owner(batch.source_index(directory / p),
                                        helper.source_check.vcl.scene.line_table(text, compiled, unit), name, ca, size)
            candidates.append(dict(row, compiled_va=ca, compiled_fields=[vars(f) for f in cf],
                                   native_fields=[vars(f) for f in nf], label=name, symbol=label,
                                   native_fields_raw=nf, compiled_fields_raw=cf, size=size, code=code, raw=raw,
                                   graph=cg, native_graph=ng, ins=ins, source=dict(source, path=p.as_posix())))
        _, _, verified_runtimes, abi, peer, own = witnesses.recover(v, helper, compiled, native, text, index, stock, idr,
                                                                    accepted, installed, candidates,
                                                                    selection['allowed_parents'])
        require(verified_runtimes == compiled_runtimes, 'Different runtime MAP scope')
        runtime_evidence[slug] = dict(exception_runtimes=abi, toolchain=profile)
        sources = {Path(row['path']).stem.casefold(): directory / row['path'] for row in settings['sources']}
        more = palette.facts(v, require, compiled, native, mapped, candidates, sources)
        records = []
        for r in candidates:
            label = r['symbol']
            va, ca, size = r['va'], r['compiled_va'], r['size']
            owner = own(va, ca, r['label'])
            require(owner is not None, 'Unproved independent native owner ' + label)
            binds, proofs = {}, {}
            for a, b in zip(r['compiled_fields_raw'], r['native_fields_raw']):
                if va <= b.target < va + size:
                    continue
                support = more.get((a.target, b.target)) or peer(a, b)
                if support:
                    require(binds.setdefault(a.target, b.target) == b.target, 'Conflicting address identity')
                    proofs[a.target] = support
            receipt = frames.prove(r['code'], ca, compiled, r['raw'], va, native, binds,
                                   compiled_runtimes=compiled_runtimes, native_runtimes=native_runtimes)
            require(frames.replay(r['code'], ca, compiled, va, receipt) == r['raw'], 'Different entire fixed-slot replay')
            chunks = index['ranges'].get(str(va), {}).get('chunks', [])
            require(all(va <= q['start'] < q['end'] <= va + size for q in chunks), 'Incomplete historical body ownership')
            covered = sum(q['end'] - q['start'] for q in chunks)
            unit, name = label.split('.', 1)
            records.append(dict(va=va, size=size, unit=unit, name=name, map_symbol=label, indexed_bytes=covered,
                                file_offset=native.get_offset_from_rva(va - manifest['image_base']),
                                instructions=len(r['ins']), baseline_sha256=receipt['native_sha256'],
                                link_proof=receipt))
            rows.append(dict(va=va, size=size, compiled_va=ca, symbol=label, code=r['code'].hex(), native=r['raw'].hex(),
                             compiled_sha256=receipt['compiled_sha256'], native_sha256=receipt['native_sha256'],
                             source=r['source'], indexed_bytes=covered, outside_index_bytes=size - covered,
                             native_chunks=chunks, profile=frames.PROFILE, patches=receipt['patches'], graph=r['graph'],
                             native_graph=r['native_graph'], ownership=owner, bindings=proofs,
                             status='full_pascal_exact'))
        additions.append(dict(settings, module=f"{HERE.name}-{selection['serial']:02}",
                              claim='Complete Delphi 7.1 (delphi71-xpvm) exception frames (d7-except-pop-leave-v1) with '
                                    'exact fixed-slot link and replay.', functions=records))
        inputs.update(v.D / 'recovered' / r['path'] for r in settings['sources'])
    full = sum(q['size'] for q in rows)
    indexed_size = sum(q['indexed_bytes'] for q in rows)
    source_hashes = {r['path']: r['sha256'] for addition in additions for r in addition['sources']}
    report = dict(module=HERE.name, accepted_count=len(rows), functions=rows, full_native_bytes=full,
                  indexed_bytes=indexed_size, outside_index_bytes=full - indexed_size, sources=source_hashes,
                  pins={key: value for key, value in pins.items() if key != 'manifest_sha256'},
                  stock_runtime_abi=runtime_evidence, source_edit_completed=False, runtime_tested=False)
    hashes = {'decomp/' + key: value for key, value in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix(): sha256(p.read_bytes()).hexdigest() for p in inputs})
    if install:
        manifest['pascal_layers'].extend(additions)
        encoded_manifest, encoded_proof, encoded_pins = map(v.ENC, (manifest, report, hashes))
        proof_path.write_bytes(encoded_proof)
        pin_path.write_bytes(encoded_pins)
        (v.D / 'recovered/project.json').write_bytes(encoded_manifest)
    else:
        require(v.ENC(sorted(present, key=lambda q: q['module'])) == v.ENC(sorted(additions, key=lambda q: q['module'])),
                'Different frozen batch manifest')
        require(proof_path.read_bytes() == v.ENC(report), 'Different frozen exception report')
        require(read(pin_path) == hashes, 'Different frozen exception inputs')
    print(f'{len(rows)} verified Delphi bodies / {full} source bytes / {full - indexed_size} outside the fixed index')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='d7-except-') as work:
        verify(Path(work), args.install)
