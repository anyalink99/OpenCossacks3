"""Test whether BCC32 loop induction variables explain Indy's fixed-tree frame."""

import argparse
import json
from pathlib import Path
import subprocess
import tempfile
import zipfile

from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_REG_EAX, X86_REG_EBP, X86_REG_ESP

from compare_bc50_source import BC50_ARCHIVE_SHA, COMPILER_SHA, adapt, extract_tools
from compare_borland_objects import INDY_COMMIT, INDY_ZIP_SHA
from compare_c_source import prepare_archive
from compare_core import ARCHIVE_SHA
from compare_core_omf import FLAGS, CS_ARCH_X86, CS_MODE_32, Cs, Object, compare
from verify import EXP, read, sha, write


MODULES = ("inftrees", "trees")
SYMBOL = "@inflate_trees_fixed"


def frame_details(obj):
    number, start = obj.symbols[SYMBOL]
    segment = obj.segments[number]
    _, limit = obj.spans(number)[SYMBOL]
    data = bytes(segment.data[i] for i in range(start, limit))
    decoder = Cs(CS_ARCH_X86, CS_MODE_32)
    decoder.detail = True
    body = list(decoder.disasm(data, start))
    assert sum(insn.size for insn in body) == len(data)
    while body[-1].mnemonic == "nop":
        body.pop()
    assert body[-1].mnemonic == "ret"
    end = body[-1].address + body[-1].size
    assert [insn.mnemonic for insn in body[:2]] == ["push", "mov"]
    reserve = body[2]
    assert reserve.mnemonic == "add" and reserve.operands[0].reg == X86_REG_ESP
    frame = -reserve.operands[1].imm & 0xffffffff
    assert frame < 0x10000
    pointer_steps = {}
    array_bases = []
    eax_array_base = None
    calls = {}
    for insn in body:
        operands = insn.operands
        if not operands:
            continue
        first = operands[0]
        if insn.mnemonic == "add" and first.type == X86_OP_MEM and first.mem.base == X86_REG_EBP:
            if first.mem.index == 0 and operands[1].type == X86_OP_IMM and operands[1].imm == 4:
                pointer_steps[first.mem.disp] = insn.address - start
        if insn.mnemonic == "lea" and first.reg == X86_REG_EAX:
            mem = operands[1].mem
            if mem.base == X86_REG_EBP and mem.index == 0 and mem.disp < -0x400:
                eax_array_base = mem.disp
        if insn.mnemonic == "call" and first.type == X86_OP_IMM:
            field = insn.address + insn.imm_offset
            assert insn.imm_size == 4 and field not in segment.fixups and eax_array_base is not None
            calls[field - start] = first.imm
            array_bases.append(eax_array_base)
            eax_array_base = None
    assert len(calls) == 2 and set(calls.values()) == {0}

    fixups = {field - start: (fix["segment_relative"], obj.frame(fix), obj.target(fix))
              for field, fix in segment.fixups.items() if start <= field < end}
    (callback_field,) = (field for field, fix in fixups.items() if fix[-1][:2] == ("section offset", segment.name))
    callback = fixups[callback_field][-1][2]
    assert 0 < callback < start
    (install,) = (insn for insn in body if insn.address <= start + callback_field < insn.address + insn.size)
    assert install.mnemonic == "mov" and install.operands[0].mem.base == X86_REG_EBP
    # z.zalloc receives the local falloc function. Both huft_build calls target
    # the start of this module's code segment, where huft_build is defined.
    callback_data = bytes(segment.data[i] for i in range(callback, start))
    callback_code = list(decoder.disasm(callback_data, callback))
    assert sum(insn.size for insn in callback_code) == len(callback_data)
    while callback_code[-1].mnemonic == "nop":
        callback_code.pop()
    assert callback_code[-1].mnemonic == "ret"
    callback_end = callback_code[-1].address + callback_code[-1].size
    callback_info = dict(start=callback, end=callback_end, sha256=sha(callback_data[:callback_end - callback]),
                         fixups={field - callback: (fix["segment_relative"], obj.frame(fix), obj.target(fix))
                                 for field, fix in segment.fixups.items() if callback <= field < callback_end})

    return dict(frame_bytes=frame, array_displacements=array_bases, pointer_step_sites=pointer_steps,
                body=data[:end - start].hex(), trailing_nops=limit - end, huft_build_calls=calls,
                falloc_field=callback_field, falloc=callback_info, fixups=fixups)


