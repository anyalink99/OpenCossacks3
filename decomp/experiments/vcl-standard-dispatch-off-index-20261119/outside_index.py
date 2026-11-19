"""Complete proofs for VCL methods with independent dispatch and native extent."""
from bisect import bisect_right
from collections import defaultdict

from address_link import relocation_types
from trial import read, require, v

METADATA_PATH = v.D / 'reference/delphi_metadata.json'
DMT_PATH = v.D / 'experiments/vcl-control-message-dispatch-20261118/verify.py'
layout = v.load('_off_index_dispatch_tables', DMT_PATH)
PADDING = {'', '90', '8bc0', '8d4000'}


class NativeDispatchProof:
    def __init__(self, compiled, native, index, mapped, idr):
        self.images = compiled, native
        self.relocs = tuple(relocation_types(image) for image in self.images)
        self.index = index
        self.mapped = mapped
        self.idr = idr
        classes = read(METADATA_PATH)['classes']
        self.classes = defaultdict(list)
        self.anchors = set(int(address) for address in index['ranges'])
        for addresses in idr.values():
            self.anchors.update(addresses)
        for item in classes:
            self.classes[item['name'].casefold(), (item['unit'] or '').casefold()].append(item)
            for key in ('virtual_methods', 'dynamic_methods'):
                self.anchors.update(slot['address'] for slot in item[key])
        self.ordered_anchors = sorted(self.anchors)
        self.class_tables = {}

    def tables(self, name, unit):
        key = name.casefold(), unit.casefold()
        if key not in self.class_tables:
            info, = self.classes[key]
            vmt = v.s.class_identity(*self.images, info['name'])
            require(vmt[1] == info['vmt'], 'Native class header changed')
            for image, reloc, at in zip(self.images, self.relocs, vmt):
                require(reloc.get(at - 76) == 3 and v.s.ptr(image, at - 76) == at and
                        v.s.ptr(image, at - 40) == info['size'], 'Incompatible Delphi receiver ABI')
            self.class_tables[key] = info, vmt
        return self.class_tables[key]

    def dispatch(self, row, ca):
        unit, cls, _ = row['symbol'].split('.')
        info, addresses = self.tables(cls, unit)
        expected = row['dispatch']
        va = row['va']
        result = dict(kind=expected['kind'], class_name=info['name'], width=info['size'],
                      compiled_vmt=addresses[0], native_vmt=addresses[1])
        if expected['kind'] == 'vmt':
            slot = expected['slot']
            require(any(r['offset'] == slot and r['address'] == va for r in info['virtual_methods']),
                    'Missing native virtual ownership')
            for image, reloc, at, method in zip(self.images, self.relocs, addresses, (ca, va)):
                cell = at + slot
                require(reloc.get(cell) == 3 and v.s.ptr(image, cell) == method, 'Unexpected virtual slot')
            result['slot'] = slot
        else:
            require(expected['kind'] == 'dmt', 'Unsupported dispatch table')
            selector = expected['selector']
            require(any(r['index'] == selector and r['address'] == va for r in info['dynamic_methods']),
                    'Missing native dynamic ownership')
            slots = [layout.dmt(image, at, reloc)[selector]
                     for image, at, reloc in zip(self.images, addresses, self.relocs)]
            require([entry['va'] for entry in slots] == [ca, va], 'Unexpected dynamic slot')
            result.update(selector=selector, compiled_cell=slots[0]['cell'], native_cell=slots[1]['cell'])
        require(result == expected, 'Dispatch witness changed')
        return result

    def prove(self, row, bounds, pairs):
        name, va, size = row['symbol'], row['va'], row['size']
        ca, = self.mapped[1, name.casefold()]
        require(self.idr[name.casefold()] == {va}, 'Native callable name differs')
        require(str(va) not in self.index['ranges'] and not any(
            chunk['start'] < va + size and va < chunk['end']
            for owner in self.index['ranges'].values() for chunk in owner['chunks']), 'Overlaps frozen index ownership')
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
            indexed_bytes=0, outside_index_bytes=size, native_chunks=[], native_upper=upper, native_padding=padding,
            dispatch=dispatch, source=row['source'], profile='ordinary', graph=compiled_graph, native_graph=native_graph,
            code=code.hex(), native=baseline.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(baseline),
            patches=patches, compiled_finally_handlers=[handler] if compiled_graph['frames'] else [],
            instruction_sizes=[i.size for i in v.decode(code, ca)], status='full_pascal_exact')
        require(v.replay_link(code, ca, compiled, va, v.proof(result)) == baseline, 'Outside-index replay differs')
        return result
