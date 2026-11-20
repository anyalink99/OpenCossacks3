"""Search two authenticated DLLs using address-masked instruction sequences."""

from collections import defaultdict
from difflib import SequenceMatcher
from functools import lru_cache
from pathlib import Path
from statistics import median
import sys
from time import perf_counter
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent/'canonical-input-audit-20261120'),
                str(HERE.parent/'recovery-optimization-pilots-20261120')]
from bsim_holdout import normalize
from bsim_trial import ROOT, archive, cohort, collect_image, digest
from address_link import address_fields, decode, image_bytes, readonly_literal
from call_bindings import import_thunks


def signature(pe, address, code):
    instructions = decode(code, address)
    fields = [p for p in address_fields(instructions, address, pe)
              if not address <= p.target < address + len(code)]
    masked = bytearray(code)
    for p in fields:
        masked[p.offset:p.offset+p.width] = bytes(p.width)
    # Keep the width and location of every mask so a numeric zero cannot match a wildcard.
    layout = defaultdict(list)
    for p in fields:
        for ins in instructions:
            offset = ins.address - address
            if offset <= p.offset < offset + ins.size:
                layout[offset].append((p.offset-offset, p.width, p.kind))
                break
    tokens = tuple((bytes(masked[i.address-address:i.address-address+i.size]), tuple(layout[i.address-address]))
                   for i in instructions)
    return tokens, fields


class Image:
    def __init__(self, raw, maps):
        self.pe = archive.load_pe(raw)
        self.lengths = {}

        def remember_extent(pe, at, code, instructions):
            self.lengths[at] = len(code)
            return normalize(pe, at, code, instructions)

        self.records = collect_image(raw, maps.decode('utf8'), remember_extent)
        self.import_at = import_thunks(self.pe)

    @lru_cache(maxsize=1024)
    def body(self, at):
        if at not in self.lengths:
            return (), ()
        try:
            return signature(self.pe, at, image_bytes(self.pe, at, self.lengths[at]))
        except ValueError:
            return (), ()

    def neighbors(self, fields, anchors):
        evidence = set()
        for f in fields:
            if f.relative:
                imported = self.import_at(f.target)
                if imported:
                    evidence.add(('import', imported))
                if f.target in anchors:
                    evidence.add(('leaf', anchors[f.target]))
            elif f.literal_read:
                value = readonly_literal(self.pe, f.target, f.read_width)
                if value is not None:
                    evidence.add(('literal', value))
        return evidence


def leaf_anchors(left, right):
    def candidates(image):
        leaves = defaultdict(list)
        for at in image.lengths:
            tokens, fields = image.body(at)
            if len(tokens) >= 8 and not fields:
                leaves[tokens].append(at)
        return leaves

    a, b = candidates(left), candidates(right)
    shared = [(a[t][0], b[t][0]) for t in a.keys() & b.keys() if len(a[t]) == len(b[t]) == 1]
    return tuple({pair[side]: number for number, pair in enumerate(sorted(shared))} for side in (0, 1))


def rankings(tokens, neighbors, reference, exact):
    if not tokens:
        return {k: {} for k in ('exact', 'shape', 'shape_neighbors')}
    identical = {key: 1.0 for key in exact.get(tokens, ())}
    shape, with_neighbors = {}, {}
    for key, (other, anchors) in reference.items():
        if not other:
            continue
        score = SequenceMatcher(None, tokens, other, autojunk=False).ratio()
        shape[key] = score
        overlap = len(neighbors & anchors) / len(neighbors | anchors) if neighbors or anchors else 0
        with_neighbors[key] = 0.8 * score + 0.2 * overlap
    return dict(exact=identical, shape=shape, shape_neighbors=with_neighbors)


def measure(scores, answer):
    leaders = [k for k, score in scores.items() if score == max(scores.values())] if scores else []
    rank = sum(score >= scores[answer] for score in scores.values()) if answer in scores else None
    return dict(rank=rank, leaders=len(leaders), unique_correct=leaders == [answer],
                unique_wrong=len(leaders) == 1 and leaders[0] != answer)


