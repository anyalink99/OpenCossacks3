"""Build contiguous fixed-address DATA objects in unoccupied manifest intervals."""
from bisect import bisect_right
from hashlib import sha256


def plan(manifest, fields, prefix):
    section, = (s for s in manifest["sections"] if s["name"] == "DATA")
    begin = section["raw_offset"]
    end = begin + section["raw_size"]
    occupied = sorted((r["file_offset"], r["file_offset"] + r["size"]) for r in manifest["chunks"])
    groups = []
    for offset, label, role, data, asm in sorted(fields):
        limit = offset + len(data)
        if not (begin <= offset < limit <= end) or any(a < limit and offset < b for a,b in occupied):
            raise ValueError("DATA field overlaps installed storage: " + label)
        if groups and groups[-1][-1][0] + len(groups[-1][-1][1]) == offset:
            group = groups[-1]
        else:
            if groups and groups[-1][-1][0] + len(groups[-1][-1][1]) > offset:
                raise ValueError("Duplicate DATA field")
            group = []
            groups.append(group)
        group.append((offset, data, "    " + asm + " ; " + label))
    result = []
    for group in groups:
        offset = group[0][0]
        va = section["va"] + offset - begin
        data = b"".join(v for _,v,_ in group)
        source = ("bits 32\n" + "\n".join(line for _,_,line in group) + "\n").encode("ascii")
        name = prefix + format(va,"08x") + ".asm"
        row = dict(file_offset=offset, va=va, size=len(data), source=name,
                   baseline_sha256=sha256(data).hexdigest(), source_sha256=sha256(source).hexdigest(),
                   instructions=0, reassembled_bytes=0, reassembled_instructions=0, opaque_instruction_bytes=0,
                   fallbacks=[])
        result.append((row, source, data))
    return result


def remove(manifest, rows):
    if not rows:
        return manifest
    if manifest["chunks"][-len(rows):] != rows:
        raise ValueError("Added DATA objects differ from the installed manifest")
    return dict(manifest,chunks=manifest["chunks"][:-len(rows)])

