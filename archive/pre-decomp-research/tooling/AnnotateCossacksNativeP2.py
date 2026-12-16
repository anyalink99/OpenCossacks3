# -*- coding: utf-8 -*-
# Pass 2: walk XREFs to each DWS signature-string and find the function pointer.
#
# Delphi DWS registration pattern (Delphi register calling convention):
#     MOV ECX, <code_addr>        ; arg2 = pointer to function body
#     MOV EDX, <signature_addr>   ; arg1 = pointer to pascal signature string
#     MOV EAX, EBX                ; self
#     CALL [ESI + 0x30]           ; virtual Register(sig, code_ptr)
#
# For each XREF to a signature string we look at the previous instruction
# (MOV ECX, imm32) and extract the code address. Then we rename that address.
#
# @category Cossacks
# @runtime Jython

import json
import os
import traceback
from ghidra.program.model.symbol import SourceType
from ghidra.program.model.listing import CodeUnit

RESEARCH_ROOT = os.environ.get(
    "COSSACKS_RESEARCH_ROOT",
    os.path.dirname(os.path.dirname(os.path.abspath(sourceFile.getAbsolutePath())))
    if "sourceFile" in globals()
    else os.getcwd(),
)
JSON_PATH = os.environ.get(
    "COSSACKS_SIGS_JSON",
    os.path.join(RESEARCH_ROOT, "derived", "dws_native_signatures.json"),
)


def to_addr(va_str):
    return toAddr(va_str)


def get_imm_address(inst, op_idx):
    """Extract an absolute address from an MOV-immediate operand, if any."""
    # First try operand references (Ghidra usually types these as data refs)
    refs = inst.getOperandReferences(op_idx)
    if refs:
        for r in refs:
            return r.getToAddress()
    # Fall back to raw scalar
    sc = inst.getScalar(op_idx)
    if sc is not None:
        return toAddr(sc.getValue())
    return None


def main():
    with open(JSON_PATH, "rb") as f:
        data = json.loads(f.read().decode("utf-8"))
    sigs = data["signatures"]
    print("Loaded {} signatures".format(len(sigs)))

    refmgr = currentProgram.getReferenceManager()
    listing = currentProgram.getListing()
    fm = currentProgram.getFunctionManager()
    symtab = currentProgram.getSymbolTable()
    mem = currentProgram.getMemory()

    counters = {
        "no_xref_to_sig": 0,
        "xref_not_in_code": 0,
        "no_previous_instr": 0,
        "prev_not_mov_ecx": 0,
        "no_code_addr_extracted": 0,
        "code_addr_not_in_mem": 0,
        "renamed_existing_func": 0,
        "created_new_func": 0,
        "labeled_only": 0,
        "errors": 0,
    }
    samples_bad = []

    monitor.initialize(len(sigs))
    for sig in sigs:
        if monitor.isCancelled():
            break
        monitor.incrementProgress(1)
        name = str(sig["name"])
        try:
            sig_addr = to_addr(sig["rva"])
        except:
            counters["errors"] += 1
            continue

        # All XREFs pointing TO this signature string.
        refs = list(refmgr.getReferencesTo(sig_addr))
        if not refs:
            counters["no_xref_to_sig"] += 1
            continue

        resolved = False
        for ref in refs:
            from_addr = ref.getFromAddress()
            mov_edx = listing.getInstructionAt(from_addr)
            if mov_edx is None:
                counters["xref_not_in_code"] += 1
                continue

            prev = mov_edx.getPrevious()
            if prev is None:
                counters["no_previous_instr"] += 1
                continue

            # Expect: MOV ECX, imm32
            if prev.getMnemonicString() != "MOV":
                counters["prev_not_mov_ecx"] += 1
                if len(samples_bad) < 5:
                    samples_bad.append((name, str(from_addr), str(prev)))
                continue
            op0 = prev.getOpObjects(0)
            if not op0 or str(op0[0]) != "ECX":
                counters["prev_not_mov_ecx"] += 1
                if len(samples_bad) < 5:
                    samples_bad.append((name, str(from_addr), str(prev)))
                continue

            code_addr = get_imm_address(prev, 1)
            if code_addr is None:
                counters["no_code_addr_extracted"] += 1
                continue
            if not mem.contains(code_addr):
                counters["code_addr_not_in_mem"] += 1
                continue

            # Found code address. Rename / create function.
            try:
                func = fm.getFunctionAt(code_addr)
                if func is None:
                    func = fm.getFunctionContaining(code_addr)
                    if func is not None and func.getEntryPoint().equals(code_addr):
                        func.setName(name, SourceType.USER_DEFINED)
                        counters["renamed_existing_func"] += 1
                    elif func is None:
                        # try create
                        inst = listing.getInstructionAt(code_addr)
                        if inst is None:
                            try:
                                disassemble(code_addr)
                            except:
                                pass
                        new_func = createFunction(code_addr, name)
                        if new_func is not None:
                            counters["created_new_func"] += 1
                        else:
                            symtab.createLabel(code_addr, name, SourceType.USER_DEFINED)
                            counters["labeled_only"] += 1
                    else:
                        # code_addr inside another function's body -- label
                        symtab.createLabel(code_addr, name, SourceType.USER_DEFINED)
                        counters["labeled_only"] += 1
                else:
                    func.setName(name, SourceType.USER_DEFINED)
                    counters["renamed_existing_func"] += 1

                # Attach pascal signature as plate comment at code addr
                raw = sig.get("raw", "")
                if raw:
                    try:
                        listing.setComment(code_addr, CodeUnit.PLATE_COMMENT,
                                           "DWS-native: " + str(raw).strip())
                    except:
                        pass

                resolved = True
                break  # one XREF resolved is enough

            except Exception as e:
                counters["errors"] += 1
                if len(samples_bad) < 5:
                    samples_bad.append((name, str(code_addr), str(e)))

        if not resolved and counters.get("renamed_existing_func", 0) == 0:
            pass  # already counted in failure categories above

    print("=" * 60)
    total = sum(counters.values())
    for k in ("renamed_existing_func",
              "created_new_func",
              "labeled_only",
              "no_xref_to_sig",
              "xref_not_in_code",
              "no_previous_instr",
              "prev_not_mov_ecx",
              "no_code_addr_extracted",
              "code_addr_not_in_mem",
              "errors"):
        print("  {:30s} {}".format(k, counters[k]))
    print("-" * 60)
    print("  {:30s} {}".format("SUM (sanity check)", total))
    print("  {:30s} {}".format("named (renamed+created+labeled)",
                               counters["renamed_existing_func"]
                               + counters["created_new_func"]
                               + counters["labeled_only"]))
    if samples_bad:
        print()
        print("Samples of unexpected patterns (first 5):")
        for n, a, s in samples_bad:
            print("  {} @ {} :: {}".format(n, a, s))


main()
