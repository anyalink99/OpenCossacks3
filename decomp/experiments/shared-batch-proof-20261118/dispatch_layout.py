"""Inspect the ActionDispatch layout refusal and replay its frozen producer on archived DLL/MAP."""
import argparse
from datetime import datetime
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from unittest.mock import patch


HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
EXP = D/'experiments/action-dispatch-20261117'
RECORDS = D/'experiments/action-dispatch-results-20261118'
DPR = 'pascal-action-dispatch/ActionDispatch.dpr'
PAS = 'pascal-fast-classes-103/Classes.pas'
BUILD = 'pascal-action-dispatch/build/'
DLL, MAP, LOG = (BUILD + name for name in ('ActionDispatch.dll', 'ActionDispatch.map', 'compiler.log'))
# Independently derived from the expanded compiler/library settings in the journal's
# starting commit (234f3f00), with the six keys used in check_context below.
TOOLCHAIN = '346846264d01046a6a525908a27881793487ff4b8b2589cb60b4b768eb10e958'
PINS = '1161812565d9e034db38cf89c8484e560a5b1892ad179a979cc36aaa8c5c3d80'


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def checked(path, expected):
    data = path.read_bytes()
    require(sha(data) == expected, 'SHA256 mismatch: ' + str(path))
    return data


def frozen_verifier():
    pins = json.loads(checked(EXP/'validation-inputs.json', PINS))
    for path, expected in pins.items():
        checked(ROOT/path, expected)
    spec = importlib.util.spec_from_file_location('dispatch_acceptance', EXP/'validate.py')
    validator = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(validator)
    require(validator.dependencies() == pins, 'Loaded verifier closure changed')
    return validator, pins


def check_context(v, manifest, *, profile=None):
    keys = ('compiler', 'compiler_sha256', 'libraries', 'compiler_support', 'library_directory', 'unit_directories')
    recipe = {k:manifest['pascal'].get(k) for k in keys}
    require(sha(json.dumps(recipe, sort_keys=True).encode()) == TOOLCHAIN, 'Historical compiler settings differ')
    for ref in [dict(path=recipe['compiler'], sha256=recipe['compiler_sha256']),
                *recipe['libraries'], *recipe['compiler_support']]:
        checked(D/'recovered'/ref['path'], ref['sha256'])
    return v.b.base.carrier_compile.verify()['profile'] if profile is None else profile


def observations(v, carrier, native, map_text):
    """Read actual sizes and operands before running corrected fixture assertions."""
    entries = v.b.base.b.b.b.map_entries(map_text, carrier)
    bounds = v.code_symbols(map_text, carrier, 'Classes', allow_methods=True)
    cv, nv = v.b.prior.class_identity(carrier, native, 'TBasicAction')
    fixture, = v.b.base.meta.vmts(carrier, 'TActionLayout')
    action, = v.b.base.meta.vmts(native, 'TAction')
    cp, np = v.properties(carrier, fixture), v.properties(native, action)
    def unique(symbol):
        address, = {r['address'] for r in entries if r['symbol'] == symbol and r['segment'] == 1}
        return address
    methods = {}
    for va, symbol, event, _ in v.TARGETS:
        at = unique(symbol)
        code, _ = v.b.prior.managed.bounded(carrier, at, bounds[at]['upper_bound'], unique('System.@HandleFinally'))
        field = {}
        for label, table in [('dll', cp), ('native', np)]:
            prop = table[event]
            field[label] = dict(type=prop['type'], getter=hex(prop['get']),
                                offset=prop['get'] & 0xffffff if prop['get'] >> 24 == 0xff else None)
        instructions = [dict(offset=i.address-at, asm=(i.mnemonic+' '+i.op_str).strip())
                        for i in v.decode(code, at)]
        methods[symbol] = dict(event=event, fields=field, compiled_va=hex(at), native_va=hex(va),
                               sender_writes=[i for i in instructions if i['asm'].startswith('mov edx,')],
                               instructions=instructions)
    size = v.ptr(carrier, fixture-40)
    return dict(compiled_base_bytes=v.ptr(carrier, cv-40), native_base_bytes=v.ptr(native, nv-40),
                compiled_fixture_bytes=size, refused_fixture_expectation=84,
                reproduces_size_refusal=(size != 84), methods=methods)


