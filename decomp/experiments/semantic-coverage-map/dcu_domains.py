"""Match bounded native instruction slices to the pinned Delphi 7 DCUs."""
from bisect import bisect_right
from collections import defaultdict

import capstone

from residual_layout import call_target


LIB = 'decomp/recovered/tools/Delphi7/lib'


def invariant_runs(image, lo, hi, instructions, start, end):
    """Exclude only linker-written operands, never opcodes or local branches."""
    changed = set()
    for ins in instructions:
        for offset in (ins.imm_offset, ins.disp_offset):
            if offset and ins.address + offset in image.relocations:
                changed.update(range(ins.address + offset, ins.address + offset + 4))
        callee = call_target(ins)
        if callee is not None and not start <= callee < end:
            changed.update(range(ins.address + ins.imm_offset, ins.address + ins.size))
        if ins.group(capstone.CS_GRP_JUMP) and ins.imm_size == 4:
            target = ins.operands[0].imm
            if not start <= target < end:
                changed.update(range(ins.address + ins.imm_offset, ins.address + ins.size))
    cursor = lo
    for at in sorted(changed):
        if cursor < at:
            yield cursor - lo, at - lo
        cursor = at + 1
    if cursor < hi:
        yield cursor - lo, hi - lo


def dcu_matches(image, lo, hi, instructions, start, end, library):
    if len(instructions) < 8 or hi - lo < 32:
        return
    runs = list(invariant_runs(image, lo, hi, instructions, start, end))
    if sum(b - a for a, b in runs) < max(28, (hi - lo) * 2 // 3):
        return
    # Start with a rare window and then compare every other invariant byte.
    a, b = max(runs, key=lambda run: run[1] - run[0])
    if b - a < 12:
        return
    raw = image.read(lo, hi - lo)
    anchor = raw[a:b]
    archive = library.archive
    at = archive.find(anchor)
    while at >= 0:
        origin = at - a
        index = library.index(origin)
        if index is not None and origin + len(raw) <= library.ends[index]:
            if all(archive[origin + x:origin + y] == raw[x:y] for x, y in runs):
                yield library.names[index], origin - library.starts[index], sum(y - x for x, y in runs)
        at = archive.find(anchor, at + 1)


class DcuLibrary:
    def __init__(self, entries):
        self.names, self.starts, self.ends = [], [], []
        chunks = []
        cursor = 0
        for path, raw in entries:
            self.names.append(path)
            self.starts.append(cursor)
            cursor += len(raw)
            self.ends.append(cursor)
            chunks.append(raw)
        self.archive = b''.join(chunks)

    def index(self, offset):
        index = bisect_right(self.starts, offset) - 1
        if index >= 0:
            return index


def bounded_dcus(image, spans, library):
    results = defaultdict(list)
    for va, ranges in spans.items():
        lo = min(a for a, _ in ranges)
        hi = max(b for _, b in ranges)
        for a, b in ranges:
            if b - a < 32:
                continue
            instructions = image.instructions(a, b)
            matches = set(dcu_matches(image, a, b, instructions, lo, hi, library))
            modules = {module for module, _, _ in matches}
            if len(modules) == 1:
                results[va].append((a, b, sorted(matches)))
    return results
