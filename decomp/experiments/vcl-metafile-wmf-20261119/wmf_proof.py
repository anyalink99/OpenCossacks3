"""Prove and replay the individually bounded WMF stream implementation."""
from trial import require, v
from wmf_bounds import bounded


def strict(row, images, index, bounds, mapped, idr, pairs, _ledger):
    name, va, size = row['symbol'], row['va'], row['size']
    require(idr[name.casefold()] == {va} and idr['graphics.tmetafile.loadfromclipboardformat'] == {va + size},
            'WMF native callable name or following owner differs')
    chunks = index['ranges'][str(va)]['chunks']
    require(chunks == row['native_chunks'] and all(va <= chunk['start'] < chunk['end'] <= va + size for chunk in chunks),
            'WMF indexed extent differs')
    require(not any(chunk['start'] < va + size and va < chunk['end'] for owner, entry in index['ranges'].items()
                    if int(owner) != va for chunk in entry['chunks']), 'WMF overlaps another indexed owner')
    compiled, native = images
    ca, = mapped[1, name.casefold()]
    handler, = mapped[1, 'system.@handlefinally']
    code, graph = bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
    raw, native_graph = bounded(native, va, row['native_upper'], 0x404D1C)
    require(len(code) == len(raw) == size and v.sha(raw) == row['native_sha256'], 'WMF extent or bytes differ')
    cv, nv = v.s.class_identity(compiled, native, 'TMetafile')
    identity = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(identity and identity['compiled_class']['instance_size'] == identity['native_class']['instance_size'],
            'TMetafile receiver layout differs')
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs, finally_handlers=(0x404D1C,))
    indexed = sum(chunk['end'] - chunk['start'] for chunk in chunks)
    result = dict(symbol=name, name=name.partition('.')[2], map_symbol=name, va=va, size=size, compiled_va=ca,
        indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks, native_upper=va+size,
        code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
        patches=patches, graph=graph, native_graph=native_graph, receiver=identity, profile='ordinary',
        compiled_finally_handlers=[handler], instruction_sizes=[ins.size for ins in v.decode(code, ca)],
        status='full_pascal_exact')
    require(v.replay_link(code, ca, compiled, va, v.proof(result)) == raw, 'WMF complete replay differs')
    return result