def read_archives(root, history=True):
    spec = json.loads((HERE/'dispatch-layout-inputs.json').read_bytes())
    body = checked(RECORDS/'journal.jsonl', spec['journal_sha256'])
    journal = [json.loads(line) for line in body.splitlines()]
    summary = json.loads(checked(RECORDS/'checkpoint-summary.json', spec['summary_sha256']))
    names = {a['archive'] for a in summary['producer_archives']}
    probes = []
    for row in spec['probes']:
        if not history and row['number'] != 2:
            continue
        require(row['archive'] in names, 'Unrecorded archive name')
        data = {p:checked(root/row['archive']/p, h) for p,h in row['files'].items()}
        start, end = (next(r for r in journal if r['seq'] == seq) for seq in row['journal_seq'])
        require(start['event'] == 'run-start' and end['event'] == 'run-end'
                and start['id'] == end['id'] == row['run_id'], 'Unmatched journal run')
        log_time = datetime.fromisoformat(row['original_log_time'])
        require(datetime.fromisoformat(start['utc']) <= log_time <= datetime.fromisoformat(end['utc']),
                'Original compiler log outside recorded invocation')
        require(b'Borland Delphi Version 15.0' in data[LOG], 'Missing compiler banner')
        if DLL in data:
            require(row['archive'].encode() in data[LOG] and b'88096 bytes code' in data[LOG],
                    'Compiler log does not identify its successful carrier')
        probes.append((row, data))
    if history:
        first, second, third = (data for _, data in probes)
        require(b"File not found: 'Classes.pas'" in first[LOG] and first[DPR] != second[DPR],
                'First path failure or subsequent DPR correction missing')
        require(all(second[p] == third[p] for p in (DPR, PAS)) and all(second[p] != third[p] for p in (DLL, MAP)),
                'Expected identical Pascal inputs and separate DLL/MAP builds')
        require(third['proof.json'] == (EXP/'proof.json').read_bytes(), 'Third probe differs from frozen proof')
    return {row['number']:(row, data) for row, data in probes}


def replay(validator, pins, probes, *, inspect_only=False):
    v = validator.v
    row, archive = probes[2]
    ownership_inputs = [D/'recovered/project.json', ROOT/'recovery/accepted.json']
    ownership_pins = {p:sha(p.read_bytes()) for p in ownership_inputs}
    sources = {p:sha(archive[p]) for p in (DPR, PAS)}
    require(sources == v.source_files(), 'Saved DPR or unit differs from verifier inputs')
    carrier = v.b.base.p.load_pe(archive[DLL])
    result = dict(archive=row['archive'],
                  toolchain_sha256=TOOLCHAIN, sources=sources, dll_sha256=sha(archive[DLL]),
                  map_sha256=sha(archive[MAP]), source_credit=0)
    original_inputs = v.b.base.p.inputs
    profile = v.b.base.carrier_compile.verify()['profile']
    def inspected_inputs():
        inputs = original_inputs()
        native, _, manifest, _ = inputs
        result['profile'] = check_context(v,manifest,profile=profile)
        result['observations'] = observations(v,carrier,native,archive[MAP].decode('cp1252'))
        return inputs
    if inspect_only:
        inspected_inputs()
        return result

    uses = []
    def use_saved(out, cfg):
        require(not uses and cfg['compiler_profile'] == result['profile'] and cfg['entry_point'] == Path(DPR).name
                and cfg['source_directory'] == v.UNIT and cfg['output_image'] == Path(DLL).name,
                'Unexpected carrier request')
        for p,h in sources.items():
            checked(out/p, h)
        (out/BUILD).mkdir(exist_ok=True)
        (out/MAP).write_bytes(archive[MAP])
        uses.append(row['archive'])
        return carrier

    # Only intercept compilation and scratch output. The pinned producer and all
    # its layout, CFG, replay, source and ownership checks execute in full.
    with TemporaryDirectory(dir=ROOT/'.local') as temp:
        with (patch.object(v, 'LOCAL', Path(temp)), patch.object(v.b.base.p,'inputs',inspected_inputs),
              patch.object(v.b.base.carrier_compile, 'compile_carrier', use_saved)):
            try:
                proof, native, manifest = v.produce()
            except (AssertionError, ValueError) as exc:
                print(json.dumps(dict(stage='strict_proof', archive=row['archive'], observations=result.get('observations'))),
                      file=sys.stderr)
                raise ValueError('Frozen producer refused the saved carrier') from exc
        require(uses == [row['archive']], 'Producer did not consume exactly one saved carrier')
        require(v.b.ENC(proof) == (EXP/'proof.json').read_bytes(), 'Canonical proof differs from accepted proof')
        v.install(proof, native, manifest, False)
    require(validator.dependencies() == pins, 'Protected verifier inputs changed during replay')
    for p,h in ownership_pins.items():
        checked(p, h)
    result.update(full_proof_sha256=sha(v.b.ENC(proof)), bodies=proof['accepted_count'],
                  bytes=proof['full_native_bytes'])
    if 3 in probes:
        result['avoidable_compiler_runs'] = [probes[3][0]['run_id']]
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path, default=ROOT/'.local/action-dispatch-20261117')
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--inspect-only', action='store_true', help='Inspect the second archive alone, before strict replay')
    mode.add_argument('--replay-only', action='store_true', help='Run the full checker using only the second archive')
    args = parser.parse_args(argv)
    attempts = []
    def guard(event, _):
        if event in ('subprocess.Popen', 'os.system', 'os.spawn', 'os.posix_spawn'):
            attempts.append(event)
            raise RuntimeError('Child process forbidden during archive replay')
    sys.addaudithook(guard)
    validator, pins = frozen_verifier()
    probes = read_archives(args.archives, history=not (args.inspect_only or args.replay_only))
    result = replay(validator, pins, probes, inspect_only=args.inspect_only)
    require(not attempts, 'Child process attempted')
    result.update(compiler_launches=0, blocked_process_attempts=len(attempts))
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
