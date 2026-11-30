"""PE32 base-relocation block headers and ABSOLUTE padding derived from the declared HIGHLOW entries (v2).

A base-relocation block is PageRVA (dd), SizeOfBlock (dd) and one 16-bit entry per relocated field of the page; the
Delphi linker pads an odd entry count with one IMAGE_REL_BASED_ABSOLUTE word (0), so every block stays a multiple of
four bytes. declared-linker-page-headers-20261126 recovered headers that sit between two declared entries of
different pages. This v2 derives each block from the entries that the predecessor assembly already declares as source
expressions (dw HIGHLOW expressions and vmt_slots):

* PageRVA = page of the declared entry sites of the block minus the image base (one page for all of them);
* when every HIGHLOW slot of the block is declared: SizeOfBlock = 8 + 2 * (n + p) for n entries and p ABSOLUTE
  padding slots, and the padding entry `dw 0` (type 0, offset 0).

As in every relocation family, the original directory only places: selection.json lists [header offset, end offset,
padding offset or 0] of each selected block, checked against an independent walk of the original directory by
check_layout (a zero word is an ABSOLUTE padding slot). No field value is read from the original image. A trailing
slot cannot be told apart as padding or as an undeclared entry from the declarations alone, which is why the padding
slot is a placement fact and not inferred from the parity of n.
"""
import ast
import json
import operator
import struct
from pathlib import Path
import importlib.util

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
REC = "decomp/recovered/"
PREFIX = "relocation_block_layout_30c/chunk_"
SECTION_OFFSET = 0x500800
SECTION_SIZE = 248320
DIRECTORY_SIZE = 248196


