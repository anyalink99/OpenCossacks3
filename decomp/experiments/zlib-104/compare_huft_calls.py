"""Attribute huft_build byte differences and verify tr_static_init call targets."""

import argparse
from collections import Counter
from pathlib import Path
import subprocess
import tempfile
import zipfile

from capstone.x86 import X86_GRP_JUMP, X86_OP_IMM, X86_OP_MEM, X86_REG_EBP, X86_REG_ESP

from compare_bc50_source import BC50_ARCHIVE_SHA, COMPILER_SHA, adapt, extract_tools
from compare_borland_objects import INDY_COMMIT, INDY_ZIP_SHA
from compare_c_source import prepare_archive
from compare_core import ARCHIVE_SHA
from compare_core_omf import FLAGS, CS_ARCH_X86, CS_MODE_32, Cs, Object
from verify import EXP, read, sha, write


OV_FLAGS = (*FLAGS, "-Ov")
MODULES = ("inftrees", "trees")
TREES_CALLS = {0x2b8: "gen_codes", 0x2db: "bi_reverse"}


def code_segment(obj):
    return next(s for s in obj.segments[1:] if s.name == "_TEXT")


def code_bytes(segment, start, end):
    return bytes(segment.data[i] for i in range(start, end))


def decoder():
    cs = Cs(CS_ARCH_X86, CS_MODE_32)
    cs.detail = True
    return cs


def prefix(obj, successor):
    number, end = obj.symbols[successor]
    segment = obj.segments[number]
    assert segment.name == "_TEXT"
    data = code_bytes(segment, 0, end)
    instructions = list(decoder().disasm(data, 0))
    assert sum(insn.size for insn in instructions) == end
    return instructions


def frame_size(instructions):
    reserve = instructions[2]
    assert reserve.mnemonic == "add" and reserve.operands[0].reg == X86_REG_ESP
    return -reserve.operands[1].imm & 0xffffffff


def ebp_ref(insn):
    operands = [op for op in insn.operands if op.type == X86_OP_MEM and op.mem.base == X86_REG_EBP]
    assert len(operands) <= 1
    return operands[0].mem if operands else None


def field_bytes(insn, offset, size):
    assert 0 < offset < offset + size <= insn.size
    return set(range(insn.address + offset, insn.address + offset + size))


def differences(left, right):
    return {left.address + i for i, (a, b) in enumerate(zip(left.bytes, right.bytes)) if a != b}


def direct_call(insn, segment):
    assert insn.mnemonic == "call" and insn.bytes[0] == 0xe8 and insn.imm_size == 4
    assert not field_bytes(insn, insn.imm_offset, insn.imm_size) & segment.fixups.keys()
    return insn.operands[0].imm


def compare_huft(indy, built):
    left = prefix(indy, "@inflate_trees_bits")
    right = prefix(built, "@inflate_trees_bits")
    assert [(i.address, i.size, i.id) for i in left] == [(i.address, i.size, i.id) for i in right]
    assert not any(p < left[-1].address + left[-1].size for obj in (indy, built) for p in code_segment(obj).fixups)
    rows = []
    counts = Counter()
    shared_slot_sites = {"first_loop": [], "later_loop": []}
    for a, b in zip(left, right):
        ref, cur = ebp_ref(a), ebp_ref(b)
        if ref is not None and ref.disp == -0x58:
            assert cur is not None and cur.disp in (-0x58, -0x5c)
            shared_slot_sites["first_loop" if cur.disp == -0x58 else "later_loop"].append(a.address)
        delta = differences(a, b)
        if not delta:
            continue
        if a.address == left[2].address:
            assert frame_size(right) - frame_size(left) == 4
            assert delta <= field_bytes(a, a.imm_offset, a.imm_size)
            kind = "frame reservation"
        elif ref is not None:
            assert cur is not None and ref.disp - cur.disp == 4
            assert (ref.base, ref.index, ref.scale) == (cur.base, cur.index, cur.scale)
            assert (a.disp_offset, a.disp_size) == (b.disp_offset, b.disp_size)
            assert delta <= field_bytes(a, a.disp_offset, a.disp_size)
            kind = "EBP displacement"
        else:
            for obj, insn in ((indy, a), (built, b)):
                number, target = obj.symbols["@inflate_trees_free"]
                assert obj.segments[number].name == "_TEXT" and direct_call(insn, code_segment(obj)) == target
            assert delta <= field_bytes(a, a.imm_offset, a.imm_size)
            kind = "call to @inflate_trees_free"
        counts[kind] += len(delta)
        rows.append(dict(offset=a.address, byte_offsets=sorted(delta), kind=kind,
                         indy=f"{a.mnemonic} {a.op_str}", built=f"{b.mnemonic} {b.op_str}"))
    assert all(shared_slot_sites.values())
    assert max(shared_slot_sites["first_loop"]) < min(shared_slot_sites["later_loop"])
    return dict(indy_frame=frame_size(left), built_frame=frame_size(right), shared_slot_sites=shared_slot_sites,
                changed_bytes=counts, instructions=rows)


def target_body(obj, start):
    segment = code_segment(obj)
    body = []
    for insn in decoder().disasm(code_bytes(segment, start, segment.size), start):
        body.append(insn)
        if insn.mnemonic == "ret":
            break
    assert body and body[-1].mnemonic == "ret"
    boundaries = {insn.address for insn in body}
    for insn in body:
        if insn.group(X86_GRP_JUMP):
            assert insn.operands[0].type == X86_OP_IMM and insn.operands[0].imm in boundaries
    assert not any(start <= p < body[-1].address + body[-1].size for p in segment.fixups)
    return body


