"""Confirm that a named VCL target is called by authenticated accepted native code."""
from pathlib import Path

from trial import read, require, v

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = HERE.parent / 'vcl-extended-dispatch-20261119/extended_extent.py'
base = v.load('_direct_native_extent', BASE)


def caller_path(row):
    path = ROOT / row['caller']['prior_proof']
    path.resolve().relative_to((ROOT / 'decomp/experiments').resolve())
    require(path.name == 'proof.json', 'Expected an accepted proof artifact')
    return path


class DirectCallExtentProof(base.ExtendedDispatchProof):
    def __init__(self, compiled, native, index, mapped, idr):
        super().__init__(compiled, native, index, mapped, idr)
        self.ledger = {entry['va']: entry for entry in read(ROOT / 'recovery/accepted.json')['functions']}
        self.archives = {}

    def dispatch(self, row, ca):
        witness = row['caller']
        lo, hi, call_at = witness['caller'], witness['caller_end'], witness['at']
        path = caller_path(row)
        ledger = self.ledger[lo]
        require(ledger['ranges'] == [[lo, hi]] and path.relative_to(ROOT).as_posix() in ledger['proof_sources'],
                'Caller no longer belongs to its accepted source proof')
        if path not in self.archives:
            self.archives[path] = {item['va']: item for item in read(path)['functions']}
        original = self.archives[path][lo]
        native = self.images[1]
        retained = v.image_bytes(native, lo, hi - lo)
        require(original['status'] == 'full_pascal_exact' and original['size'] == hi - lo and
                original['native_sha256'] == v.sha(retained) and original['native'] == retained.hex(),
                'Accepted caller bytes differ from the native image')
        offset = call_at - lo
        require(0 <= offset and offset + 5 <= len(retained), 'Callsite lies outside its owner')
        code = retained[offset:offset + 5]
        require(code.hex() == witness['bytes'] and code[0] == 0xE8 and
                call_at + 5 + int.from_bytes(code[1:], 'little', signed=True) == row['va'],
                'Original instruction no longer calls this target')
        graph = original['native_graph']
        require([offset, 5] in graph['instructions'] and any(
            field['offset'] == offset + 1 and field['width'] == 4 and field['relative'] and
            field['kind'] == 'relative_branch' and field['target'] == row['va'] for field in graph['fields']),
            'Callsite is not an instruction in the accepted CFG')
        section = native.get_section_by_rva(row['va'] - native.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x20000000 and
                section.contains_rva(row['va'] + row['size'] - 1 - native.OPTIONAL_HEADER.ImageBase),
                'Target interval is outside executable code')
        return dict(kind='accepted native direct call', caller=lo, caller_end=hi, caller_symbol=original['symbol'],
                    instruction=call_at, code=code.hex(), caller_sha256=original['native_sha256'],
                    callable_map_address=ca, evidence=path.relative_to(ROOT).as_posix())
