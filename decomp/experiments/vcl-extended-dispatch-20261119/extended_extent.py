"""Verify extended native VCL method extents without modifying the frozen index."""
from bisect import bisect_right
from pathlib import Path

from trial import require, v

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'vcl-standard-dispatch-off-index-20261119/outside_index.py'
prior = v.load('_extended_dispatch_historical_contract', BASE)
PADDING = prior.PADDING


class ExtendedDispatchProof(prior.NativeDispatchProof):
    def prove(self, row, bounds, pairs):
        name, va, size = row['symbol'], row['va'], row['size']
        ca, = self.mapped[1, name.casefold()]
        require(self.idr[name.casefold()] == {va}, 'Native callable name differs')
        chunks = self.index['ranges'].get(str(va), {}).get('chunks', [])
        require(chunks == row['native_chunks'], 'Frozen chunks changed')
        if not chunks:
            return super().prove(row, bounds, pairs)
        end = va + size
        require(chunks[0]['start'] == va and all(va <= part['start'] < part['end'] <= end for part in chunks),
                'Frozen ranges are outside complete method')
        require(not any(part['start'] < end and va < part['end']
            for owner, entry in self.index['ranges'].items() if int(owner) != va for part in entry['chunks']),
            'Native span overlaps another frozen owner')
        indexed = sum(part['end'] - part['start'] for part in chunks)
        require(indexed < size, 'No separately proved extension remains')
        upper = self.ordered_anchors[bisect_right(self.ordered_anchors, va)]
        require(upper == row['native_upper'] and upper % 4 == 0 and row['native_padding'] in PADDING,
                'Native body plus named boundary alignment differs')
        compiled, native = self.images
        last = va + size
        padding = v.image_bytes(native, last, upper - last).hex() if last < upper else ''
        require(last <= upper and padding == row['native_padding'], 'Native alignment bytes changed')
        dispatch = self.dispatch(row, ca)
        handler, = self.mapped[1, 'system.@handlefinally']
        code, compiled_graph = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
        baseline, native_graph = v.s.managed.bounded(native, va, upper, 0x404D1C)
        require(len(code) == len(baseline) == size and v.sha(baseline) == row['native_sha256'],
                'Incomplete CFG or changed executable extent')
        patches = v.prove_body(code, ca, compiled, baseline, va, native, pairs, finally_handlers=(0x404D1C,))
        result = dict(symbol=name, map_symbol=name, name=name.partition('.')[2], va=va, size=size, compiled_va=ca,
            indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks, native_upper=upper, native_padding=padding,
            dispatch=dispatch, source=row['source'], profile='ordinary', graph=compiled_graph, native_graph=native_graph,
            code=code.hex(), native=baseline.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(baseline),
            patches=patches, compiled_finally_handlers=[handler] if compiled_graph['frames'] else [],
            instruction_sizes=[i.size for i in v.decode(code, ca)], status='full_pascal_exact')
        require(v.replay_link(code, ca, compiled, va, v.proof(result)) == baseline, 'Complete extended-extent replay differs')
        return result
