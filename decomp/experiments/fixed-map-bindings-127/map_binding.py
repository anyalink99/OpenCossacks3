"""Resolve a MAP code entry without folding distinct proved Pascal names."""
from collections import defaultdict, OrderedDict
from hashlib import sha256

from map_entries_indexed import map_entries
from rtl_catalog import canonical


def map_identity(raw, image):
    sections = tuple((s.Name, s.Characteristics, s.VirtualAddress) for s in image.sections)
    return sha256(raw).digest(), image.OPTIONAL_HEADER.ImageBase, sections


class MapCache:
    """Bounded to one installation. The MAP parser uses image base and PE sections."""
    def __init__(self):
        self.entries = OrderedDict()

    def load(self, path, image):
        raw = path.read_bytes()
        key = map_identity(raw, image)
        if key in self.entries:
            self.entries.move_to_end(key)
            return self.entries[key]
        result = MapBindings(raw.decode('utf-8'), image)
        self.entries[key] = result
        if len(self.entries) > 8:
            self.entries.popitem(last=False)
        return result


class MapBindings:
    def __init__(self, map_text, image):
        self.exact = defaultdict(set)
        self.normalized = defaultdict(set)
        self.normalized_code = defaultdict(set)
        for entry in map_entries(map_text, image):
            address = entry['address']
            name = entry['symbol']
            self.normalized[canonical(name)].add(address)
            if entry['segment'] == 1:
                self.exact[name.casefold()].add(address)
                self.normalized_code[canonical(name)].add(address)

    def resolve(self, row):
        name = row['map_symbol']
        normalized = self.normalized.get(canonical(name), set())
        proof = row.get('link_proof')
        if proof is None:
            # Retain the stock/reference-free row lookup and its ambiguity rule.
            candidates = normalized
            if len(candidates) == 1:
                return next(iter(candidates))
        else:
            exact = self.exact.get(name.casefold())
            if exact is not None:
                # A genuine overload has the same exact name at multiple sites.
                # The pinned VA is admissible only as a member of that MAP set.
                candidates = exact
            else:
                # Legacy aliases may normalize uniquely, but a folded collision
                # can never establish the identity of a missing exact spelling.
                candidates = normalized & self.normalized_code[canonical(name)] if len(normalized) == 1 else set()
            if proof['compiled_va'] in candidates:
                return proof['compiled_va']
        raise ValueError(f'No unique or proof-bound MAP code entry for {name}')
