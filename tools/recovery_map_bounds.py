"""Index one authenticated Delphi MAP for repeated method-bound queries on one carrier."""
from bisect import bisect_right
from collections import defaultdict
import re

from address_link import LinkFailure


class MapBounds:
    def __init__(self, text, image, entries):
        section = next(s for s in image.sections if s.Characteristics & 0x20)
        base = image.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
        self.contributions = defaultdict(list)
        self.methods = defaultdict(list)
        points = set()
        line_pattern = re.compile(r'\s*0001:([0-9a-fA-F]{8})\s+(.*)')
        for line in text.splitlines():
            match = line_pattern.match(line)
            if not match:
                continue
            words = match[2].split()
            address = base + int(match[1], 16)
            if len(words) == 1:
                # Anonymous/public symbols also bound the preceding method.
                points.add(address)
            elif len(words) > 1:
                owner = next((w[2:] for w in words if w.startswith('M=')), None)
                if owner is not None:
                    self.contributions[owner.lower()].append((address, address + int(words[0], 16)))
        self.points = sorted(points)
        for entry in entries:
            if entry['segment'] == 1:
                owner, sep, method = entry['symbol'].partition('.')
                if sep and method.lower() != owner.lower() and re.fullmatch(
                        r'[A-Za-z_][A-Za-z_0-9]*(?:\.[A-Za-z_][A-Za-z_0-9]*)*', method):
                    self.methods[owner.lower()].append((entry['address'], method))

    def for_unit(self, unit):
        result = {}
        owners = self.contributions[unit.lower()]
        for address, name in self.methods[unit.lower()]:
            ends = [end for start, end in owners if start <= address < end]
            if len(ends) != 1 or address in result:
                raise LinkFailure('ambiguous_compiled_body_ownership', name)
            i = bisect_right(self.points, address)
            upper = min(ends[0], self.points[i]) if i < len(self.points) else ends[0]
            result[address] = dict(name=name, va=address, upper_bound=upper)
        return result
