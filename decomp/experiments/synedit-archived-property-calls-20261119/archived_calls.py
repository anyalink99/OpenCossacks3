"""Bind current compiled property calls to complete authenticated Pascal bodies."""
from pathlib import Path

from trial import read, require, v


HERE = Path(__file__).resolve().parent
OLD_SYNEDIT = HERE.parent / 'synedit-78/proof.json'
UPSTREAM_SYNEDIT = HERE.parent / 'ui-synedit-20261116c/proof.json'
EXTRA_INPUTS = Path(__file__).resolve(), OLD_SYNEDIT, UPSTREAM_SYNEDIT
TARGETS = (
    (OLD_SYNEDIT, 0x8BB6F4, 'SynEdit.TCustomSynEdit.InvalidateLine'),
    (UPSTREAM_SYNEDIT, 0x8B87A8, 'SynEdit.TCustomSynEdit.GutterChanged'),
    (OLD_SYNEDIT, 0x8ACE04, 'SynEdit.TCustomSynEdit.InvalidateSelection'),
)


def support_bindings(compiled, native, entries, map_text, mapped, idr, pairs):
    ledger = {row['va']: row for row in read(v.ROOT / 'recovery/accepted.json')['functions']}
    reports = {path: {row['va']: row for row in read(path)['functions']}
               for path in (OLD_SYNEDIT, UPSTREAM_SYNEDIT)}
    bounds = v.code_symbols(map_text, compiled, 'SynEdit', allow_methods=True)
    handler, = mapped[1, 'system.@handlefinally']
    for path, va, symbol in TARGETS:
        row = reports[path][va]
        evidence = path.relative_to(v.ROOT).as_posix()
        size = row['size']
        require(row['status'] == 'full_pascal_exact' and row['symbol'] == symbol and
                ledger[va]['ranges'] == [[va, va + size]] and evidence in ledger[va]['proof_sources'],
                'Missing accepted implementation: ' + symbol)
        ca, = mapped[1, symbol.casefold()]
        require(ca == row['compiled_va'] and not idr[symbol.casefold()] - {va},
                'Compiled map or native identity conflicts: ' + symbol)
        code, graph = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
        baseline, native_graph = v.s.managed.bounded(native, va, va + size, 0x404D1C)
        require(len(code) == len(baseline) == size and code.hex() == row['code'] and
                baseline.hex() == row['native'] and v.sha(code) == row['compiled_sha256'] and
                v.sha(baseline) == row['native_sha256'], 'Accepted body changed: ' + symbol)
        require(v.replay_link(code, ca, compiled, va, v.proof(row)) == baseline,
                'Historical link proof no longer replays: ' + symbol)
        yield ca, va, dict(kind='Accepted exact Pascal body replayed from current carrier', symbol=symbol,
            compiled=ca, native=va, size=size, archive=evidence, compiled_sha256=row['compiled_sha256'],
            native_sha256=row['native_sha256'], compiled_graph=graph, native_graph=native_graph, credit=0)
