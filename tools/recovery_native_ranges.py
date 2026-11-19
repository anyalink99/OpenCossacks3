"""Native owner lookups for read-only trials on a saved carrier."""
from bisect import bisect_left, bisect_right
from itertools import accumulate


class NativeInputRoot:
    """Give the private frozen reader the same bytes for JSON decoding and hashing."""

    def __init__(self, root):
        self.root = root

    def __truediv__(self, relative):
        path = self.root / relative
        if relative == 'reference/native_ranges.json':
            return _IndexFile(path)
        return path


class _IndexFile:
    def __init__(self, path):
        self.path = path
        self.raw = None

    def read_bytes(self):
        if self.raw is None:
            self.raw = self.path.read_bytes()
        return self.raw

    def read_text(self, encoding):
        return self.read_bytes().decode(encoding)


class NativeOwners:
    """Find every owner with a chunk intersecting a half-open body interval."""

    def __init__(self, index):
        self.ranges = index['ranges']
        chunks = []
        for owner, row in self.ranges.items():
            int(owner)  # The frozen checker requires numeric owner keys.
            chunks.extend((chunk['start'], chunk['end'], owner) for chunk in row['chunks'])
        chunks.sort()
        self.chunks = chunks
        self.starts = [start for start, _, _ in chunks]
        self.max_ends = list(accumulate((end for _, end, _ in chunks), max))

    def for_strict(self, start, end):
        first = bisect_right(self.max_ends, start)
        stop = bisect_left(self.starts, end)
        owners = {owner for _, hi, owner in self.chunks[first:stop] if hi > start}
        # The strict extent check needs the entire claimed row even if all its chunks moved.
        key = str(start)
        if key in self.ranges:
            owners.add(key)
        return {'ranges': {owner: self.ranges[owner] for owner in owners}}
