"""Fresh Pascal/MAP/CFG/link proof for game routines written from shape templates.

Each unit holds one `sub_<VA>` body (a plain routine, or a method of a borrowed class
view whose fields sit at the native offsets) plus `dep_<VA>` stubs that stand for native
call targets (plain routines, static methods of the view, or a parent constructor). RTL calls bind by their unique IDR name (`system.@LStrAsg`), and the
finally runtime by its pinned address. Every body is compiled fresh and proved by the
strict `prove_body` and exact replay; a template is only a way to write the source.

Round 30: a variable of another unit is declared in a companion unit GC<key> and read through
an imported-data cell ({$G+}); `cell_bindings` binds the compiled cell to the native cell.
Round 31: x87 constants; `float_bindings` binds a compiled Single/Double/Extended constant to the
native constant of the same instruction when both sit in a code section with identical bytes.
"""
import importlib.util, json, re, shutil, sys, tempfile
from pathlib import Path
if sys.flags.optimize:
    raise RuntimeError('Enabled assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
spec = importlib.util.spec_from_file_location('_game_template347_base65', D / 'experiments/script-object-api-65/build.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from address_link import LinkFailure, image_bytes, sha, decode, replay_link, relocation_types
from graph_link import code_symbols
import d7_frames_bounds_v3 as frames
import d7_large_bounds as LARGE
import d7_cmc_bounds as CMC
import d7_btr_bounds as BTR
import d7_literal_objects
import d7_typeinfo_objects_v3 as d7_typeinfo_objects

# rules wave 2026-11-30 (tools/d7_lifter/rules_wave.py): the owner-approved rule modules, each SHA-pinned on its bases
import d7_basm_condjump_bounds as CONDJ
import d7_basm_seh_bounds as SEH
import d7_opcodes_bounds as OPB
import d7_opcodes_frames as OPF
import d7_plain_imm_bounds as PLAIN
import d7_plain_imm_align_pad as ALIGNPAD
import d7_basm_condjump_data as IDATA
import d7_basm_inline_data_loop as IDATALOOP
import d7_basm_indirect_link as BASMIND
import d7_basm_indirect_condjump as BASMINDC
import d7_tls_link as TLS
import d7_tls_inline_data as TLSDATA
import d7_opcodes_except as EXOPC
import d7_opcodes_case as CASEOPC
import d7_except_combo as EXCOMBO
import d7_except_combo_jmp as EXCOMBOJ
import d7_data_refs
# rules wave 2 (RULES2, tools/d7_lifter/rules_wave.py): binders and link profiles, each SHA-pinned on its bases
import d7_vmt_anyreg as VANY
import d7_array_low_bound as ALOW
import d7_initwidestrings as IWS
import d7_except_spans as XSPANS
import d7_dep_span_extent as SEXT
import d7_basm_indirect_call as BASMICALL
import d7_basm_indirect_dead as BASMDEAD
import d7_basm_indirect_ladder as BASMLADDER
import d7_except_opcodes_v2 as EXOPC2
import d7_frames_cmc as FCMC
# rules wave 3 (RULES3, tools/d7_lifter/rules_wave.py), each SHA-pinned on its bases
import d7_except_dead_unlink as EXDEADU
import d7_dead_statement as DEADST
import d7_basm_label_entry as LABEL
# rules wave 4 (RULES4, tools/d7_lifter/rules_wave.py), each SHA-pinned on its bases
import d7_basm_dead_end_ret as DEADRET
import d7_basm_indirect_dead_end_ret as BIDERET
import d7_ret_tail as RETTAIL
# NEST (wave 8): typed handler class cells (tools/d7_lifter/rules_wave.py NEST_EDITS)
import d7_catch_class as CATCH
# program carrier (wave 10 PROG, tools/d7_lifter/rules_wave.py PROG_EDITS), SHA-pinned on address_link
import d7_program_block as PROG
import d7_except_cfg as XCFG1, d7_except_cfg_v2 as XCFG2, d7_except_cfg_v3 as XCFG3
import d7_except_link_v2, d7_except_link_v3, d7_except_link_v4, d7_except_procvar_link, d7_except_dead_tail_link
sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
import vcl_res
UNIT = 'pascal-game-template-bodies-347-20261123'
MODULE = 'game-template-bodies-347-20261123'
ENTRY, IMAGE = 'cossacks.dpr', 'cossacks.exe'  # PROG: a program carrier
FINALLY = 0x404D1C
ENC = lambda v: (json.dumps(v, indent=2, sort_keys=True) + '\n').encode()
read = lambda name: json.loads((EXP / name).read_bytes())


def link_proof(q):
    if q.get('receipt'):
        return q['receipt']
    return dict(schema=1, native_va=q['va'], **{k: q[k] for k in ['compiled_va', 'size', 'compiled_sha256', 'native_sha256',
                                                                   'instruction_sizes', 'patches', 'compiled_finally_handlers']})


def idr_names():
    names = {}
    text = (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1')
    for offset, label, address in re.findall(r'^\s*0001:([0-9a-f]+)\s+(\S+)_([0-9a-f]{8})\s*$', text, re.I | re.M):
        va = int(address, 16)
        if int(offset, 16) + 0x401000 == va:
            names.setdefault(label.casefold(), set()).add(va)
    return names


def _bounded_core(pe, at, upper, handler):
    """Ordinary bounds; Delphi constructor frames (pop fs:[0]) use the frame-aware profile."""
    try:
        code, shape = base.bound(pe, at, upper, handler)
        return code, shape, 'ordinary'
    except Exception as error:
        if any(k in str(error) for k in LARGE.ERRORS):
            # over the frozen walk's resource limits, or a movsb record-copy tail: the same frozen proof, larger limits
            try:
                code, shape = LARGE.bounded(pe, at, upper, handler)
                return code, shape, LARGE.PROFILE
            except Exception as again:
                if not any(k in str(again) for k in CMC.ERRORS):
                    raise
            # `cmc` (Boolean->ByteBool compare): the same bounds with cmc admitted; `btr` (Exclude) as well
            try:
                code, shape = CMC.bounded(pe, at, upper, handler)
                return code, shape, CMC.PROFILE
            except Exception as third:
                if not any(k in str(third) for k in BTR.ERRORS):
                    raise
            code, shape = BTR.bounded(pe, at, upper, handler)
            return code, shape, BTR.PROFILE
        if not any(k in str(error) for k in ('segment', 'seh', 'frame', 'unreachable', 'indirect_jump_or_call', 'unique_unlink')):
            raise
    code, _, shape = frames.bounded(pe, at, upper, (handler,))
    return code, shape, frames.PROFILE



import d7_basm_bounds as BASM


def _bounded_basm(pe, at, upper, handler):
    try:
        return _bounded_core(pe, at, upper, handler)
    except Exception as error:
        # rules wave: bt/bts/btr, movsb/movsw, int3, fnclex, SSE logic in a frame-aware body (d7-frames-opcodes-v1)
        if 'graph_instruction_not_supported' in str(error):
            try:
                code, _, shape = OPF.bounded(pe, at, upper, (handler,))
                return code, shape, OPF.PROFILE
            except Exception as again:
                # rules wave 2: `cmc` in a frame-aware body (d7-frames-cmc-v1); else the frames-opcodes refusal
                if not any(k in str(again) for k in FCMC.ERRORS):
                    raise
                try:
                    code, _, shape = FCMC.bounded(pe, at, upper, (handler,))
                except Exception:
                    raise again
                return code, shape, FCMC.PROFILE
        # rules wave: explicit fs: SEH-chain/TIB accesses of a BASM body (d7-basm-seh-bounds-v1); else the frame walk's refusal
        if 'unrecognized_segment' in str(error):
            try:
                code, shape = SEH.bounded(pe, at, upper, handler)
            except Exception:
                raise error
            return code, shape, SEH.PROFILE
        if not any(k in str(error) for k in ('opcode', 'external_jump', 'unregistered_segment')):
            raise
    try:
        code, shape = BASM.bounded(pe, at, upper, handler)
        return code, shape, BASM.PROFILE
    except Exception as error:
        # rules wave: a BASM conditional jump into another routine's entry (d7-basm-condjump-bounds-v1)
        if any(k in str(error) for k in CONDJ.ERRORS):
            code, shape = CONDJ.bounded(pe, at, upper, handler)
            return code, shape, CONDJ.PROFILE
        # rules wave: int3 and the other d7_opcodes instructions in an ordinary body (d7-basm-opcodes-v1)
        if 'opcode' in str(error):
            code, shape = OPB.bounded(pe, at, upper, handler)
            return code, shape, OPB.PROFILE
        if not any(k in str(error) for k in ('unregistered_segment',) + SEH.ERRORS):
            raise
    # rules wave: a movsb/movsw record copy in a constructor or finally frame (d7-frames-opcodes-v1), else explicit fs:
    # accesses of a BASM body (d7-basm-seh-bounds-v1)
    try:
        code, _, shape = OPF.bounded(pe, at, upper, (handler,))
        return code, shape, OPF.PROFILE
    except Exception as again:
        try:
            code, shape = SEH.bounded(pe, at, upper, handler)
        except Exception:
            raise again
        return code, shape, SEH.PROFILE


def bounded(pe, at, upper, handler):
    try:
        return _bounded_basm(pe, at, upper, handler)
    except Exception as error:
        # rules wave: plain image-range constants / loop* (d7-plain-imm-*-bounds-v1), alignment filler between BASM chunks
        # (d7-basm-align-pad-v1); a rule that does not close the body leaves the walks' own refusal
        if any(k in str(error) for k in PLAIN.ERRORS):
            try:
                code, profile, shape = PLAIN.bounded_any(pe, at, upper, handler)
            except Exception:
                raise error
            return code, shape, profile
        if any(k in str(error) for k in ALIGNPAD.ERRORS):
            try:
                code, shape = ALIGNPAD.bounded(pe, at, upper, handler)
            except Exception:
                # rules wave 3: an unreachable statement right after a loop back edge (d7-dead-statement-v1); a rule that
                # does not close the body leaves the walks' own refusal
                try:
                    code, shape = DEADST.bounded(pe, at, upper, handler)
                except Exception:
                    raise error
                return code, shape, DEADST.PROFILE
            return code, shape, ALIGNPAD.PROFILE
        # rules wave 2: the `cmc` walk refusing a call through a procedure variable (`call dword ptr [abs]`, which only
        # the frame-aware walk admits): the frame-aware walk with `cmc` (d7-frames-cmc-v1), for a body that has a cmc
        if 'indirect_jump_or_call' in str(error):
            try:
                code, _, shape = FCMC.bounded(pe, at, upper, (handler,))
                assert any(bytes(i.bytes) == FCMC.CMC for i in decode(code, at))
            except Exception:
                raise error
            return code, shape, FCMC.PROFILE
        raise


# rules wave: the plain-imm walk on one side may meet the accepted walk of the same family on the other
PLAIN_FAMILY = {PLAIN.PROFILE: ('ordinary', LARGE.PROFILE, CMC.PROFILE, BTR.PROFILE), PLAIN.FRAMES_PROFILE: (frames.PROFILE,),
                PLAIN.BASM_PROFILE: (BASM.PROFILE,)}
RULES_BOUNDS = (CONDJ.PROFILE, SEH.PROFILE, OPB.PROFILE, OPF.PROFILE, ALIGNPAD.PROFILE, FCMC.PROFILE,
                DEADST.PROFILE) + PLAIN.PROFILES  # the last: rules wave 3


def rules_bounds(nprofile, cprofile):
    """The row's bounds profile: both walks the same, or a plain-imm walk and the walk of its family."""
    if nprofile == cprofile:
        return cprofile
    for one, other in ((nprofile, cprofile), (cprofile, nprofile)):
        if one in PLAIN_FAMILY and other in PLAIN_FAMILY[one]:
            return one
    raise AssertionError(('bounds profiles differ', nprofile, cprofile))


def rules_view(b, shape):
    """The binding helpers decode instructions: a view with the bytes no walked instruction covers (table cells, inline
    data, padding) as nops; the proofs run on the real bytes and compare every byte."""
    keep = bytearray(len(b))
    for o, s in shape['instructions']:
        keep[o:o + s] = b'\x01' * s
    return bytes(x if keep[i] else 0x90 for i, x in enumerate(b))


# rules wave: dedicated link profiles of the selection (`profile`) and the module that proves and replays each
RULES_LINK = {L.PROFILE: L for L in (IDATA, IDATALOOP, TLSDATA, BASMIND, BASMINDC, CASEOPC, EXOPC, EXCOMBO, EXCOMBOJ)}
RULES_LINK[TLS.EXCEPT_PROFILE] = TLS
RULES_LINK.update({L.PROFILE: L for L in (BASMICALL, BASMDEAD, BASMLADDER, EXOPC2)})  # rules wave 2
RULES_LINK[EXDEADU.PROFILE] = EXDEADU  # rules wave 3: the exception branch of the rules link profiles
RULES_LINK[LABEL.PROFILE] = LABEL  # rules wave 3: BASM bodies with an in-body label immediate
RULES_LINK[DEADRET.PROFILE] = DEADRET  # rules wave 4: dead end-RET after a BASM tail jmp/ret
RULES_LINK[BIDERET.PROFILE] = BIDERET  # rules wave 4: dead end-RET after a final computed jmp
EXCOMBO_RT = {'raise_except': ('System.@RaiseExcept', 0x404D54), 'class_create': ('System.@ClassCreate', 0x4048EC),
              'after_construction': ('System.@AfterConstruction', 0x404944)}

def literal_bindings(c, at, code, n, va, raw, bindings, crel, nrel):
    """Bind a compiled AnsiString literal operand to the native literal in the same field, only when
    both literal records (refcount -1, length, characters, #0) are byte-identical."""
    bound = {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        nt, ct = int.from_bytes(raw[off:off + 4], 'little'), int.from_bytes(code[off:off + 4], 'little')
        try:
            if image_bytes(n, nt - 8, 4) != bytes([255, 255, 255, 255]):
                continue
            size = int.from_bytes(image_bytes(n, nt - 4, 4), 'little')
            if not 0 < size < 4096 or image_bytes(n, nt - 8, size + 9) != image_bytes(c, ct - 8, size + 9):
                continue
        except Exception:
            continue
        assert bindings.setdefault(ct, nt) == nt
        bound[ct] = nt
    return bound


def pchar_bindings(c, at, code, n, va, raw, bindings, crel, nrel):
    """PChar literals after the body: same distance past the body end in both images, identical bytes up to and
    including the #0 terminator (round rule add_pchar_rule)."""
    bound = {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        nt, ct = int.from_bytes(raw[off:off + 4], 'little'), int.from_bytes(code[off:off + 4], 'little')
        dn, dc = nt - (va + len(raw)), ct - (at + len(code))
        if not (0 <= dn < 4096 and dn == dc):
            continue
        try:
            nb, cb = image_bytes(n, nt, 256), image_bytes(c, ct, 256)
        except Exception:
            continue
        end = nb.find(bytes(1))
        if end <= 0 or nb[:end + 1] != cb[:end + 1]:
            continue
        assert bindings.setdefault(ct, nt) == nt
        bound[ct] = nt
    return bound


def cell_bindings(c, at, code, n, va, raw, bindings, crel, nrel, variables):
    """Imported-data cells ({$G+}): bind a compiled cell operand to the native cell operand in the
    same field, only when both cells are relocated DATA dwords and their relocated values are a
    variable pair bound from targets.json (compiled GC<key>.dep_V -> native V)."""
    def data(pe, a):
        s = pe.get_section_by_rva(a - pe.OPTIONAL_HEADER.ImageBase)
        return s is not None and s.Name.rstrip(bytes(1)) == b'DATA'
    bound = {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        nt, ct = int.from_bytes(raw[off:off + 4], 'little'), int.from_bytes(code[off:off + 4], 'little')
        if not (data(n, nt) and data(c, ct) and nt in nrel and ct in crel):
            continue
        nv, cv = (int.from_bytes(image_bytes(pe, a, 4), 'little') for pe, a in ((n, nt), (c, ct)))
        if cv in variables and variables[cv] == nv:
            assert bindings.setdefault(ct, nt) == nt
            assert bound.setdefault(ct, (nt, cv, nv)) == (nt, cv, nv)
    return bound


def float_bindings(c, at, code, n, va, raw, bindings):
    """Bind the memory operand of a compiled x87 instruction to the native operand of the same
    instruction (same mnemonic and operand width), only when both addresses lie in an executable
    section and hold identical 4/8/10 bytes: a floating-point constant emitted after the body."""
    widths = {'dword': 4, 'qword': 8, 'xword': 10, 'tbyte': 10}
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != b.mnemonic or not a.mnemonic.startswith('f'):
            continue
        ma = re.fullmatch(r'(dword|qword|xword|tbyte) ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.fullmatch(r'(dword|qword|xword|tbyte) ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1]:
            continue
        ct, nt, w = int(ma[2], 16), int(mb[2], 16), widths[ma[1]]
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        if cs is None or ns is None or not cs.Characteristics & 0x20000000 or not ns.Characteristics & 0x20000000:
            continue
        if image_bytes(c, ct, w) != image_bytes(n, nt, w):
            continue
        assert bindings.setdefault(ct, nt) == nt
        assert bound.setdefault(ct, (nt, w)) == (nt, w)
    return bound


def vmt_bindings(c, at, code, n, va, raw, bindings):
    """`X is T`: bind a compiled `mov r, [slot]` operand to the native operand of the same
    instruction only when both slots lie in an executable section and hold their own address + 76
    (the VMT self-pointer), and the compiled class is named TC<native slot> (ShortString at VMT - 44)."""
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != 'mov' or b.mnemonic != 'mov':
            continue
        ma = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1]:
            continue
        ct, nt = int(ma[2], 16), int(mb[2], 16)
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        if cs is None or ns is None or not cs.Characteristics & 0x20000000 or not ns.Characteristics & 0x20000000:
            continue
        if int.from_bytes(image_bytes(c, ct, 4), 'little') != ct + 76 or int.from_bytes(image_bytes(n, nt, 4), 'little') != nt + 76:
            continue
        name_at = int.from_bytes(image_bytes(c, ct + 76 - 44, 4), 'little')
        name = image_bytes(c, name_at + 1, image_bytes(c, name_at, 1)[0])
        if name != b'TC%08X' % nt:
            continue
        assert bindings.setdefault(ct, nt) == nt
        assert bound.setdefault(ct, (nt, name.decode())) == (nt, name.decode())
    return bound


def typeinfo_bindings(c, at, code, n, va, raw, bindings):
    """TypeInfo(AnsiString) cells (see module docstring): `mov r, [cell]` pairs whose cells both lie
    in an executable section, hold their own address + 4 and precede the record 0Ah, 06h 'String'."""
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != 'mov' or b.mnemonic != 'mov':
            continue
        ma = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1]:
            continue
        ct, nt = int(ma[2], 16), int(mb[2], 16)
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        if cs is None or ns is None or not cs.Characteristics & 0x20000000 or not ns.Characteristics & 0x20000000:
            continue
        if any(int.from_bytes(image_bytes(pe, x, 4), 'little') != x + 4 or image_bytes(pe, x + 4, 8) != bytes([10, 6]) + b'String'
               for pe, x in ((c, ct), (n, nt))):
            continue
        assert bindings.setdefault(ct, nt) == nt
        bound[ct] = nt
    return bound


def tconst_bindings(c, at, code, n, va, raw, bindings):
    """Typed constants in the native code section (see module docstring)."""
    width = {'dword': 4, 'word': 2, 'byte': 1}
    bound = {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic != b.mnemonic or a.mnemonic.startswith('f'):
            continue
        ma = re.search(r'(dword|word|byte) ptr \[(0x[0-9a-f]+)\]', a.op_str)
        mb = re.search(r'(dword|word|byte) ptr \[(0x[0-9a-f]+)\]', b.op_str)
        if not ma or not mb or ma[1] != mb[1] or a.op_str.replace(ma[2], 'A') != b.op_str.replace(mb[2], 'A'):
            continue
        ct, nt = int(ma[2], 16), int(mb[2], 16)
        if ct in bindings:
            continue
        ns = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
        cs = c.get_section_by_rva(ct - c.OPTIONAL_HEADER.ImageBase)
        if ns is None or cs is None or not ns.Characteristics & 0x20000000 or cs.Characteristics & 0x80:
            continue
        w = width[ma[1]]
        try:
            # As probe.py: a compiled operand in the unbacked (zero-fill) tail of a section is a
            # variable, not a typed constant; leave it to the other bindings and the full body proof.
            if image_bytes(c, ct, w) != image_bytes(n, nt, w):
                continue
        except LinkFailure:
            continue
        bindings[ct] = nt
        bound[ct] = (nt, w)
    return bound


def handler_tail(n, va, entry_end, end, index):
    """The checked tail between a fixed-index entry's end and the row's end (see module docstring)."""
    ins = list(decode(image_bytes(n, entry_end, end - entry_end), entry_end))
    assert sum(i.size for i in ins) == end - entry_end, 'tail decode'
    assert len(ins) >= 3 and ins[0].mnemonic == 'jmp' and int(ins[0].op_str, 16) == FINALLY, 'tail HandleFinally'
    assert ins[1].mnemonic == 'jmp' and va <= int(ins[1].op_str, 16) < entry_end, 'tail finally jump'
    if not (all(i.mnemonic in ('pop', 'mov') for i in ins[2:-1]) and ins[-1].mnemonic == 'ret'):
        # TRYCONT: code after the try statement (see module docstring)
        cont = ins[2].address
        entry = list(decode(image_bytes(n, va, entry_end - va), va))
        assert sum(i.size for i in entry) == entry_end - va, 'entry decode'
        assert any(i.mnemonic == 'push' and i.op_str == hex(cont) for i in entry), 'tail continuation not pushed by the entry'
        assert ins[-1].mnemonic == 'ret', 'tail ret'
        for i in ins[2:]:
            if i.mnemonic == 'call' and i.op_str.startswith('dword ptr [e') and '*' not in i.op_str and 'fs:' not in i.op_str:
                continue  # dynamic call through a register (virtual method): returns to its successor
            if i.mnemonic.startswith('j') or i.mnemonic == 'call':
                assert i.op_str.startswith('0x'), 'tail indirect transfer'
                t = int(i.op_str, 16)
                assert i.mnemonic == 'call' or t == FINALLY or va <= t < end, 'tail jump outside the row'
    assert not any(entry_end <= int(k) < end for k in index['ranges']), 'tail overlaps an index entry'
    return [dict(start=va, end=end)]


def rules2_tail(n, va, entry_end, end, index):
    """Rules wave 2 (d7-ctor-tail-v1): the checked HandleFinally tail of handler_tail, or else a constructor tail. A
    constructor tail is accepted only when the native body opens with the constructor prologue `test dl, dl; je; add esp,
    -10h; call <@ClassCreate 004048EC>` within its first 64 bytes, the tail [entry_end, end) decodes exactly, contains
    `call <@AfterConstruction 00404944>` immediately followed by `pop dword ptr fs:[0]` (64 8F 05 00000000) and
    `add esp, 0Ch`, ends with `ret`, has no indirect jump and no jump outside [va, end), and no fixed-index entry starts or
    lies in it. The bounds walk of the whole extent must then close exactly at `end` and the strict proof covers every
    byte (as for every row)."""
    try:
        return handler_tail(n, va, entry_end, end, index)
    except AssertionError as error:
        if 'tail HandleFinally' not in str(error):
            raise
    head = list(decode(image_bytes(n, va, min(64, entry_end - va)), va)) if entry_end - va >= 1 else []
    prologue = any(a.mnemonic == 'test' and a.op_str == 'dl, dl' and b.mnemonic == 'je' and c.mnemonic == 'add' and
                   c.op_str == 'esp, -0x10' and d.mnemonic == 'call' and d.op_str == hex(0x4048EC)
                   for a, b, c, d in zip(head, head[1:], head[2:], head[3:]))
    assert prologue, 'ctor tail: no constructor prologue'
    ins = list(decode(image_bytes(n, entry_end, end - entry_end), entry_end))
    assert sum(i.size for i in ins) == end - entry_end, 'ctor tail decode'
    assert ins and ins[-1].mnemonic == 'ret', 'ctor tail ret'
    assert any(a.mnemonic == 'call' and a.op_str == hex(0x404944) and bytes(b.bytes) == bytes.fromhex('648f0500000000') and
               c.mnemonic == 'add' and c.op_str == 'esp, 0xc' for a, b, c in zip(ins, ins[1:], ins[2:])), 'ctor tail epilogue'
    for i in ins:
        if i.mnemonic.startswith('j'):
            assert i.op_str.startswith('0x') and va <= int(i.op_str, 16) < end, 'ctor tail jump outside the row'
    assert not any(entry_end <= int(k) < end or any(x['start'] < end and entry_end < x['end'] for x in r['chunks'])
                   for k, r in index['ranges'].items() if int(k) != va), 'ctor tail overlaps an index entry'
    return [dict(start=va, end=end)]


def rules4_tail(n, va, entry_end, end, index):
    """Rules wave 4 (d7-ret-tail-v1): a tail that is exactly one `ret`/`ret n` is the routine's own final RET past its
    single-chunk index entry (RETTAIL.ret_tail checks it, see decomp/toolchain/c3/d7_ret_tail.py); every other tail is
    rules2_tail's (checked HandleFinally tail, then constructor tail)."""
    if RETTAIL.tail_instruction(n, entry_end, end) is not None:
        chunks = RETTAIL.ret_tail(n, va, entry_end, end, index)
        RET_TAIL_ROWS.append(va)
        return chunks
    return rules2_tail(n, va, entry_end, end, index)


RET_TAIL_ROWS = []  # rules wave 4: rows extended over their own final RET (report `ret_tail_rows`)


import d7_except_link as EXCEPT
import d7_case_link as CASE
# rules wave 2: rows of every accepted exception link profile take the exception branch with their own module
EXCEPT_LINKS = {L.PROFILE: L for L in (EXCEPT, d7_except_link_v2, d7_except_link_v3, d7_except_link_v4, d7_except_procvar_link,
                                       d7_except_dead_tail_link)}
EXCEPT_NATIVE = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C, 'exit_finally': 0x404E00}
EXCEPT_NAMES = {'finally': 'System.@HandleFinally', 'any': 'System.@HandleAnyException', 'typed': 'System.@HandleOnException',
                'done': 'System.@DoneExcept', 'raise': 'System.@RaiseAgain', 'exit_finally': 'System.@TryFinallyExit'}


def handler_gaps(n, va, chunks, index):
    """The checked finally handlers between the chunks of one index entry (see module docstring)."""
    end = chunks[-1]['end']
    owned = [(c['start'], c['end']) for k, r in index['ranges'].items() if int(k) != va for c in r['chunks']]
    for a, b in zip(chunks, chunks[1:]):
        lo, hi = a['end'], b['start']
        assert lo < hi, 'chunk order'
        ins = list(decode(image_bytes(n, lo, hi - lo), lo))
        # handler pair first; code after it (the statements after the try/finally block) belongs to the row and is
        # owned by the strict proof of the contiguous extent below
        assert sum(i.size for i in ins) == hi - lo and len(ins) >= 2, 'gap decode'
        assert ins[0].mnemonic == 'jmp' and int(ins[0].op_str, 16) == FINALLY, 'gap HandleFinally'
        assert ins[1].mnemonic == 'jmp' and va <= int(ins[1].op_str, 16) < end, 'gap finally jump'
        assert not any(x < hi and lo < y for x, y in owned), 'gap owned by another index entry'
    return [dict(start=va, end=end)], sum(c['end'] - c['start'] for c in chunks)


def counter_binding(c, at, code, n, va, raw, bindings, symbol):
    """Unit Finalization bodies only: bind the compiled unit init counter of `inc dword ptr [X]`
    to the native counter of the same instruction when the native target lies in a data section."""
    unit, _, name = symbol.rpartition('.')
    if name != 'Finalization' and name != unit:
        return {}
    for a, b in zip(decode(code, at), decode(raw, va)):
        if a.mnemonic == b.mnemonic and a.mnemonic in ('inc', 'sub') and a.op_str.startswith('dword ptr [0x') and b.op_str.startswith('dword ptr [0x'):
            ct, nt = (int(re.search(r'\[(0x[0-9a-f]+)\]', i.op_str)[1], 16) for i in (a, b))
            section = n.get_section_by_rva(nt - n.OPTIONAL_HEADER.ImageBase)
            if section is not None and not section.Characteristics & 0x20000000:
                assert bindings.setdefault(ct, nt) == nt
                return {ct: nt}
            return {}
    return {}


def run():
    n, index, m, pins = base.base.p.inputs()
    cfg = vcl_res.with_res(base.settings(m))
    cfg.update(source_directory=UNIT, entry_point=ENTRY, output_image=IMAGE)
    archive = ROOT / '.local/game-template-bodies-347'
    archive.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archive))
    shutil.copytree(D / 'recovered' / UNIT, out / UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.base.carrier_compile.compile_carrier(out, cfg)
    text = (out / UNIT / 'build/cossacks.map').read_text()
    entries = base.base.b.b.b.map_entries(text, c)
    sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
    from dep_spans import dep_spans
    spans = dep_spans(entries)  # interior fields of dep_ globals (typed_symbol_span)
    names = {}
    ambiguous = set()
    for q in entries:
        if names.setdefault(q['symbol'], q['address']) != q['address']:
            ambiguous.add(q['symbol'])  # stock overloads (e.g. SysUtils.IntToStr linked by Variants)
    overloaded = {k: sorted({q['address'] for q in entries if q['symbol'] == k}) for k in ambiguous}
    for k in ambiguous:
        names.pop(k)
    handler = names['System.@HandleFinally']
    bindings = {handler: FINALLY}
    sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
    import rtl_identity
    ids = rtl_identity.apply(idr_names())  # checked revision of the frozen IDR System helper names
    runtime = {}
    for q in entries:
        s = q['symbol']
        if q['segment'] == 1 and (s.startswith('@') or s.startswith('System.')):
            vas = ids.get(('system.' + s if s.startswith('@') else s).casefold(), set())
            if len(vas) == 1:
                bindings.setdefault(q['address'], next(iter(vas)))
                runtime[s] = next(iter(vas))
    targets = read('targets.json')['targets']
    # a declared stub the linker eliminated (an overload no call resolves to) has no address to
    # bind; every native target a patch uses must still be bound (checked below)
    eliminated = sorted(k for k in targets if k not in names)
    targets = {k: v for k, v in targets.items() if k in names}
    for k, v in targets.items():
        assert bindings.setdefault(names[k], v) == v, k
    import overloads
    stock = ('SysUtils.', 'Classes.', 'Windows.', 'Math.', 'Variants.', 'Graphics.', 'Controls.', 'Forms.', 'StdCtrls.')
    for q in entries:
        s = q['symbol']
        if q['segment'] == 1 and s.startswith(stock) and s in names:
            vas = ids.get(s.casefold(), set())
            if len(vas) == 1:
                bindings.setdefault(q['address'], next(iter(vas)))
                runtime[s] = next(iter(vas))  # a declared native dependency, like the System helpers
    for k, v in read('targets.json')['targets'].items():
        if k in overloaded:
            hit = overloads.pick(c, n, entries, overloaded[k], v)
            assert hit is not None, ('overload not resolved by body', k, [hex(a) for a in overloaded[k]], hex(v))
            assert bindings.setdefault(hit, v) == v, k
            runtime[k] = v
    rows = []
    crel, nrel = set(relocation_types(c)), set(relocation_types(n))
    literals, counters, cells, floats, vmts, typeinfos, tconsts, objects, tiobjects = {}, {}, {}, {}, {}, {}, {}, {}, {}
    pchars = {}  # PChar literals after the body (add_pchar_rule)
    variables = {names[k]: v for k, v in targets.items() if k.split('.')[0].startswith('GC')}
    # rules wave 2026-11-30 (tools/d7_lifter/rules_wave.py): data refs, threadvar identities, the shared binder set
    dlayout, drefs = d7_data_refs.Layout(text, c), {}
    catches, catch_rows = {}, []  # NEST: d7-catch-class-v1
    progs, progpchars = {}, {}  # PROG: program InitTable operands, post-body PChar literals up to the end of CODE
    def catch_bind(at, code, va, raw, crt, nrt):
        found = CATCH.bindings(c, at, len(code), n, va, len(raw), bindings, (XCFG3, XCFG2, XCFG1), (crt, nrt))
        catches.update(found)
        if found:
            catch_rows.append((at, len(code), va, len(raw), dict(crt), dict(nrt), found))
    unit_text = lambda q: (out / UNIT / (q['unit'] + '.pas')).read_text(encoding='latin-1')
    declared = TLS.declared_threadvars({p.stem: p.read_text(encoding='latin-1') for p in sorted((out / UNIT).glob('*.pas'))},
                                       read('targets.json')['targets'])
    tls = {}
    if declared:
        gettls = names[TLS.GETTLS_SYMBOL]
        TLS.gettls_identity(c, gettls, n, ids)
        assert bindings.setdefault(gettls, TLS.GETTLS_NATIVE) == TLS.GETTLS_NATIVE
        runtime[TLS.GETTLS_SYMBOL] = TLS.GETTLS_NATIVE
        tls = TLS.bind_threadvars(c, text, n, declared, [gettls])

    def rules_bind(at, vcode, va, vraw, q, objects_too=True):
        literals.update(literal_bindings(c, at, vcode, n, va, vraw, bindings, crel, nrel))
        pchars.update(pchar_bindings(c, at, vcode, n, va, vraw, bindings, crel, nrel))
        cells.update(cell_bindings(c, at, vcode, n, va, vraw, bindings, crel, nrel, variables))
        floats.update(float_bindings(c, at, vcode, n, va, vraw, bindings))
        vmts.update(vmt_bindings(c, at, vcode, n, va, vraw, bindings))
        typeinfos.update(typeinfo_bindings(c, at, vcode, n, va, vraw, bindings))
        tconsts.update(tconst_bindings(c, at, vcode, n, va, vraw, bindings))
        if objects_too:
            objects.update(d7_literal_objects.bindings(c, at, vcode, n, va, vraw, bindings, nrel))
            tiobjects.update(d7_typeinfo_objects.bindings(c, at, vcode, n, va, vraw, bindings, nrel))
        found = d7_data_refs.bindings(c, at, vcode, n, va, vraw, bindings, dlayout, q['unit'])
        drefs.update(found)
        return found

    # rules wave 2: binders after d7-data-refs-v1 on every paired extent, each record replayed after the proofs
    r2, r2replay = {}, []
    alow_extents = ALOW.extents(entries)
    iws_symbol = names.get(IWS.SYMBOL)

    def rules2_bind(at, vcode, va, vraw, item, exceptional=False):
        got = {VANY.PROFILE: VANY.bindings(c, at, vcode, n, va, vraw, bindings),
               ALOW.PROFILE: ALOW.bindings(c, at, vcode, n, va, vraw, bindings, alow_extents),
               IWS.PROFILE: IWS.bindings(c, at, vcode, n, va, vraw, bindings, iws_symbol),
               SEXT.PROFILE: SEXT.bindings(c, at, vcode, n, va, vraw, bindings, alow_extents)}
        if exceptional:
            # the exception profiles take no spans parameter: typed dep_ spans as bindings; unit initialization counters
            got[XSPANS.PROFILE] = XSPANS.bindings(c, at, vcode, n, va, vraw, bindings, spans)
            counters.update(counter_binding(c, at, vcode, n, va, vraw, bindings, item['symbol']))
        for profile, records in got.items():
            for k, v in records.items():
                target = v[0] if isinstance(v, tuple) else v['native_va']
                r2[k] = dict(native_va=target, binding_profile=profile, row=va,
                             kind=('class_ref_' + v[1]) if isinstance(v, tuple) else v['kind'])
        if any(got.values()):
            r2replay.append((at, vcode, va, vraw, got))
        return got
    for item in read('selection.json'):
        va, at = item['va'], names[item['symbol']]
        symbols = code_symbols(text, c, item['unit'], allow_methods=True)
        indexed = str(va) in index['ranges']
        chunks = index['ranges'][str(va)]['chunks'] if indexed else [dict(start=va, end=va + item['size'])]
        assert chunks[0]['start'] == va
        if item.get('profile') == PROG.PROFILE:
            # PROG (wave 10): the program block (d7-program-block-v1); no fixed-index entry may touch its extent, the
            # native program Finalization is a fixed-index entry closing exactly at the InitTable (checked by the proof)
            end = va + item['size']
            assert not indexed and not any(x['start'] < end and va < x['end'] for r in index['ranges'].values()
                                           for x in r['chunks']), 'program block overlaps an index entry'
            nfin = int(item['native_finalization'], 16)
            assert [x['start'] for x in index['ranges'][str(nfin)]['chunks']] == [nfin], 'native program Finalization'
            P = PROG.map_program(text, Path(ENTRY).stem, c)
            assert at == P['main'], 'program block symbol is not the entry point'
            raw = PROG.bounded(n, va, end, PROG.HALT0, {FINALLY})
            code = PROG.bounded(c, at, P['contribution'][1], names['System.@Halt0'], {handler})
            assert len(raw) == item['size'] and len(code) == len(raw)
            rules_bind(at, code, va, raw, item)
            rules2_bind(at, code, va, raw, item)
            tail = PROG.tail_pchar_bindings(c, at, code, n, va, raw, bindings)
            rc = PROG.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY],
                            compiled_halt0=names['System.@Halt0'], compiled_initexe=names['SysInit.@InitExe'],
                            compiled_finalization=P['finalization'], native_finalization=nfin, tail_pchars=tail)
            progs[rc['program']['init_table']['compiled']] = rc['program']['init_table']['native']
            progpchars.update({x['compiled']: x['native'] for x in rc['program']['tail_pchars']})
            receipt = dict(schema=1, cfg_profile=PROG.PROFILE, compiled_va=at, native_va=va, size=len(code),
                           compiled_sha256=sha(code), native_sha256=sha(raw), instruction_sizes=[i.size for i in decode(code, at)],
                           compiled_finally_handlers=[handler], patches=rc['patches'], program=rc['program'])
            assert PROG.replay(code, at, c, va, json.loads(json.dumps(receipt))) == raw
            q = dict(name=item['symbol'].split('.')[-1], symbol=item['symbol'], map_symbol=item['symbol'], va=va, compiled_va=at,
                     size=len(code), indexed_bytes=0, outside_index_bytes=len(raw), code=code.hex(), native=raw.hex(),
                     patches=rc['patches'], receipt=receipt, status='full_pascal_exact', compiled_sha256=sha(code),
                     native_sha256=sha(raw), instruction_sizes=receipt['instruction_sizes'],
                     native_chunks=[dict(start=va, end=end)], idr_name=item['idr_name'], bounds=PROG.PROFILE)
            rows.append(q)
            continue
        if item.get('profile') in RULES_LINK:
            # rules wave 2026-11-30: a dedicated link profile proves the whole extent; the row owns its index entry and
            # its index-merge-v1 entries wholly inside the extent, every other index entry lies outside it
            L = RULES_LINK[item['profile']]
            end = va + item['size']
            covered = {va, *item.get('merges', [])}
            owned = [(x['start'], x['end']) for k, r in index['ranges'].items() if int(k) not in covered for x in r['chunks']]
            assert not any(x < end and va < y for x, y in owned), 'rules row overlaps another index entry'
            mine = [x for k in sorted(covered) if str(k) in index['ranges'] for x in index['ranges'][str(k)]['chunks']]
            assert all(va <= x['start'] and x['end'] <= end for x in mine), 'rules row ends inside its own index entry'
            in_index = sum(x['end'] - x['start'] for x in mine)
            cend = symbols[at]['upper_bound'] if at in symbols else at + item['size']
            if L in (IDATA, IDATALOOP, TLSDATA):
                # BASM inline data: each image walked by the profile (code, data runs, relocated cells)
                raw, nshape = L.bounded(n, va, end, FINALLY)
                code, cshape = L.bounded(c, at, cend, handler)
                assert len(raw) == item['size'] and len(code) == len(raw)
                vcode, vraw = rules_view(code, cshape), rules_view(raw, nshape)
                found = rules_bind(at, vcode, va, vraw, item)
                rules2_bind(at, vcode, va, vraw, item)  # rules wave 2
                if L is TLSDATA:
                    receipt = L.prove(code, at, c, raw, va, n, bindings, tls, spans=spans, finally_handlers=[FINALLY])
                else:
                    receipt = L.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
                sizes = receipt['instruction_sizes']
            elif L is BIDERET:
                # rules wave 4: the BASM indirect walk with the dead end-RET after a final computed jmp as the row's last
                # byte (d7-basm-indirect-dead-end-ret-v1); the same steps as the BASM indirect branch below
                chandlers = [k for k, v in bindings.items() if v == FINALLY]
                code, cshape0, cins, _ = L.bounded(c, at, cend, chandlers)
                raw, nshape0, _, _ = L.bounded(n, va, end, [FINALLY])
                assert len(raw) == item['size'] and len(code) == len(raw) and nshape0['dead_ret'] == cshape0['dead_ret']
                vcode, vraw = rules_view(code, cshape0), rules_view(raw, nshape0)
                found = rules_bind(at, vcode, va, vraw, item)
                rules2_bind(at, vcode, va, vraw, item)
                patches, cshape, _ = L.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
                used_handlers = [h for h in chandlers if any(i.mnemonic in ('jmp', 'call') and i.op_str == hex(h) for i in cins)]
                receipt = dict(schema=1, cfg_profile=L.PROFILE, compiled_va=at, native_va=va, size=len(code),
                               compiled_sha256=sha(code), native_sha256=sha(raw), compiled_finally_handlers=used_handlers,
                               compiled_case_shape=cshape, patches=patches)
                sizes = [i.size for i in cins]
            elif L in (BASMIND, BASMINDC, CASEOPC, BASMICALL, BASMDEAD, BASMLADDER):
                # BASM jump tables / computed jumps, and guarded case tables with the d7_opcodes instructions
                chandlers = [k for k, v in bindings.items() if v == FINALLY]
                code, cshape0, cins, _ = L.bounded(c, at, min(cend, at + item['size']) if L is BASMLADDER else cend, chandlers)
                raw, nshape0, _, _ = L.bounded(n, va, end, [FINALLY])
                assert len(raw) == item['size'] and len(code) == len(raw)
                vcode, vraw = rules_view(code, cshape0), rules_view(raw, nshape0)
                found = rules_bind(at, vcode, va, vraw, item)
                rules2_bind(at, vcode, va, vraw, item)  # rules wave 2
                patches, cshape, _ = L.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
                used_handlers = [h for h in chandlers if any(i.mnemonic in ('jmp', 'call') and i.op_str == hex(h) for i in cins)]
                receipt = dict(schema=1, cfg_profile=L.PROFILE, compiled_va=at, native_va=va, size=len(code),
                               compiled_sha256=sha(code), native_sha256=sha(raw), compiled_finally_handlers=used_handlers,
                               compiled_case_shape=cshape, patches=patches)
                sizes = [i.size for i in cins]
            elif L is DEADRET:
                # rules wave 4: the BASM bounds walk with the assembler's dead end-RET after a tail jmp/ret as the row's
                # last byte (d7-basm-dead-end-ret-v1): the same RET in both bodies, the closed CFG without it
                raw, nshape0 = DEADRET.bounded(n, va, end, FINALLY)
                code, cshape0 = DEADRET.bounded(c, at, cend, handler)
                assert len(raw) == item['size'] and len(code) == len(raw) and nshape0['dead_ret'] == cshape0['dead_ret']
                vcode, vraw = code, raw
                found = rules_bind(at, code, va, raw, item)
                rules2_bind(at, code, va, raw, item)
                patches = DEADRET.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
                receipt = dict(schema=1, cfg_profile=L.PROFILE, native_va=va, compiled_va=at, size=len(code),
                               compiled_sha256=sha(code), native_sha256=sha(raw),
                               instruction_sizes=[i.size for i in decode(code, at)], patches=patches,
                               compiled_finally_handlers=[k for k, v in bindings.items() if v == FINALLY])
                sizes = receipt['instruction_sizes']
            elif L is LABEL:
                # rules wave 3: a BASM body with an in-body asm label used as an immediate (its exception descriptor),
                # walked with the label as an entry on both images (d7-basm-label-entry-v1)
                raw, nshape0 = LABEL.bounded(n, va, end, FINALLY, LABEL.EXCEPT_RUNTIMES)
                code, cshape0 = LABEL.bounded(c, at, cend, handler, LABEL.compiled_except_handlers(bindings))
                assert len(raw) == item['size'] and len(code) == len(raw) and nshape0['labels'] == cshape0['labels']
                vcode, vraw = code, raw
                found = rules_bind(at, code, va, raw, item)
                rules2_bind(at, code, va, raw, item)
                patches = LABEL.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY],
                                      source=unit_text(item), routine=item['symbol'][len(item['unit']) + 1:],
                                      compiled_finally=handler)
                receipt = dict(schema=1, cfg_profile=L.PROFILE, native_va=va, compiled_va=at, size=len(code),
                               compiled_sha256=sha(code), native_sha256=sha(raw),
                               instruction_sizes=[i.size for i in decode(code, at)], patches=patches,
                               compiled_finally_handlers=[k for k, v in bindings.items() if v == FINALLY],
                               compiled_except_handlers=LABEL.compiled_except_handlers(bindings, code, at))
                sizes = receipt['instruction_sizes']
            else:
                # exception frames: d7_opcodes_except, the combo constructs, threadvars in exception frames
                raw, code = image_bytes(n, va, item['size']), image_bytes(c, at, item['size'])
                crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}
                nrt = dict(EXCEPT_NATIVE)
                if L in (EXCOMBO, EXCOMBOJ):
                    for k, (s, v) in EXCOMBO_RT.items():
                        if s in names:
                            crt[k], nrt[k] = names[s], v
                for k, v in crt.items():
                    assert bindings.setdefault(v, nrt[k]) == nrt[k], k
                if L in (EXCOMBO, EXCOMBOJ):
                    vcode = rules_view(code, L.bounded(c, at, at + len(code), crt)[1])
                    vraw = rules_view(raw, L.bounded(n, va, va + len(raw), nrt)[1])
                    found = rules_bind(at, vcode, va, vraw, item)
                else:
                    vcode, vraw = code, raw
                    found = rules_bind(at, code, va, raw, item)
                rules2_bind(at, vcode, va, vraw, item, exceptional=True)  # rules wave 2
                catch_bind(at, code, va, raw, crt, nrt)  # NEST: d7-catch-class-v1
                if L is TLS:
                    receipt = TLS.prove_except(code, at, c, raw, va, n, bindings, tls, compiled_runtimes=crt, native_runtimes=nrt)
                else:
                    receipt = L.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, native_runtimes=nrt)
                sizes = receipt['instruction_sizes']
            receipt = json.loads(json.dumps(receipt))
            assert receipt['cfg_profile'] == item['profile']
            assert L.replay(code, at, c, va, receipt) == raw
            if found:
                d7_data_refs.replay(c, at, vcode, n, va, vraw, bindings, dlayout, item['unit'], found)
            q = dict(name=item['symbol'].split('.')[-1], symbol=item['symbol'], map_symbol=item['symbol'], va=va, compiled_va=at,
                     size=len(code), indexed_bytes=in_index, outside_index_bytes=len(raw) - in_index, code=code.hex(), native=raw.hex(),
                     patches=receipt['patches'], receipt=receipt, status='full_pascal_exact', compiled_sha256=sha(code),
                     native_sha256=sha(raw), instruction_sizes=sizes, native_chunks=[dict(start=va, end=end)],
                     idr_name=item['idr_name'], bounds=item['profile'])
            rows.append(q)
            continue
        if item.get('profile') == CASE.PROFILE:
            # guarded dense case tables: the accepted d7_case_link profile walks the CFG and owns the code and every
            # table cell of the whole extent; gaps between index chunks must belong to no other index entry
            end = va + item['size']
            assert not indexed or chunks[-1]['end'] <= end
            owned = [(x['start'], x['end']) for k, r in index['ranges'].items() if int(k) != va for x in r['chunks']]
            assert not any(x < end and va < y for x, y in owned), 'case row overlaps another index entry'
            in_index = sum(x['end'] - x['start'] for x in chunks) if indexed else 0
            chandlers = [k for k, v in bindings.items() if v == FINALLY]
            code, cshape0, cins, _ = CASE.bounded(c, at, symbols[at]['upper_bound'] if at in symbols else at + item['size'], chandlers)
            raw, nshape0, _, _ = CASE.bounded(n, va, end, [FINALLY])
            assert len(raw) == item['size'] and len(code) == len(raw)
            # the binding helpers decode instructions: give them views with table cells and gaps as nops (the proof
            # below runs on the real bytes and compares every table cell)
            def view(b, shape):
                keep = bytearray(len(b))
                for o, s in shape['instructions']:
                    keep[o:o + s] = b'' * s
                return bytes(x if keep[i] else 0x90 for i, x in enumerate(b))
            vcode, vraw = view(code, cshape0), view(raw, nshape0)
            literals.update(literal_bindings(c, at, vcode, n, va, vraw, bindings, crel, nrel))
            pchars.update(pchar_bindings(c, at, vcode, n, va, vraw, bindings, crel, nrel))
            cells.update(cell_bindings(c, at, vcode, n, va, vraw, bindings, crel, nrel, variables))
            floats.update(float_bindings(c, at, vcode, n, va, vraw, bindings))
            vmts.update(vmt_bindings(c, at, vcode, n, va, vraw, bindings))
            typeinfos.update(typeinfo_bindings(c, at, vcode, n, va, vraw, bindings))
            tconsts.update(tconst_bindings(c, at, vcode, n, va, vraw, bindings))
            objects.update(d7_literal_objects.bindings(c, at, vcode, n, va, vraw, bindings, nrel))
            tiobjects.update(d7_typeinfo_objects.bindings(c, at, vcode, n, va, vraw, bindings, nrel))
            drefs.update(d7_data_refs.bindings(c, at, vcode, n, va, vraw, bindings, dlayout, item['unit']))  # rules wave
            rules2_bind(at, vcode, va, vraw, item)  # rules wave 2
            patches, cshape, _ = CASE.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
            used_handlers = [h for h in chandlers if any(i.mnemonic in ('jmp', 'call') and i.op_str == hex(h) for i in cins)]
            receipt = dict(schema=1, cfg_profile=CASE.PROFILE, compiled_va=at, native_va=va, size=len(code),
                           compiled_sha256=sha(code), native_sha256=sha(raw), compiled_finally_handlers=used_handlers,
                           compiled_case_shape=cshape, patches=patches)
            assert CASE.replay(code, at, c, va, receipt) == raw
            q = dict(name=item['symbol'].split('.')[-1], symbol=item['symbol'], map_symbol=item['symbol'], va=va, compiled_va=at,
                     size=len(code), indexed_bytes=in_index, outside_index_bytes=len(raw) - in_index, code=code.hex(), native=raw.hex(),
                     patches=patches, receipt=receipt, status='full_pascal_exact', compiled_sha256=sha(code),
                     native_sha256=sha(raw), instruction_sizes=[i.size for i in cins],
                     native_chunks=[dict(start=va, end=end)], idr_name=item['idr_name'], bounds=CASE.PROFILE)
            rows.append(q)
            continue
        if item.get('profile') in EXCEPT_LINKS:
            EXL = EXCEPT_LINKS[item['profile']]  # rules wave 2
            # the strict exception profile proves the whole extent, handlers included; the gaps
            # between index chunks must still belong to no other index entry
            end = va + item['size']
            assert not indexed or chunks[-1]['end'] <= end  # the exception profile proves the whole extent
            owned = [(x['start'], x['end']) for k, r in index['ranges'].items() if int(k) != va for x in r['chunks']]
            assert not any(x < end and va < y for x, y in owned), 'except row overlaps another index entry'
            in_index = sum(x['end'] - x['start'] for x in chunks) if indexed else 0
            raw, code = image_bytes(n, va, item['size']), image_bytes(c, at, item['size'])
            literals.update(literal_bindings(c, at, code, n, va, raw, bindings, crel, nrel))
            pchars.update(pchar_bindings(c, at, code, n, va, raw, bindings, crel, nrel))
            cells.update(cell_bindings(c, at, code, n, va, raw, bindings, crel, nrel, variables))
            floats.update(float_bindings(c, at, code, n, va, raw, bindings))
            vmts.update(vmt_bindings(c, at, code, n, va, raw, bindings))
            typeinfos.update(typeinfo_bindings(c, at, code, n, va, raw, bindings))
            tconsts.update(tconst_bindings(c, at, code, n, va, raw, bindings))
            # rules wave: the literal/TypeInfo object binders and d7-data-refs-v1, as probe.py binds an exception body
            objects.update(d7_literal_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
            tiobjects.update(d7_typeinfo_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])
            drefs.update(found)
            rules2_bind(at, code, va, raw, item, exceptional=True)  # rules wave 2
            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}
            catch_bind(at, code, va, raw, crt, EXCEPT_NATIVE)  # NEST: d7-catch-class-v1
            receipt = EXL.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, native_runtimes=EXCEPT_NATIVE)
            assert EXL.replay(code, at, c, va, receipt) == raw
            if found:
                d7_data_refs.replay(c, at, code, n, va, raw, bindings, dlayout, item['unit'], found)
            q = dict(name=item['symbol'].split('.')[-1], symbol=item['symbol'], map_symbol=item['symbol'], va=va, compiled_va=at,
                     size=len(code), indexed_bytes=in_index, outside_index_bytes=len(raw) - in_index, code=code.hex(), native=raw.hex(),
                     patches=receipt['patches'], receipt=receipt, status='full_pascal_exact', compiled_sha256=sha(code),
                     native_sha256=sha(raw), instruction_sizes=receipt['instruction_sizes'], native_chunks=[dict(start=va, end=end)],
                     idr_name=item['idr_name'], bounds=EXL.PROFILE)
            rows.append(q)
            continue
        if item.get('profile') in (ALIGNPAD.PROFILE, DEADST.PROFILE) and len(chunks) > 1 and not item.get('merges'):
            # rules wave: BASM code chunks separated by alignment filler; d7-basm-align-pad-v1 proves every filler byte
            end = va + item['size']
            assert indexed and chunks[-1]['end'] <= end, 'align-pad row ends inside its index entry'
            assert not any(x['start'] < end and va < x['end'] for k, r in index['ranges'].items() if int(k) != va
                           for x in r['chunks']), 'align-pad row overlaps another index entry'
            entry_end = va + sum(x['end'] - x['start'] for x in chunks)
            chunks = [dict(start=va, end=end)]
        elif len(chunks) > 1:
            # the row may run past the last chunk over a checked finally tail (handler_tail after handler_gaps)
            last, tail_end = chunks[-1]['end'], va + item['size']
            assert indexed and last <= tail_end
            chunks, in_index = handler_gaps(n, va, chunks, index)
            if tail_end > last:
                handler_tail(n, va, last, tail_end, index)
                chunks = [dict(start=va, end=tail_end)]
            entry_end = va + in_index  # indexed byte count below
        else:
            entry_end = chunks[0]['end']
            if indexed and va + item['size'] != entry_end:
                chunks = rules4_tail(n, va, entry_end, va + item['size'], index)  # rules waves 2/4: ctor tails, own RET
        raw, ng, nprofile = bounded(n, va, chunks[0]['end'], FINALLY)
        code, cg, cprofile = bounded(c, at, symbols[at]['upper_bound'] if at in symbols else at + item['size'], handler)
        assert len(raw) == chunks[0]['end'] - va
        cprofile = rules_bounds(nprofile, cprofile)  # rules wave: the same bounds profile (plain-imm: the same family)
        assert item.get('profile') not in RULES_BOUNDS or item['profile'] == cprofile, (item.get('profile'), cprofile)
        if len(code) == len(raw):
            literals.update(literal_bindings(c, at, code, n, va, raw, bindings, crel, nrel))
            pchars.update(pchar_bindings(c, at, code, n, va, raw, bindings, crel, nrel))
            counters.update(counter_binding(c, at, code, n, va, raw, bindings, item['symbol']))
            cells.update(cell_bindings(c, at, code, n, va, raw, bindings, crel, nrel, variables))
            floats.update(float_bindings(c, at, code, n, va, raw, bindings))
            vmts.update(vmt_bindings(c, at, code, n, va, raw, bindings))
            typeinfos.update(typeinfo_bindings(c, at, code, n, va, raw, bindings))
            tconsts.update(tconst_bindings(c, at, code, n, va, raw, bindings))
            objects.update(d7_literal_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
            tiobjects.update(d7_typeinfo_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])  # rules wave
            drefs.update(found)
            rules2_bind(at, code, va, raw, item)  # rules wave 2
        else:
            found = {}
        receipt = None
        if item.get('profile') == TLS.PROFILE:
            # rules wave: threadvar accesses, the TLS displacements bound through the carrier witness
            receipt = json.loads(json.dumps(TLS.prove(code, at, c, raw, va, n, bindings, tls, spans=spans, finally_handlers=[FINALLY])))
            patches = receipt['patches']
        elif cprofile == ALIGNPAD.PROFILE:
            patches = ALIGNPAD.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY],
                                     source=unit_text(item), routine=item['symbol'].split('.', 1)[1])
        elif cprofile == DEADST.PROFILE:
            # rules wave 3: the same dead runs in both bodies, then the strict proof with the CFG without them
            patches = DEADST.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
        elif cprofile in PLAIN.PROFILES:
            patches = PLAIN.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
        elif cprofile == SEH.PROFILE:
            patches = SEH.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY],
                                source=unit_text(item), routine=item['symbol'][len(item['unit']) + 1:])
        else:
            patches = base.base.p.prove_body(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
        q = dict(name=item['symbol'].split('.')[-1], symbol=item['symbol'], map_symbol=item['symbol'], va=va, compiled_va=at,
                 size=len(code), indexed_bytes=entry_end - va if indexed else 0, outside_index_bytes=len(raw) - (entry_end - va) if indexed else len(raw), code=code.hex(), native=raw.hex(),
                 graph=cg, native_graph=ng, patches=patches, status='full_pascal_exact', compiled_sha256=sha(code),
                 native_sha256=sha(raw), instruction_sizes=[i.size for i in decode(code, at)], compiled_finally_handlers=[handler] if any(i.mnemonic in ('jmp', 'call') and i.op_str == hex(handler) for i in decode(code, at)) else [],
                 native_chunks=chunks, idr_name=item['idr_name'], bounds=cprofile)
        if receipt is not None:
            q['receipt'] = receipt
        elif cprofile == ALIGNPAD.PROFILE:
            q['receipt'] = dict(link_proof(q), cfg_profile=ALIGNPAD.PROFILE)
        elif cprofile == DEADST.PROFILE:
            q['receipt'] = dict(link_proof(q), cfg_profile=DEADST.PROFILE)  # rules wave 3
        if item.get('profile') == TLS.PROFILE:
            assert TLS.replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw
        elif cprofile == DEADST.PROFILE:
            assert DEADST.replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw  # rules wave 3
        elif cprofile == ALIGNPAD.PROFILE:
            assert ALIGNPAD.replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw
        elif cprofile in PLAIN.PROFILES or cprofile == SEH.PROFILE:
            assert (SEH if cprofile == SEH.PROFILE else PLAIN).replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw
        else:
            assert replay_link(code, at, c, va, link_proof(q)) == raw
        if found:
            d7_data_refs.replay(c, at, code, n, va, raw, bindings, dlayout, item['unit'], found)
        rows.append(q)
    # rules wave 2: every binder record re-derived from the images
    for at, vcode, va, vraw, got in r2replay:
        VANY.replay(c, at, vcode, n, va, vraw, bindings, got[VANY.PROFILE])
        ALOW.replay(c, at, vcode, n, va, vraw, bindings, alow_extents, got[ALOW.PROFILE])
        IWS.replay(c, at, vcode, n, va, vraw, bindings, iws_symbol, got[IWS.PROFILE])
        SEXT.replay(c, at, vcode, n, va, vraw, bindings, alow_extents, got[SEXT.PROFILE])
        if XSPANS.PROFILE in got:
            XSPANS.replay(c, at, vcode, n, va, vraw, bindings, spans, got[XSPANS.PROFILE])
    own = {q['va'] for q in rows}
    for at_, cn_, va_, nn_, crt_, nrt_, found_ in catch_rows:
        # NEST: d7-catch-class-v1 replayed from the images alone (fresh binding map)
        assert CATCH.bindings(c, at_, cn_, n, va_, nn_, {}, (XCFG3, XCFG2, XCFG1), (crt_, nrt_)) == found_, hex(va_)
    used = {p['native_target'] for q in rows for p in q['patches'] if not q['va'] <= p['native_target'] < q['va'] + q['size']}
    assert used - {x for s in spans for x in range(s['native'], s['native'] + s['size'])} <= set(targets.values()) | set(runtime.values()) | {FINALLY} | set(literals.values()) | set(pchars.values()) | set(counters.values()) | {v[0] for v in cells.values()} | {v[0] for v in floats.values()} | {v[0] for v in vmts.values()} | set(typeinfos.values()) | {v[0] for v in tconsts.values()} | {v[0] for v in objects.values()} | {v[0] for v in tiobjects.values()} | {v['native_va'] for v in drefs.values()} | {v['native_va'] for v in r2.values()} | set(catches.values()) | set(progs.values()) | set(progpchars.values()) | {q['va'] + q['size'] for q in rows if q.get('bounds') == BASMLADDER.PROFILE} | {p['native_target'] for q in rows for p in q['patches'] if str(p.get('evidence', '')).startswith('resourcestring_all_languages_')}, sorted(hex(v) for v in used - set(targets.values()))
    def prefix(v):
        try:
            return sha(image_bytes(n, v, 16))
        except Exception:
            return None  # uninitialized data (BSS) has no file bytes
    boundaries = [dict(symbol=k, native_va=v, prefix_sha256=prefix(v), source_credit=0, body_installed=False)
                  for k, v in sorted(targets.items()) if v not in own]
    report = dict(schema=1, module=MODULE, functions=rows, native_boundaries=boundaries, eliminated_declarations=eliminated,
                  runtime_bindings={k: v for k, v in sorted(runtime.items()) if v in used},
                  typeinfo_object_bindings=[dict(compiled_va=k, native_va=v[0], kind=v[1], profile=d7_typeinfo_objects.PROFILE) for k, v in sorted(tiobjects.items())],
                  literal_object_bindings=[dict(compiled_va=k, native_va=v[0], size=v[1], profile=d7_literal_objects.PROFILE) for k, v in sorted(objects.items())],
                  tconst_bindings=[dict(compiled_va=k, native_va=v[0], width=v[1], native_bytes=image_bytes(n, v[0], v[1]).hex()) for k, v in sorted(tconsts.items())],
                  typeinfo_bindings=[dict(compiled_va=k, native_va=v, native_cell_sha256=sha(image_bytes(n, v, 12))) for k, v in sorted(typeinfos.items())],
                  vmt_bindings=[dict(compiled_va=k, native_va=v[0], compiled_class=v[1], native_vmt_sha256=sha(image_bytes(n, v[0], 76))) for k, v in sorted(vmts.items())],
                  float_bindings=[dict(compiled_va=k, native_va=v[0], size=v[1], sha256=sha(image_bytes(n, v[0], v[1]))) for k, v in sorted(floats.items())],
                  cell_bindings=[dict(compiled_va=k, native_va=v[0], compiled_variable=v[1], native_variable=v[2]) for k, v in sorted(cells.items())],
                  unit_counter_bindings=[dict(compiled_va=k, native_va=v) for k, v in sorted(counters.items())],
                  pchar_bindings=[dict(compiled_va=k, native_va=v, string_sha256=sha(image_bytes(n, v, image_bytes(n, v, 256).index(bytes(1)) + 1))) for k, v in sorted(pchars.items())],
                  literal_bindings=[dict(compiled_va=k, native_va=v, record_sha256=sha(image_bytes(n, v - 8, int.from_bytes(image_bytes(n, v - 4, 4), 'little') + 9))) for k, v in sorted(literals.items())],
                  ret_tail_rows=sorted(RET_TAIL_ROWS),  # rules wave 4
                  catch_class_bindings=[dict(compiled_va=k, native_va=v, profile=CATCH.PROFILE) for k, v in sorted(catches.items())],  # NEST
                  rules2_bindings=[dict(v, compiled_va=k) for k, v in sorted(r2.items())],
                  program_bindings=dict(init_table=[dict(compiled_va=k, native_va=v) for k, v in sorted(progs.items())],
                                        tail_pchars=[dict(compiled_va=k, native_va=v) for k, v in sorted(progpchars.items())]),  # PROG
                  data_ref_bindings=[dict(v, compiled_va=k, binding_profile=d7_data_refs.PROFILE) for k, v in sorted(drefs.items())],
                  resourcestring_bindings=[dict(va=q['va'], offset=p['offset'], native_va=p['native_target'], evidence=p['evidence'])
                                           for q in rows for p in q['patches'] if str(p.get('evidence', '')).startswith('resourcestring_all_languages_')],
                  pins={k: v for k, v in pins.items() if k != 'manifest_sha256'})
    (archive / 'last.json').write_bytes(ENC(dict(archive=str(out), report=report)))
    return report, n


if __name__ == '__main__':
    report, _ = run()
    print(json.dumps(dict(matched=len(report['functions']), bytes=sum(q['size'] for q in report['functions']))))
