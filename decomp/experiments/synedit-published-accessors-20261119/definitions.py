"""Use both compiler and native published-property slots as owned entry evidence."""
from trial import read, require, v


EXPERIMENTS = v.D / 'experiments'
RTTI_ACCESSORS = EXPERIMENTS / 'vcl-property-and-named-methods-20261118/verify.py'
ACCESSORS = v.load('_synedit_published_property_slots', RTTI_ACCESSORS)
OUTSIDE_INDEX = EXPERIMENTS / 'vcl-standard-dispatch-off-index-20261119/outside_index.py'
BASE = v.load('_published_accessors_extent', OUTSIDE_INDEX)


class PublishedAccessors(BASE.NativeDispatchProof):
    def __init__(self, compiled, native, index, mapped, idr):
        super().__init__(compiled, native, index, mapped, idr)
        metadata = read(BASE.METADATA_PATH)
        require(metadata['input_sha256'] == v.sha(native.__data__), 'Native RTTI catalogue checksum differs')
        for cls in metadata['classes']:
            for prop in cls['properties']:
                self.anchors.update(prop[side]['value'] for side in ACCESSORS.ROLE
                                    if prop[side]['kind'] == 'Static' and prop[side]['value'] > 0x400000)
        self.ordered_anchors = sorted(self.anchors)

    def dispatch(self, row, ca):
        specification = row['dispatch']
        cls, vmts = self.tables(specification['class_name'], specification['unit'])
        role, name = specification['role'], specification['property']
        prop, = [entry for entry in cls['properties'] if entry['name'] == name]
        native_entry = row['va']
        require(prop[role] == {'kind': 'Static', 'value': native_entry} and
                prop['type'] == specification['property_type'][1] and prop['index'] == specification['index'],
                'Native property record does not own this accessor')
        query = dict(cls=cls['name'], unit=cls['unit'], property=name, accessor=role,
                     property_type=specification['property_type'])
        slots = [ACCESSORS.property_slot(image, vmt, query, relocation)
                 for image, vmt, relocation in zip(self.images, vmts, self.relocs)]
        require([method for method, _ in slots] == [ca, native_entry], 'Relocated accessor entry differs')
        cells = [cell for _, cell in slots]
        for image, cell in zip(self.images, cells):
            start = cell - ACCESSORS.ROLE[role]
            ordinal = int.from_bytes(v.image_bytes(image, start + 16, 4), 'little', signed=True)
            require(ordinal == prop['index'], 'Published property index differs')
        evidence = dict(class_name=cls['name'], unit=cls['unit'], role=role, property=name, property_type=query['property_type'],
                        index=prop['index'], width=cls['size'], compiled_vmt=vmts[0], native_vmt=vmts[1],
                        compiled_cell=cells[0], native_cell=cells[1])
        require(evidence == specification, 'Published accessor witness changed')
        return evidence

    def prove(self, row, bounds, pairs):
        symbol = row['symbol'].casefold()
        compiled, = self.mapped[1, symbol]
        self.dispatch(row, compiled)
        names = self.idr[symbol]
        require(not names or names == {row['va']}, 'Published accessor conflicts with a native name')
        if not names:
            self.idr[symbol] = {row['va']}
        return super().prove(row, bounds, pairs)