def load(path):
    spec = importlib.util.spec_from_file_location("_reloc_blocks30c_" + path.parent.name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = load(HERE.parent / "reachable-operand-relocations-20261126/producer.py")
common.PREFIX = PREFIX
common.EXP = EXP
common.ROOT = ROOT
require, read, digest = common.require, common.read, common.digest
compose, prior_manifest, pins = common.compose, common.prior_manifest, common.pins
OPS = {ast.Add: operator.add, ast.Sub: operator.sub, ast.Mult: operator.mul, ast.LShift: operator.lshift,
       ast.BitAnd: operator.and_, ast.BitOr: operator.or_}


def arithmetic(node):
    if isinstance(node, ast.Constant) and type(node.value) is int:
        return node.value
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
        return -arithmetic(node.operand)
    if isinstance(node, ast.BinOp) and type(node.op) in OPS:
        return OPS[type(node.op)](arithmetic(node.left), arithmetic(node.right))
    raise ValueError("Non-arithmetic term in a relocation declaration")


def highlow(node):
    """SITE of `(3 << 12) | (SITE & 0xfff)`, or None for any other expression."""
    if (isinstance(node, ast.BinOp) and isinstance(node.op, ast.BitOr)
            and isinstance(node.left, ast.BinOp) and isinstance(node.left.op, ast.LShift)
            and isinstance(node.right, ast.BinOp) and isinstance(node.right.op, ast.BitAnd)
            and arithmetic(node.left.left) == 3 and arithmetic(node.left.right) == 12
            and arithmetic(node.right.right) == 4095):
        return arithmetic(node.right.left)
    return None


def split(args):
    parts, depth, item = [], 0, ""
    for ch in args:
        depth += (ch == "(") - (ch == ")")
        if ch == "," and depth == 0:
            parts.append(item)
            item = ""
        else:
            item += ch
    return parts + [item]


def expression(text):
    return ast.parse(text.strip(), mode="eval").body


def declared(source):
    """File offset -> ('highlow', site) | ('word', value) | ('dword', value) | ('fill', 0); opaque reads stay absent."""
    cursor, macro, result = 0, False, {}
    for line in source.decode("ascii").splitlines():
        line = line.partition(";")[0].strip()
        if not line or line == "bits 32":
            continue
        if line.startswith("%macro "):
            macro = True
            continue
        if line == "%endmacro":
            macro = False
            continue
        if macro:
            continue
        operation, _, args = line.partition(" ")
        if operation == "opaque":
            a, b, n = (int(t.strip(), 0) for t in split(args))
            require(a == cursor and b == SECTION_OFFSET + cursor and n > 0, "Different predecessor layout")
            cursor += n
        elif operation == "dw":
            for text in split(args):
                node = expression(text)
                site = highlow(node)
                result[SECTION_OFFSET + cursor] = ("highlow", site) if site is not None else ("word", arithmetic(node))
                cursor += 2
        elif operation == "dd":
            for text in split(args):
                result[SECTION_OFFSET + cursor] = ("dword", arithmetic(expression(text)))
                cursor += 4
        elif operation == "vmt_slots":
            a, b, n = (arithmetic(expression(t)) for t in split(args))
            require(n > 0, "Empty slot run")
            for slot in range(b, b + n):
                result[SECTION_OFFSET + cursor] = ("highlow", a + 4 * slot)
                cursor += 2
        elif operation == "times":
            count, db, value = args.split()
            require(db == "db" and int(value, 0) == 0, "Unknown fill")
            for k in range(int(count, 0)):
                result[SECTION_OFFSET + cursor + k] = ("fill", 0)
            cursor += int(count, 0)
        else:
            raise ValueError("Unknown assembler directive " + operation)
    require(cursor == SECTION_SIZE and not macro, "Incomplete relocation producer")
    return result


def reloc_row(manifest):
    row, = [r for r in manifest["chunks"] if r["file_offset"] == SECTION_OFFSET]
    require(row["size"] == SECTION_SIZE, "Different relocation chunk")
    return row


def kind(decl, at):
    return decl.get(at, ("opaque",))[0]


def derive(decl, h, e, pad, base):
    """Fields of block [h, e) that its declared entries determine and the predecessor still reads opaquely."""
    slots = [s for s in range(h + 8, e, 2) if s != pad]
    require(pad == 0 or (h + 8 <= pad < e and pad == e - 2), "Padding slot outside the block end")
    sites = [decl[s][1] for s in slots if kind(decl, s) == "highlow"]
    require(sites, "Block without a declared entry")
    pages = {site & ~4095 for site in sites}
    require(len(pages) == 1, "Declared entries of one block on different pages")
    page = pages.pop()
    n, padding = len(sites), int(pad != 0)
    complete = n == len(slots)
    out = []
    if kind(decl, h) == "opaque":
        out.append((h, f"block page {page:#x}", "page", struct.pack("<I", page - base), f"dd ({page:#x} - {base:#x})"))
    if complete:
        if kind(decl, h + 4) == "opaque":
            out.append((h + 4, f"block size of {n} HIGHLOW and {padding} ABSOLUTE entries", "block size",
                        struct.pack("<I", 8 + 2 * (n + padding)), f"dd 8 + 2 * ({n} + {padding})"))
        if padding and kind(decl, pad) == "opaque":
            out.append((pad, "ABSOLUTE padding entry", "padding", b"\0\0", "dw (0 << 12) | 0"))
    return out


def fields(reader, manifest):
    decl = declared(reader(REC + reloc_row(manifest)["source"]))
    entries = []
    for h, e, pad in json.loads(reader(EXP + "selection.json")):
        derived = derive(decl, h, e, pad, manifest["image_base"])
        require(derived, "Selected block derives nothing")
        entries += derived
    return sorted(entries)


def blocks(native):
    """Independent walk of the original directory: [header offset, end offset, padding offset or 0] of every block."""
    pos, end, result = SECTION_OFFSET, SECTION_OFFSET + DIRECTORY_SIZE, []
    while pos < end:
        page, size = struct.unpack_from("<II", native, pos)
        require(page % 4096 == 0 and size >= 8 and size % 4 == 0 and pos + size <= end, "Malformed relocation block")
        zeros = [at for at in range(pos + 8, pos + size, 2) if native[at:at + 2] == b"\0\0"]
        result.append([pos, pos + size, zeros[0] if zeros == [pos + size - 2] else (0 if not zeros else -1)])
        pos += size
    require(pos == end, "Relocation directory end differs")
    return result


def check_layout(reader, native):
    known = {tuple(b) for b in blocks(native)}
    selected = json.loads(reader(EXP + "selection.json"))
    require(selected == sorted(selected) and all(tuple(b) in known and b[2] >= 0 for b in selected),
            "Selected block is not an original block")
    return selected