def moved_controls(left, right, references):
    names = [name for name in sorted(left.records.keys() & right.records.keys())
             if left.records[name]['address'] != right.records[name]['address']
             and left.records[name]['sha256'] == right.records[name]['sha256']][:20]
    assert len(names) == 20
    exact = defaultdict(list)
    library = {r['label']: r for r in references.values()} | {name: left.records[name] for name in names}
    for name, row in library.items():
        tokens, _ = left.body(row['address'])
        if tokens:
            exact[tokens].append(name)
    cases = []
    runtimes = []
    for name in names:
        tokens, _ = right.body(right.records[name]['address'])
        begin = perf_counter()
        matches = exact.get(tokens, ())
        runtimes.append(perf_counter()-begin)
        cases.append(dict(label=name, query_dll_va=hex(right.records[name]['address']),
                          matches=[dict(symbol=match, dll_va=hex(library[match]['address'])) for match in matches],
                          **measure(dict.fromkeys(matches, 1.0), name)))
    return dict(cases=cases, library=len(library), median_index_probe_seconds=median(runtimes),
                unique_correct=sum(r['unique_correct'] for r in cases),
                unique_wrong=sum(r['unique_wrong'] for r in cases), no_result=sum(not r['leaders'] for r in cases),
                ambiguous=sum(r['leaders']>1 for r in cases))


def controls():
    pe = SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=0x400000), sections=[])
    def example(call, immediate):
        return signature(pe, 0x400000, bytes.fromhex('e8') + call.to_bytes(4, 'little')
                         + bytes.fromhex('b8') + immediate.to_bytes(4, 'little') + bytes.fromhex('c3'))[0]

    a, b, c = example(0x100, 7), example(0x200, 7), example(0x100, 8)
    assert a == b and a != c
    assert example(0x100, 0) != a
    query_neighbors = {('leaf', 1)}
    modes = rankings(a, query_neighbors, {'right': (a, query_neighbors), 'wrong': (b, {('leaf', 2)})},
                     {a: ('right', 'wrong')})
    assert measure(modes['exact'], 'right')['leaders'] == 2
    assert measure(modes['shape_neighbors'], 'right')['unique_correct']
    return dict(numeric_constant_preserved=True, duplicate_left_ambiguous=True, distinct_callee_disambiguates=True)


def run():
    holdout = archive.read(HERE.parent/'canonical-input-audit-20261120/bsim.json')
    folder = ROOT/'.local/canonical-pe-cache-242d3222/artifacts'
    images = []
    start = perf_counter()
    for dll, mapping in zip(holdout['archive_images'], holdout['archive_maps'], strict=True):
        raw, text = (folder/(dll+'.pe')).read_bytes(), (folder/(mapping+'.map')).read_bytes()
        assert digest(raw) == dll and digest(text) == mapping
        images.append(Image(raw, text))
    left, right = images
    refs, queries = cohort(left.records, right.records, minimum=12)
    assert [(q['label'], q['address']) for q in queries.values()] == [
        (r['label'], int(r['query_dll_va'], 16)) for r in holdout['pairs']]
    left_anchors, right_anchors = leaf_anchors(left, right)
    ref_data = {}
    exact = defaultdict(list)
    for key, row in refs.items():
        tokens, fields = left.body(row['address'])
        ref_data[key] = tokens, left.neighbors(fields, left_anchors)
        if tokens:
            exact[tokens].append(key)
    setup_seconds = perf_counter()-start
    cases = []
    for row, original in zip(queries.values(), holdout['pairs'], strict=True):
        start = perf_counter()
        tokens, fields = right.body(row['address'])
        neighbors = right.neighbors(fields, right_anchors)
        indexed = rankings(tokens, neighbors, ref_data, exact)
        cases.append(dict(label=row['label'], decoded=bool(tokens), anchors=len(neighbors),
                         lookup_seconds=perf_counter()-start, baseline_rank=original['baseline_rank'],
                         bsim_rank=original['bsim_rank'],
                         results={k: measure(scores, row['answer']) for k, scores in indexed.items()}))
    totals = {}
    for mode in ('exact', 'shape', 'shape_neighbors'):
        rows = [r['results'][mode] for r in cases]
        totals[mode] = dict(top5=sum(r['rank'] is not None and r['rank'] <= 5 for r in rows),
                            ambiguous=sum(r['leaders']>1 for r in rows),
                            no_result=sum(not r['leaders'] for r in rows),
                            correct_first=sum(r['unique_correct'] for r in rows),
                            wrong_first=sum(r['unique_wrong'] for r in rows))
    return dict(source_credit=0, archive_images=holdout['archive_images'], archive_maps=holdout['archive_maps'],
                unique_leaf_anchors=len(left_anchors), setup_seconds=setup_seconds,
                median_combined_query_seconds=median(r['lookup_seconds'] for r in cases), totals=totals,
                previous_top5=holdout['top5'], cases=cases, controls=controls(),
                moved=moved_controls(left, right, refs))