def compare_trees(indy, built, assembly):
    # The separate BCC32 -S listing identifies the private function names.
    static_init = assembly.split("@tr_static_init\tproc\tnear", 1)[1].split("@tr_static_init\tendp", 1)[0]
    assert [line.split()[-1] for line in static_init.splitlines() if line.lstrip().startswith("call ")] == [
        "@gen_codes", "@bi_reverse"
    ]
    prefix_deltas = []
    targets = {"indy": {}, "built": {}}
    left, right = (prefix(obj, "@_tr_init") for obj in (indy, built))
    assert [(i.address, i.size) for i in left] == [(i.address, i.size) for i in right]
    for a, b in zip(left, right):
        delta = differences(a, b)
        if not delta:
            continue
        name = TREES_CALLS[a.address]
        assert delta <= field_bytes(a, a.imm_offset, a.imm_size)
        targets["indy"][name] = direct_call(a, code_segment(indy))
        targets["built"][name] = direct_call(b, code_segment(built))
        prefix_deltas.append(dict(call_offset=a.address, symbol=name, byte_offsets=sorted(delta)))
    assert targets["indy"].keys() == targets["built"].keys() == set(TREES_CALLS.values())

    callees = {}
    for name in TREES_CALLS.values():
        entry = [targets[label][name] for label in ("indy", "built")]
        left, right = [target_body(obj, address) for obj, address in zip((indy, built), entry)]
        assert [(i.address - entry[0], i.size) for i in left] == [(i.address - entry[1], i.size) for i in right]
        internal_calls = []
        for a, b in zip(left, right):
            if a.mnemonic == "call":
                assert name == "gen_codes"
                for label, obj, insn in (("indy", indy, a), ("built", built, b)):
                    assert direct_call(insn, code_segment(obj)) == targets[label]["bi_reverse"]
                assert b.mnemonic == a.mnemonic and bytes(a.bytes[:a.imm_offset]) == bytes(b.bytes[:b.imm_offset])
                internal_calls.append(a.address - entry[0])
            else:
                assert a.bytes == b.bytes
        assert len(internal_calls) == (1 if name == "gen_codes" else 0)
        callees[name] = dict(indy_entry=entry[0], built_entry=entry[1],
                             body_size=sum(i.size for i in left), calls_to_bi_reverse=internal_calls)
    return dict(prefix_size=sum(i.size for i in prefix(indy, "@_tr_init")),
                prefix_differences=prefix_deltas, callees=callees)


def compile_units(compiler, source, flags, mode, modules):
    subprocess.run([str(compiler / "Bin/bcc32.exe"), *flags, "-I" + str(compiler / "Include"), mode,
                    *(name + ".c" for name in modules)], cwd=source, timeout=60, check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zlib_archive", type=Path)
    parser.add_argument("bc50_archive", type=Path)
    parser.add_argument("indy_archive", type=Path)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    assert sha(args.zlib_archive.read_bytes()) == ARCHIVE_SHA
    assert sha(args.indy_archive.read_bytes()) == INDY_ZIP_SHA
    with zipfile.ZipFile(args.indy_archive) as bundle:
        assert bundle.comment.decode("ascii") == INDY_COMMIT
        indy = {}
        for name in MODULES:
            (entry,) = (p for p in bundle.namelist() if p.endswith("/Indy 9/" + name.upper() + ".OBJ"))
            indy[name] = Object(bundle.read(entry))

    with tempfile.TemporaryDirectory(prefix="c3-zlib-calls-") as folder:
        root = Path(folder)
        compiler = root / "bc50"
        extract_tools(args.bc50_archive, compiler)
        prepare_archive(args.zlib_archive, root)
        hashes = adapt(root)
        compile_units(compiler, root, OV_FLAGS, "-c", MODULES)
        actual = {name: Object((root / (name + ".obj")).read_bytes()) for name in MODULES}
        compile_units(compiler, root, OV_FLAGS, "-S", ("trees",))
        huft = compare_huft(indy["inftrees"], actual["inftrees"])
        trees = compare_trees(indy["trees"], actual["trees"], (root / "trees.asm").read_text(encoding="latin1"))
        extra_flags = (*OV_FLAGS, "-Oe")
        compile_units(compiler, root, extra_flags, "-c", ("inftrees",))
        extra = Object((root / "inftrees.obj").read_bytes())
        extra_code = prefix(extra, "@inflate_trees_bits")
        extra_result = dict(flags=list(extra_flags), frame=frame_size(extra_code),
                            same_instruction_bytes=([i.bytes for i in extra_code]
                                                    == [i.bytes for i in prefix(actual["inftrees"], "@inflate_trees_bits")]))

    report = dict(flags=list(OV_FLAGS), edited_source_sha256=hashes, zlib_archive_sha256=ARCHIVE_SHA,
                  bc50_archive_sha256=BC50_ARCHIVE_SHA, indy_archive_sha256=INDY_ZIP_SHA,
                  compiler_sha256=COMPILER_SHA, huft_build=huft, trees=trees, register_allocation_probe=extra_result)
    path = EXP / "huft-calls-comparison.json"
    if args.record:
        write(path, report)
    assert read(path) == report
    print(huft["changed_bytes"], trees["callees"], extra_result)


if __name__ == "__main__":
    main()
