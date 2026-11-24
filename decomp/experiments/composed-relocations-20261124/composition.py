"""Combine declared HIGHLOW producers while retaining unowned bytes via the ordinary opaque macro."""
from pathlib import Path
import hashlib
import importlib.util
import json
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
FIRST = "vmt-relocation-records-20261124"
HEADERS = "vmt-header-relocations-20261124"
OPERANDS = "pascal-operand-relocations-20261124"
EXPERIMENTS = "decomp/experiments/"
REC = "decomp/recovered/"
ASM = "asm/composed_relocation_records.asm"
COPY = re.compile(r"opaque (0x[\da-f]+), (0x[\da-f]+), (0x[\da-f]+)")


def module(name, script):
    path = HERE.parent / name / script
    spec = importlib.util.spec_from_file_location(name.replace("-", "_") + "_" + path.stem, path)
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


def digest(data):
    return hashlib.sha256(data).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def old_row(read):
    return json.loads(read(EXPERIMENTS + FIRST + "/proof.json"))["chunk"]


def restore_first(read, manifest):
    proof = json.loads(read(EXPERIMENTS + HERE.name + "/proof.json"))
    expected = proof["chunk"]
    chunks = list(manifest["chunks"])
    require(chunks.count(expected) == 1 and expected["source"] == ASM, "Missing composed producer")
    chunks[chunks.index(expected)] = old_row(read)
    return dict(manifest, chunks=chunks)


def render(previous, first, fields):
    """Only replace requested words wholly inside source macros that defer to opaque.bin."""
    ordered = iter(sorted(fields))
    field = next(ordered, None)
    lines = []
    offset = first["file_offset"]
    for line in previous.decode("ascii").splitlines():
        match = COPY.fullmatch(line)
        if not match:
            lines.append(line)
            continue
        relative, lo, size = (int(v,16) for v in match.groups())
        end = lo + size
        require(relative + offset == lo and lo < end, "Invalid original opaque span")
        def retain(a,b):
            if a < b:
                lines.append(f"opaque {a-offset:#x}, {a:#x}, {b-a:#x}")
        words = []
        cursor = lo
        while field is not None and field[0] < end:
            where, expression, word = field
            require(cursor <= where and where+2 <= end and 0x3000 <= word <= 0x3fff, "Operand overlaps another source owner")
            if cursor < where or len(words) == 12:
                if words:
                    lines.append("    dw " + ", ".join(words))
                    words.clear()
                retain(cursor, where)
            words.append(expression)
            cursor = where + 2
            field = next(ordered, None)
        if words:
            lines.append("    dw " + ", ".join(words))
        retain(cursor, end)
    require(field is None, "Unconsumed relocation expression")
    return ("\n".join(lines)+"\n").encode("ascii")
