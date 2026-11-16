"""Fresh Pascal + complete CFG + strict relocation replay; never loads DLLs."""
import importlib.util
import json
import shutil
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location('_copies_base', ROOT / 'decomp/experiments/script-diagnostics-20261116/build.py')
b = importlib.util.module_from_spec(spec)
spec.loader.exec_module(b)
spec = importlib.util.spec_from_file_location('_copies_cfg', ROOT / 'decomp/experiments/save-replay-13/copy_bounds.py')
cfg_copy = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cfg_copy)


def main():
    n, index, manifest, pins = b.base.p.inputs()
    cfg = b.old.settings(manifest)
    cfg.update(source_directory='pascal', entry_point='CommandCopiesProbe.dpr', output_image='CommandCopiesProbe.dll', unit_directories=[])
    out = ROOT / '.local/diagnostics-native-copies'
    src = out / 'pascal'
    src.mkdir(parents=True, exist_ok=True)
    for name in ('CommandCopies.pas', 'CommandCopiesProbe.dpr'):
        shutil.copyfile(HERE / name, src / name)
    c = b.base.carrier_compile.compile_carrier(out, cfg)
    map_text = (src / 'build/CommandCopiesProbe.map').read_text()
    names = {q['symbol']: q['address'] for q in b.base.b.b.b.map_entries(map_text, c)}
    symbols = b.code_symbols(map_text, c, 'CommandCopies', allow_methods=True)
    api = {'CommandCopies.TCommandStreamView.SetCommand': (0x529268, 43),
           'CommandCopies.TCommandStreamView.AppendCommand': (0x529208, 93)}
    targets = {'CommandCopies.TCommandStreamView.SetCapacityNative': 0x52914c, 'System.@DynArrayHigh': 0x406b7c}
    bindings = {names[k]: v[0] for k, v in api.items()}
    bindings.update({names[k]: v for k, v in targets.items()})
    rows, deferred = [], []
    for symbol, (va, size) in api.items():
        at = names[symbol]
        code, graph = cfg_copy.bounded_body(c, at, symbols[at]['upper_bound'], profile='recovery')
        raw, native_graph = cfg_copy.bounded_body(n, va, va + size, profile='recovery')
        (out / (symbol + '.asm')).write_text('\n'.join(f'{i.address:08X} {i.mnemonic} {i.op_str}' for i in b.decode(code, at)))
        try:
            patches = b.base.p.prove_body(code, at, c, raw, va, n, bindings, spans=[], finally_handlers=(0x404d1c,))
            row = dict(symbol=symbol, va=va, compiled_va=at, size=len(raw), code=code.hex(), native=raw.hex(), graph=graph, native_graph=native_graph, patches=patches, compiled_sha256=b.sha(code), native_sha256=b.sha(raw), instruction_sizes=[i.size for i in b.decode(code, at)], compiled_finally_handlers=[])
            assert b.replay_link(code, at, c, va, b.old.proof(row)) == raw
            rows.append(row)
        except (ValueError, AssertionError) as exc:
            deferred.append(dict(symbol=symbol, reason=str(exc)))
    report = dict(functions=rows, deferred=deferred, pins=pins, source_hashes={p.name: b.sha(p.read_bytes()) for p in HERE.glob('*.pas')}, native_execution=False, installed=False)
    (out / 'proof.json').write_bytes(b.ENC(report))
    print(json.dumps(dict(matches=len(rows), deferred=deferred, native_execution=False)))


if __name__ == '__main__':
    main()
