"""Constants and strings beside game functions, taken from the compiled Act 1 units instead of from cossacks.exe.

The first recovery proves function bodies; the constants that the compiler puts beside them (floating-point numbers, set
masks, string literals) stayed opaque data there. The same compilation that gives the body also gives them:

  operand   a relocated field of the rebuilt body names the constant; the same field of the compiled body names the
            compiled constant
  position  the compiled bytes at the same distance behind the compiled body

A row is used only when the compiled DLL holds the body of its proof (compiled_sha256 at compiled_va). Bytes between the
named place and the wanted one must agree with bytes that are already known from sources. The game image is not an input:
wanted bytes are inverted in the source image, and a wrong answer shows as a mismatch of the finished file.
"""
import bisect
import collections
import hashlib
import struct

FILLED = 2     # mask value of a byte that this module gave
HEADER = 8     # reference count and length before the text of an AnsiString literal
REACH = 4096   # the farthest distance of a constant from the body before it


class Witness:
    def __init__(self, act1, results, mirror, sections, relocs, src, mask, game_sections):
        """results: {set: {va: rebuilt body}}; relocs: sorted relocation sites (VA) of the game; src/mask: the source image."""
        self.act1, self.results, self.mirror, self.Sections = act1, results, mirror, sections
        self.relocs, self.src, self.mask, self.gsec = relocs, src, mask, game_sections
        self.images, self.layers = {}, {}
        self.rows = sorted((va, i) for i, b in results.items() for va in b)
        self.starts = [r[0] for r in self.rows]
        self.refs = collections.defaultdict(list)   # game address -> [(va, set, offset of the field)]
        for va, i in self.rows:
            body = results[i][va]
            lo = bisect.bisect_left(relocs, va)
            for s in relocs[lo:bisect.bisect_left(relocs, va + len(body) - 3)]:
                self.refs[struct.unpack_from('<I', body, s - va)[0]].append((va, i, s - va))
        self.targets = sorted(self.refs)
        self.stats = collections.Counter()

    def compiled(self, va, i):
        """(DLL bytes, sections, compiled address) of a proved row, or None."""
        if i not in self.layers:
            layer = self.act1.layer(i)
            self.layers[i] = layer, {r['va']: r for r in layer['functions']}
        layer, rows = self.layers[i]
        proof = rows[va].get('link_proof') or {}
        if 'compiled_va' not in proof or not layer.get('output_image'):
            return None
        path = self.mirror / layer['source_directory'] / 'build' / layer['output_image']
        if path not in self.images:
            d = path.read_bytes() if path.is_file() else None
            self.images[path] = d and (d, self.Sections(d))
        if not self.images[path]:
            return None
        d, sec = self.images[path]
        try:
            o = sec.off(proof['compiled_va'])
        except ValueError:
            return None
        if hashlib.sha256(d[o:o + len(self.results[i][va])]).hexdigest() != proof.get('compiled_sha256'):
            return None
        return d, sec, proof['compiled_va']

    def read(self, dll, game, compiled, lo, hi):
        """Compiled bytes for game [lo, hi) when game address `game` is compiled address `compiled`."""
        d, sec, _ = dll
        a, b = min(lo, game), max(hi, game)
        try:
            c = sec.off(compiled + a - game)
            g = self.gsec.off(a)
        except ValueError:
            return None
        out = d[c:c + b - a]
        if len(out) != b - a:
            return None
        i = bisect.bisect_left(self.relocs, a - 3)
        fields = {s + k for s in self.relocs[i:bisect.bisect_left(self.relocs, b)] for k in range(4)}
        for k in range(b - a):
            if self.mask[g + k] and a + k not in fields and self.src[g + k] != out[k]:
                return None
        return out[lo - a:hi - a]

    def by_operand(self, lo, hi, near):
        i = bisect.bisect_right(self.targets, lo)
        for t in [t for t in self.targets[max(0, i - 2):i][::-1] if lo - t < REACH] + [
                t for t in self.targets[i:i + 1] if t - lo <= HEADER]:
            for va, k, o in sorted(self.refs[t], key=lambda r: (r[0] != near, r[0])):
                dll = self.compiled(va, k)
                if dll is None:
                    continue
                d, sec, c = dll
                out = self.read(dll, t, struct.unpack_from('<I', d, sec.off(c) + o)[0], lo, hi)
                if out is not None:
                    return out
        return None

    def by_position(self, lo, hi):
        i = bisect.bisect_right(self.starts, lo) - 1
        if i < 0 or lo - self.starts[i] > REACH + len(self.results[self.rows[i][1]][self.rows[i][0]]):
            return None
        va, k = self.rows[i]
        end = va + len(self.results[k][va])
        dll = self.compiled(va, k)
        if dll is None or lo < end:
            return None
        return self.read(dll, end, dll[2] + end - va, lo, hi)

    def resolve(self, lo, hi):
        """Bytes of the game range [lo, hi), split where an operand names a place inside it; None for unknown bytes."""
        i = bisect.bisect_right(self.starts, lo) - 1
        near = self.starts[i] if i >= 0 else None
        cuts = [lo] + self.targets[bisect.bisect_right(self.targets, lo):bisect.bisect_left(self.targets, hi)] + [hi]
        out = []
        for a, b in zip(cuts, cuts[1:]):
            for how, f in (('operand', lambda: self.by_operand(a, b, near)), ('position', lambda: self.by_position(a, b))):
                got = f()
                if got is not None:
                    self.stats[how] += b - a
                    break
            else:
                self.stats['unknown'] += b - a
                got = [None] * (b - a)
            out += got
        return out

    def fill(self, ranges):
        """Put the compiled bytes into the source image for every byte of the ranges [(address, size)] that no source
        gives yet; mask becomes FILLED there. Returns their number."""
        filled = bytearray(len(self.mask))
        for va, n in sorted(set(ranges)):
            o, k = self.gsec.off(va), 0
            while k < n:
                if self.mask[o + k]:
                    k += 1
                    continue
                j = k
                while j < n and not self.mask[o + j]:
                    j += 1
                for x, b in enumerate(self.resolve(va + k, va + j)):
                    if b is not None:
                        self.src[o + k + x] = b
                        filled[o + k + x] = 1
                k = j
        for k, x in enumerate(filled):
            if x:
                self.mask[k] = FILLED
        return sum(filled)