def compare_fixed(indy, built):
    left, right = bytes.fromhex(indy["body"]), bytes.fromhex(built["body"])
    if len(left) != len(right):
        return dict(indy_body_size=len(left), built_body_size=len(right), match=False)
    calls_match = indy["huft_build_calls"] == built["huft_build_calls"]
    callback = indy["falloc_field"]
    callback_match = (
        callback == built["falloc_field"]
        and indy["fixups"][callback][:-1] == built["fixups"][callback][:-1]
        and indy["falloc"]["sha256"] == built["falloc"]["sha256"]
        and indy["falloc"]["fixups"] == built["falloc"]["fixups"]
    )
    other_fixups_match = {i: v for i, v in indy["fixups"].items() if i != callback} == {
        i: v for i, v in built["fixups"].items() if i != built["falloc_field"]
    }
    fields = list(indy["huft_build_calls"]) if calls_match else []
    if callback_match:
        fields.append(callback)
    changed = [i for i, (a, b) in enumerate(zip(left, right)) if a != b]
    residual = [i for i in changed if not any(field <= i < field + 4 for field in fields)]
    return dict(indy_body_size=len(left), built_body_size=len(right), changed_byte_offsets=changed,
                residual_byte_offsets=residual, match=calls_match and callback_match and other_fixups_match and not residual)


def module_summary(indy, built):
    code = compare(indy, built)["segments"]["_TEXT"]
    prefix = code["spans"]["<section start>"]
    examples = {}
    if prefix["indy"][1] == prefix["built"][1]:
        for label, obj in (("indy", indy), ("built", built)):
            segment = next(s for s in obj.segments[1:] if s.name == "_TEXT")
            raw = bytes(segment.data[i] for i in range(prefix[label][1]))
            decoder = Cs(CS_ARCH_X86, CS_MODE_32)
            examples[label] = [[a, m, p] for a, size, m, p in decoder.disasm_lite(raw, 0)
                               if any(a <= byte < a + size for byte in prefix["first_other_deltas"])]
    return dict(indy_size=code["indy_size"], built_size=code["built_size"],
                leading_span_examples=examples,
                spans={name: {key: span[key] for key in ("indy", "built", "result", "other_delta_bytes",
                                                        "first_other_deltas")}
                       for name, span in code["spans"].items()})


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
        for module in MODULES:
            (entry,) = (name for name in bundle.namelist() if name.endswith("/Indy 9/" + module.upper() + ".OBJ"))
            indy[module] = Object(bundle.read(entry))

    variants = {}
    expected = frame_details(indy["inftrees"])
    with tempfile.TemporaryDirectory(prefix="c3-zlib-fixed-stack-") as directory:
        root = Path(directory)
        compiler = root / "bc50"
        extract_tools(args.bc50_archive, compiler)
        for label, extra in (("nearest", ()), ("induction", ("-Ov",))):
            folder = root / label
            folder.mkdir()
            prepare_archive(args.zlib_archive, folder)
            source_hashes = adapt(folder)
            flags = (*FLAGS, *extra)
            subprocess.run([str(compiler / "Bin/bcc32.exe"), *flags, "-I" + str(compiler / "Include"), "-c",
                            *(name + ".c" for name in MODULES)], cwd=folder, timeout=60, check=True)
            actual = {name: Object((folder / (name + ".obj")).read_bytes()) for name in MODULES}
            fixed = frame_details(actual["inftrees"])
            variants[label] = dict(flags=flags, adapted_source_sha256=source_hashes,
                                   source_sha256={name: sha((folder / (name + ".c")).read_bytes()) for name in MODULES},
                                   fixed_tree=fixed, comparison=compare_fixed(expected, fixed),
                                   modules={name: module_summary(indy[name], actual[name]) for name in MODULES})

    assert variants["nearest"]["source_sha256"] == variants["induction"]["source_sha256"]
    assert variants["nearest"]["adapted_source_sha256"] == variants["induction"]["adapted_source_sha256"]
    report = dict(indy_fixed_tree=expected, variants=variants,
                  zlib_archive_sha256=ARCHIVE_SHA, bc50_archive_sha256=BC50_ARCHIVE_SHA,
                  indy_archive_sha256=INDY_ZIP_SHA, compiler_sha256=COMPILER_SHA)
    for label, variant in variants.items():
        print(label, variant["fixed_tree"]["frame_bytes"], variant["comparison"], flush=True)
    path = EXP / "fixed-stack-comparison.json"
    serializable = json.loads(json.dumps(report))
    if args.record:
        write(path, serializable)
    assert read(path) == serializable


if __name__ == "__main__":
    main()
