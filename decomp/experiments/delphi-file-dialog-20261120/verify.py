"""Install and reverify stock Delphi bodies made reachable by small carriers."""
import argparse
from collections import defaultdict
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
RECOVERED = ROOT / 'decomp/recovered'
EXP = HERE.parent
RTL = EXP / 'classes-string-list-and-filer-20261120'
VCL = EXP / 'vcl-screen-metrics-lifetime-20261120'
IDR_LINE = re.compile(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', re.M)
# Symbol, native entry, optional complete end and next independent owner.
STREAMS = (
    ('Classes.TCustomMemoryStream.SaveToFile', 0x4283C4, 0, None),
    ('Classes.TMemoryStream.LoadFromFile', 0x428498, 0, None),
)
DIALOGS = (
    ('Dialogs.GetAveCharSize', 0x43FE50, 0, None),
    ('Dialogs.TMessageForm.GetFormText', 0x440254, 0x440413, 'Dialogs.CreateMessageDialog'),
    ('Dialogs.MessageDlg', 0x440A98, 0, None),
    ('Dialogs.MessageDlgPos', 0x440AB8, 0, None),
    ('Dialogs.MessageDlgPosHelp', 0x440ADC, 0x440B8D, 'Dialogs.ShowMessage'),
    ('Dialogs.ShowMessage', 0x440B90, 0, None),
    ('Dialogs.ShowMessagePos', 0x440B9C, 0, None),
    ('Dialogs.InputBox', 0x440ED0, 0, None),
)


def load(folder, name):
    spec = importlib.util.spec_from_file_location(name, folder / 'verify.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def configuration(helper, manifest, kind, entry):
    layer = deepcopy(helper.layer_seed(manifest))
    for key in ('functions', 'module', 'claim', 'skipped'):
        layer.pop(key, None)
    directory = f'pascal-{kind}-20261120'
    layer.update(source_directory=directory, entry_point=entry, output_image=Path(entry).stem + '.dll',
                 unit_directories=sorted({helper.CARRIER, *layer.get('unit_directories', [])}))
    path = f'{directory}/{entry}'
    layer['sources'].append(dict(path=path, sha256=helper.digest(RECOVERED / path)))
    return layer


def compile_owned(helper, home, layer):
    helper.require(not home.exists(), 'Fresh carrier output directory already exists')
    build = deepcopy(layer)
    for item in build['sources']:
        path = item['path']
        source = RECOVERED / path
        helper.require(helper.digest(source) == item['sha256'], 'Changed Pascal build input: ' + path)
        destination = home / path
        destination.parent.mkdir(exist_ok=True, parents=True)
        shutil.copyfile(source, destination)
    for key in ('compiler', 'library_directory'):
        build[key] = str((RECOVERED / build[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        build[key] = [dict(q, path=str((RECOVERED / q['path']).resolve())) for q in build.get(key, [])]
    compiler = helper.v.base.carrier_compile
    helper.require(build['compiler_profile'] == compiler.PROFILE, 'Unexpected Delphi profile')
    compiled = compiler.compile_pascal(home, build)
    output = home / build['source_directory'] / 'build' / Path(build['output_image']).with_suffix('.map')
    return compiled, output.read_text()


def named_calls(helper, entries, mapped, idr, compiled, native, bodies):
    names = defaultdict(set)
    for entry in entries:
        name = entry['symbol'].casefold()
        at = entry['address']
        if entry['segment'] == 1 and mapped[1, name] == {at} and len(idr[name]) == 1:
            names[at].add((name, next(iter(idr[name]))))
    imports = helper.import_thunks(compiled), helper.import_thunks(native)
    for (ca, va), consumers in sorted(helper.requests(bodies, compiled, native).items()):
        left, right = (identify(at) for identify, at in zip(imports, (ca, va)))
        if left is not None and left == right:
            basis = dict(import_library=left[0].decode('ascii'), import_entry=left[1].decode('ascii'))
        elif {at for _, at in names[ca]} == {va}:
            basis = dict(map_idr_names=sorted(name for name, _ in names[ca]))
        else:
            continue
        yield ca, va, dict(basis, callers=sorted(consumers))


def class_cell(helper, name, compiled, native):
    from runtime_slots import slot
    vmts = helper.v.s.class_identity(compiled, native, name)
    cells = tuple(at - 76 for at in vmts)
    helper.require(tuple(slot(pe, at) for pe, at in zip((compiled, native), cells)) == tuple(vmts),
                   'Wrong Delphi VMT self pointer for ' + name)
    return (*cells, dict(symbol=name + '.vmtSelfPtr', vmts=list(vmts), offset=-76))


def file_constructor(helper, source, compiled, native, map_text, mapped, idr):
    v = helper.v
    symbol = 'Classes.TFileStream.Create'
    ca, with_rights = sorted(mapped[1, symbol.casefold()])
    va, native_with_rights = sorted(idr[symbol.casefold()])
    helper.require((va, native_with_rights) == (0x42817C, 0x4281C0), 'Different native TFileStream overloads')
    lookup = helper.source_check.source_owner
    short = lookup(source, symbol, map_text, compiled, ca, 66)
    long = lookup(source, symbol, map_text, compiled, with_rights, 297)
    helper.require(short['declaration'].splitlines()[0] ==
                   'constructor TFileStream.Create(const FileName: string; Mode: Word);'
                   and 'Rights: Cardinal' in long['declaration'], 'Different TFileStream overload ABI')
    pairs = {with_rights: native_with_rights}
    for name in ('system.@classcreate', 'system.@afterconstruction'):
        left, = mapped[1, name]
        right, = idr[name]
        pairs[left] = right
    code, raw = v.image_bytes(compiled, ca, 66), v.image_bytes(native, va, 66)
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
    return ca, va, dict(symbol=symbol, source=short, native_sha256=v.sha(raw), compiled_sha256=v.sha(code),
                        code=code.hex(), native_body=raw.hex(), patches=patches, size=66)


def verify(home, kind, install):
    rtl = load(RTL, '_file_rtl_carrier')
    is_rtl = kind == 'rtl-file'
    helper = rtl if is_rtl else load(VCL, '_dialog_vcl_carrier')
    v, require, read = helper.v, helper.require, helper.read
    scope = STREAMS if is_rtl else DIALOGS
    entry = 'RTLFileProbe.dpr' if is_rtl else 'VCLDialogProbe.dpr'
    module = kind + '-20261120'
    report_file, pin_file = (HERE / (kind + suffix) for suffix in ('-proof.json', '-inputs-sha256.json'))
    report_name = report_file.relative_to(ROOT).as_posix()

    native, index, manifest, pins = v.s.base.p.inputs()
    cfg = configuration(helper, manifest, kind, entry)
    compiled, text = compile_owned(helper, home, cfg)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, address in IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    unit = 'Classes' if is_rtl else 'Dialogs'
    bounds = v.code_symbols(text, compiled, unit, allow_methods=True)
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    installed = [(row['va'], row['va'] + row['size']) for layer in layers if layer.get('module') != module
                 for row in layer['functions']]
    owned_native = {at for addresses in idr.values() for at in addresses}
    bodies = {}
    targets = {}
    for symbol, va, extended_end, successor in scope:
        require(idr[symbol.casefold()] == {va}, 'Different native owner: ' + symbol)
        ca, = mapped[1, symbol.casefold()]
        chunk, = index['ranges'][str(va)]['chunks']
        require(chunk['start'] == va, 'Native indexed entry differs')
        end = extended_end or chunk['end']
        upper = end
        if extended_end:
            upper, = idr[successor.casefold()]
            require(va < chunk['end'] < end <= upper
                    and min(at for at in owned_native if at > va) == upper, 'Native finally boundary differs')
        require(not any(va < at < end for at in owned_native), 'Native body contains another IDR entry')
        require(not any(a < end and va < b for a, b in installed), 'Overlapping installed Pascal/DCU layer')
        for row in ledger:
            if any(a < end and va < b for a, b in row['ranges']):
                require(row['va'] == va and row['ranges'] == [[va, end]] and report_name in row['proof_sources'],
                        'Overlapping accepted body')
        size = end - va
        bodies[symbol] = ca, v.image_bytes(compiled, ca, size), va, v.image_bytes(native, va, size)
        targets[symbol] = dict(symbol=symbol, va=va, size=size, native_chunks=[chunk], native_bound=upper)

    pairs = {}
    proof_bindings = {}

    def bind(ca, va, evidence):
        require(pairs.setdefault(ca, va) == va, 'Conflicting evidence for one compiled operand')
        proof_bindings[ca] = dict(evidence, compiled=ca, native=va)

    for finding in named_calls(helper, entries, mapped, idr, compiled, native, bodies):
        bind(*finding)
    source = home / helper.CARRIER
    bind(*class_cell(helper, 'TFileStream' if is_rtl else 'TButton', compiled, native))
    if is_rtl:
        bind(*file_constructor(helper, source, compiled, native, text, mapped, idr))

    proofs = []
    functions = []
    for symbol, target in targets.items():
        ca, _, va, _ = bodies[symbol]
        proof = rtl.reg.prove_owner(target, compiled, native, ca, bounds, mapped, index, pairs)
        provenance = helper.source_check.source_owner(source, symbol, text, compiled, ca, target['size'])
        proof['source'] = dict(provenance, path=f'{helper.CARRIER}/{unit}.pas')
        proofs.append(proof)
        functions.append(dict(unit=unit, name=proof['name'], map_symbol=symbol, va=va, size=proof['size'],
                              indexed_bytes=proof['indexed_bytes'], baseline_sha256=proof['native_sha256'],
                              file_offset=native.get_offset_from_rva(va - manifest['image_base']),
                              instructions=len(proof['instruction_sizes']), link_proof=v.proof(proof)))

    baseline_bytes = sum(p['size'] for p in proofs)
    indexed = sum(p['indexed_bytes'] for p in proofs)
    used = {p['compiled_target'] for row in proofs for p in row['patches'] if p['evidence'] == 'pinned_symbol_binding'}
    report = dict(module=module, functions=proofs, bindings={ca: proof_bindings[ca] for ca in sorted(used)},
                  accepted_count=len(proofs), sources={q['path']: q['sha256'] for q in cfg['sources']},
                  pins={k: digest for k, digest in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=baseline_bytes, indexed_bytes=indexed,
                  outside_index_bytes=baseline_bytes - indexed, source_edit_completed=False, runtime_tested=False)
    cfg.update(module=module, claim=('Delphi memory streams and typed TFileStream ABI.' if is_rtl else
                                    'Delphi modal dialogs and managed text/function closure.'), functions=functions)
    inputs = {f'decomp/{name}': digest for name, digest in helper.inventory().items()}
    for path in (HERE / 'verify.py', HERE / f'verify_{kind.split("-")[0]}.py', RTL / 'verify.py',
                 RTL / 'inputs-sha256.json', *(RECOVERED / q['path'] for q in cfg['sources'])):
        inputs[path.relative_to(ROOT).as_posix()] = helper.digest(path)
    previous = [layer for layer in layers if layer.get('module') == module]
    if install:
        require(not previous and not report_file.exists() and not pin_file.exists(), 'Layer already installed')
        manifest['pascal_layers'].append(cfg)
        (RECOVERED / 'project.json').write_bytes(v.ENC(manifest))
        report_file.write_bytes(v.ENC(report))
        pin_file.write_bytes(v.ENC(inputs))
    else:
        require(previous == [cfg] and report_file.read_bytes() == v.ENC(report), 'Fresh Pascal proof differs')
        require(read(pin_file) == inputs, 'Frozen carrier/checker inputs differ')
    print(f'{module}: {len(proofs)} bodies / {baseline_bytes} bytes, including {baseline_bytes - indexed} outside index')


def run(kind):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path, help='New directory for the DLL/MAP and compiler log')
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), kind, args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7x-') as temp:
            verify(Path(temp) / 'p', kind, args.install)
