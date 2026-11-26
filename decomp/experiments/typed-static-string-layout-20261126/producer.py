"""Emit typed sources into the unowned reads of the preceding mixed assembly."""
from bisect import bisect_right
from hashlib import sha256
import json
from pathlib import Path
import re
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = "decomp/recovered/"
EXP = f"decomp/experiments/{HERE.name}/"
PREFIX = "static_strings/chunk_"
OPAQUE = re.compile(r"opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)")


def require(test, message):
    if not test:
        raise ValueError(message)


def read(path):
    return (ROOT/path).read_bytes()


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, separators=(",", ":"), sort_keys=True).encode())


def fields(reader):
    base = json.loads(reader(REC+"project-manifest/base.json"))
    code, = (section for section in base["sections"] if section["name"]=="CODE")
    delta = code["va"]-code["raw_offset"]
    entries = []
    for addr, other, size, owner, site, call, target, name, digest, selected in json.loads(reader(EXP+"objects.json")):
        for rel in selected:
            label = f"AnsiString passed to {name} by {owner:#x} at {call:#x}"
            if rel == -8:
                role, data, asm = "static_refcount", struct.pack("<i",-1), "dd -1"
            elif rel == -4:
                role, data = "character_count", struct.pack("<I",size)
                asm = f"dd {addr+size:#x} - {addr:#x} ; payload extent"
            else:
                require(rel == size,"Unexpected static string field")
                role, data, asm = "terminator", bytes(1), "db 0"
            entries.append((addr-delta+rel,label,role,data,asm))
    return sorted(entries)


def compose(old, entries, reader):
    starts = [f[0] for f in entries]
    require(len(set(starts)) == len(starts) and starts == sorted(starts), "Unsorted field offsets")
    changes = []
    emitted = set()
    for row in old["chunks"]:
        start = row["file_offset"]
        end = start + row["size"]
        lo = bisect_right(starts,start-1)
        hi = bisect_right(starts,end-1)
        if lo == hi:
            continue
        wanted = entries[lo:hi]
        previous = reader(REC+row["source"])
        require(digest(previous) == row["source_sha256"], "Changed previous assembler input")
        result = []
        for line in previous.decode("ascii").splitlines():
            match = OPAQUE.fullmatch(line)
            if not match:
                result.append(line)
                continue
            relative, a, size = (int(m,16) for m in match.groups())
            require(start + relative == a, "Changed opaque placement")
            b = a + size
            cursor = a
            for off, symbol, role, data, asm in entries[bisect_right(starts,a-1):bisect_right(starts,b-1)]:
                require(cursor <= off and off + len(data) <= b, "Field crosses opaque extent")
                require(off not in emitted, "Duplicate source emission")
                if cursor < off:
                    result.append(f"opaque {cursor-start:#x}, {cursor:#x}, {off-cursor:#x}")
                result.append(f"    {asm} ; {symbol}")
                cursor = off + len(data)
                emitted.add(off)
            if cursor == a:
                result.append(line)
            elif cursor < b:
                result.append(f"opaque {cursor-start:#x}, {cursor:#x}, {b-cursor:#x}")
        require(all(f[0] in emitted for f in wanted), "Field outside opaque reads")
        assembly = ("\n".join(result)+"\n").encode("ascii")
        name = PREFIX+format(row["va"],"08x")+".asm"
        new = dict(row, source=name, source_sha256=digest(assembly))
        proof = {"old_source": row["source"], "old_sha256":row["source_sha256"],
                 "old_row":row_hash(row), "new_source":name, "new_row":row_hash(new)}
        changes.append((row,new,proof,assembly))
    require(emitted == set(starts), "Source placement outside installed chunks")
    return changes


def prior_manifest(reader, current):
    report = json.loads(reader(EXP+"proof.json"))
    pairs = {pair["new_source"]:pair for pair in report["chunks"]}
    result = []
    peeled = set()
    for row in current["chunks"]:
        if row["source"] in pairs:
            pair = pairs[row["source"]]
            require(row_hash(row) == pair["new_row"] and digest(reader(REC+row["source"])) == row["source_sha256"],
                    "Changed installed property producer")
            peeled.add(row["source"])
            row = dict(row, source=pair["old_source"], source_sha256=pair["old_sha256"])
            require(row_hash(row) == pair["old_row"] and digest(reader(REC+row["source"])) == row["source_sha256"],
                    "Changed property predecessor")
        result.append(row)
    require(peeled == pairs.keys(), "Incomplete property overlay")
    return dict(current, chunks=result)


def pins(reader):
    for path, expected in json.loads(reader(EXP+"inputs-sha256.json")).items():
        content = reader(path)
        if path == "derived/cossacks_idr.map":
            # IDR is read as lines; Git's Windows worktree checkout commonly uses CRLF.
            content = content.replace(b"\r\n", b"\n")
        require(digest(content) == expected, "Changed pinned static string input: "+path)
