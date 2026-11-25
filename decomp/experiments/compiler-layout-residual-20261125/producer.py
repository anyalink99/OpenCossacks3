"""Generate mixed NASM chunks with Delphi linker alignment and import structures."""
from bisect import bisect_left
from collections import namedtuple
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = "decomp/recovered/"
E = "decomp/experiments/"
PREFIX = "compiler_layout/chunk_"
ALIGN = "installed-pascal-alignment-20261124"
IMPORTS = "pe-import-layout-20261124"
Field = namedtuple("Field", "offset payload symbol group directives")


def load(pkg, name):
    path = HERE.parent / pkg / name
    spec = importlib.util.spec_from_file_location(pkg + "_" + path.stem, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def read(path):
    return (ROOT / path).read_bytes()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(",", ":")).encode())


def import_directives(groups):
    slots = 20 * (len(groups) + 1)
    pool = slots + sum((len(names) + 1) * 4 for _, names in groups)
    directives = {}
    def put(pos, width, statement):
        directives[pos] = (width, statement)
    def name(pos, text):
        end = pos + len(text) + 1
        if end % 2:
            put(end, 1, "db 0 ; WORD name alignment")
        return (end + 1) & ~1
    for index, (dll, names) in enumerate(groups):
        label = dll.replace(".", "_").replace("-", "_") + "_" + str(index)
        put(index * 20, 20, f"dd 0, 0, 0, 0x507000 + {pool}, 0x507000 + {slots} ; {label}")
        pool = name(pool, dll)
        for symbol in names:
            put(slots, 4, f"dd 0x507000 + {pool} ; {label}.{symbol}")
            slots += 4
            put(pool, 2, "dw 0 ; import hint")
            pool = name(pool + 2, symbol)
        put(slots, 4, "dd 0 ; end of import address table")
        slots += 4
    put(len(groups) * 20, 20, "times 5 dd 0 ; end of import descriptors")
    return directives


def verify_pins(reader):
    pins = json.loads(reader(E + HERE.name + "/inputs-sha256.json"))
    for path, expected in pins.items():
        require(digest(reader(path)) == expected, "Pinned layout input changed: " + path)


def model():
    fields = []
    for off, label, data in load(ALIGN, "verify.py").source_entries(ROOT):
        fields.append(Field(off, data, label, ALIGN, [(0, len(data), "D7_linker_align " + str(len(data)))]))
    imp = load(IMPORTS, "verify.py")
    _, groups = imp.declarations(ROOT)
    directives = import_directives(groups)
    for off, label, data in imp.source_entries(ROOT):
        pos = 0
        statements = []
        while pos < len(data):
            size, statement = directives[off - imp.START + pos]
            statements.append((pos, size, statement))
            pos += size
        require(pos == len(data), "Partial import field")
        fields.append(Field(off, data, label, IMPORTS, statements))
    # The reviewed selection omits fields installed by subsequent producers.
    spans = json.loads(read(E + HERE.name + "/selection.json"))["targets"][0]["ranges"]
    selected = set(map(tuple, spans))
    chosen = []
    for field in fields:
        delta = 0x400c00 if field.group == ALIGN else imp.VA - imp.START
        va = field.offset + delta
        if (va, va + len(field.payload)) in selected:
            chosen.append(field)
    require(len(chosen) == len(selected) == len(spans), "Unresolved or duplicate layout selection")
    return sorted(chosen)


def render(source, chunk, fields):
    start = chunk["file_offset"]
    starts = [f.offset for f in fields]
    count = 0
    out = ["; Delphi linker layout generated from accepted bounds and ordered import declarations.",
           "%macro D7_linker_align 1","%if %1 == 1"," nop","%elif %1 == 2"," db 0x8b, 0xc0 ; mov eax, eax",
           "%elif %1 == 3"," lea eax, [byte eax+0]","%else"," %error invalid Delphi alignment","%endif","%endmacro"]
    for line in source.decode("ascii").splitlines():
        match = re.fullmatch(r"opaque (0x\w+), (0x\w+), (0x\w+)", line)
        if not match:
            out.append(line)
            continue
        delta, a, length = (int(s, 16) for s in match.groups())
        require(start + delta == a, "Opaque source placement changed")
        end = a + length
        def retain(x, y):
            if x < y:
                out.append(f"opaque {x-start:#x}, {x:#x}, {y-x:#x}")
        cursor = a
        for j in range(max(0, bisect_left(starts, a)-1), bisect_left(starts, end)):
            field = fields[j]
            lo = max(a, field.offset)
            hi = min(end, field.offset + len(field.payload))
            if hi <= lo:
                continue
            require(lo >= cursor, "Conflicting layout")
            retain(cursor, lo)
            ins = [statement for pos, width, statement in field.directives if
                   lo <= pos + field.offset and pos + width + field.offset <= hi]
            width = sum(width for pos, width, _ in field.directives if
                        lo <= pos + field.offset and pos + width + field.offset <= hi)
            require(width == hi - lo, "Unaligned semantic layout field")
            out.extend("    " + s for s in ins)
            count += width
            cursor = hi
        if cursor == a:
            out.append(line)
        else:
            retain(cursor, end)
    return ("\n".join(out) + "\n").encode(), count


def compose(manifest, fields, reader=read):
    starts = [f.offset for f in fields]
    generated = []
    count = 0
    for old in manifest["chunks"]:
        a = old["file_offset"]
        end = a + old["size"]
        parts = [f for f in fields[max(0,bisect_left(starts,a)-1):bisect_left(starts,end)] if f.offset+len(f.payload)>a]
        if not parts:
            continue
        prior = reader(REC + old["source"])
        require(digest(prior) == old["source_sha256"], "Predecessor hash changed")
        asm, used = render(prior, old, parts)
        name = PREFIX + format(old["va"], "08x") + ".asm"
        new = dict(old, source=name, source_sha256=digest(asm))
        pair = dict(old_source=old["source"], new_source=name, old_row=row_hash(old),
                    new_row=row_hash(new), old_sha256=old["source_sha256"])
        generated.append((old,new,pair,asm))
        count += used
    require(count == sum(len(f.payload) for f in fields), "Missing compiler layout bytes")
    return generated


def prior_manifest(reader, manifest):
    report = json.loads(reader(E + HERE.name + "/proof.json"))
    pairs = {p["new_source"]: p for p in report["chunks"]}
    rows = []
    found = set()
    for row in manifest["chunks"]:
        pair = pairs.get(row["source"])
        if pair:
            found.add(row["source"])
            require(row_hash(row) == pair["new_row"] and digest(reader(REC+row["source"])) == row["source_sha256"], "Changed installed producer")
            row = dict(row, source=pair["old_source"], source_sha256=pair["old_sha256"])
            require(row_hash(row) == pair["old_row"] and digest(reader(REC+row["source"])) == row["source_sha256"], "Changed original producer")
        rows.append(row)
    require(found == set(pairs), "Incomplete compiler layout")
    return dict(manifest, chunks=rows)
