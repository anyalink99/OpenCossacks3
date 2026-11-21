"""Pair only unique executable thunks to the same named PE import in both images."""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from functools import cached_property

from recovery_scan_inputs import ROOT

CHECKER = ROOT/'decomp/experiments/shared-batch-proof-20261118/call_bindings.py'
_spec = spec_from_file_location('_recovery_scan_import_evidence', CHECKER)
checker = module_from_spec(_spec)
_spec.loader.exec_module(checker)


class UniqueThunks:
    def __init__(self, image):
        self.image = image

    @cached_property
    def names(self):
        identify = checker.import_thunks(self.image)
        found = {}
        for section in self.image.sections:
            if not section.Characteristics & 0x20000000:
                continue
            base = self.image.OPTIONAL_HEADER.ImageBase+section.VirtualAddress
            raw = section.get_data()[:section.Misc_VirtualSize]
            at = raw.find(b'\xff\x25')
            while at >= 0:
                symbol = identify(base+at)
                if symbol and all(symbol):
                    found[base+at] = symbol
                at = raw.find(b'\xff\x25', at+2)
        counts = Counter(found.values())
        return {address:name for address,name in found.items() if counts[name]==1}


def witness(compiled,native,ca,va,kind):
    if kind != 'relative_branch':
        return None
    name = compiled.names.get(ca)
    if not name or name!=native.names.get(va):
        return None
    return dict(kind='unique_named_import_thunk', compiled=ca, native=va,
                library=name[0].decode('ascii'), symbol=name[1].decode('ascii'))
