"""Rules wave of 2026-11-30: the owner-approved prover rules in a round's build.py and program file (called by pack.py).

pack.py copies build.py from its base round (246) and patches it; `patch_build` adds, with exact asserted edits, the
branches and binders that tools/d7_lifter/probe.py tries since the rules wave, in the same order:

* bounds step (`bounded`): the frame-aware walk refusing an instruction -> d7-frames-opcodes-v1; an fs: access it does
  not know -> d7-basm-seh-bounds-v1; the BASM walk refusing a conditional external jump -> d7-basm-condjump-bounds-v1,
  an opcode -> d7-basm-opcodes-v1, a segment -> d7-frames-opcodes-v1 then d7-basm-seh-bounds-v1; outermost: plain
  image-range immediates / loop* -> d7-plain-imm-*-bounds-v1, alignment filler between BASM chunks ->
  d7-basm-align-pad-v1. A new rule that does not close the body leaves the accepted walk's refusal.
  Both images must use the same bounds profile, except a plain-imm walk on one side and the walk of the same family on
  the other (an image-range constant lies in one image's address range only; the rule's pair check covers both).
* ordinary rows: the proof of the bounds profile (d7_plain_imm_bounds.prove, d7_basm_seh_bounds.prove,
  d7_plain_imm_align_pad.prove with its cfg_profile receipt) or, for rows of profile d7-threadvar-tls-v1, the TLS proof
  (receipt with the witness); replay through that profile's replay.
* dedicated link profiles (selection `profile`, whole extent proved, index-merge-v1 entries owned, every other index
  entry outside): d7-basm-inline-data-v1, d7-basm-inline-data-loop-v1, d7-threadvar-tls-inline-data-v1,
  d7-basm-indirect-v1, d7-basm-indirect-condjump-v1, d7-guarded-case-opcodes-v1, d7-except-opcodes-v1,
  d7-except-combo-v1, d7-except-combo-jmp-v1, d7-threadvar-tls-except-v1.
* binders: d7-data-refs-v1 last on every paired extent (ordinary, case, except and the new branches), replayed after the
  proof, listed as `data_ref_bindings` and admitted in the native-target check.
* threadvars: every interface threadvar named dep_XXXXXXXX or bound by targets.json is witnessed in the program file
  (`dpr_witness`, d7_tls_link.witness_source: harness lines like Keep[], no source credit), SysInit.@GetTls is bound to
  00407D4C after its identity check, and the compiled offsets come from the witness (d7_tls_link.bind_threadvars).

Rules wave 2 of 2026-11-30 (RULES2, owner-approved; `RULES2_EDITS`, applied after the edits above):

* binders after d7-data-refs-v1 on every paired extent (ordinary, case, exception and the rules link branches):
  d7-vmt-anyreg-v1 (TC<slot> class references in esi/edi/ebp), d7-array-low-bound-v1 (indexed displacements below a
  1-based dep_ array), d7-initwidestrings-v1 (@InitWideStrings tables), d7-dep-span-extent-v1 (dep_ fields past the
  256-byte span cap within the variable's MAP extent); on the exception branches also d7-except-spans-v1 (typed dep_
  spans for the profiles without a spans parameter) and the unit counter binder (unit initializations with try/except).
  Each record is replayed after the proofs (re-derived from the images), listed as `rules2_bindings` and admitted in
  the native-target check;
* new link profiles (selection `profile`): d7-basm-indirect-call-v1, d7-basm-indirect-dead-v1 and
  d7-basm-indirect-ladder-v1 (the BASM indirect
  branch), d7-except-opcodes-v2 (the exception branch of the rules link profiles);
* bounds: `cmc` in a frame-aware body that the frames-opcodes walk refuses for it -> d7-frames-cmc-v1 (bounds-only);
* constructor tails past the index row (d7-ctor-tail-v1): a row whose fixed-index entry ends before the constructor's
  `call @AfterConstruction; pop dword ptr fs:[0]; add esp, 0Ch` epilogue extends over that tail like over a checked
  HandleFinally tail (`rules2_tail`, see its text);
* rows of the accepted exception link profiles other than d7_except_link's (d7-except-multiframe-stack-v2,
  d7-except-early-finally-v3, d7-except-compiler-tail-v4, d7-except-procvar-v1, d7-except-dead-tail-v1) take the
  exception branch with their own module's prove and replay (`EXCEPT_LINKS`); before, only rows of
  d7-except-complete-multiframe-v1 had a branch and the others fell to the ordinary path, which refuses them.

Rules wave 3 of 2026-11-30 (RULES3, owner-approved; `RULES3_EDITS`, applied after the RULES2 edits):

* new link profile d7-except-dead-unlink-v1 (the exception branch of the rules link profiles): a try/except whose
  block ends in Break/Continue/Exit, with the compiler's dead normal unlink (no jmp) right before the handler thunk;
* new link profile d7-basm-label-entry-v1 (its own branch of the rules link profiles): a BASM body with an in-body
  asm label used as an immediate (its exception descriptor, `offset @desc`), the label walked as an entry and the code
  after its handler thunk `jmp @HandleAnyException` as the runtime's continuation;
* new ordinary profile with its own receipt d7-dead-statement-v1 (as d7-basm-align-pad-v1): an unreachable statement
  right after a loop back edge in a plain body; the bounds step tries it where the align-pad walk refuses the
  unowned bytes, the proof and replay are the module's, and an index entry whose chunks are separated only by the dead
  statement takes the contiguous extent like an align-pad row.

Rules wave 4 of 2026-12-01 (RULES4, owner-approved rules of 2026-11-30; `RULES4_EDITS`, applied after the RULES3 edits):

* link profile d7-basm-dead-end-ret-v1 (RULES3's module, until now probe-only) gets its own branch of the rules link
  profiles: the BASM bounds walk with the assembler's dead end-RET after a tail jmp/ret as the row's last byte, its
  strict proof and replay (System.WStrError);
* new link profile d7-basm-indirect-dead-end-ret-v1 in its own branch (the steps of the BASM indirect branch; the RULES2
  line of that branch is left as it is): the dead end-RET after a final computed `jmp reg` with no jump table (Indy
  IdWinSock2 stubs);
* tails past a single-chunk index row: the routine's own final RET reached by fall-through (d7-ret-tail-v1,
  decomp/toolchain/c3/d7_ret_tail.py) before the handler/constructor tails (`rules4_tail`); such rows are listed in the
  report as `ret_tail_rows`;
* `SPLIT_EDITS` (pack.py INDEX_SPLIT=1 only): index-split-v1 (decomp/toolchain/c3/d7_index_split.py), a row owns the
  chunks of a fixed-index entry that lie wholly inside it when the entry's other chunks belong to another routine.

NEST (wave 8): `NEST_EDITS`, d7-catch-class-v1 on the exception branches (see the block below).

Case-table gaps (wave 10 TOOLS, 2026-12-02; `CASEGAP_EDITS`, applied by pack.py only to a round whose rows are of a
profile in `CASEGAP_PROFILES`, on top of the NEST edits):

* rows of d7-guarded-two-level-case-v2 (decomp/toolchain/c3/d7_case_byte_link_v2.py, an accepted link profile that the
  whole-image installer already replays: d7_case_record_copy_install `_extend_two2`) take the guarded-case sub-branch of
  the rules link profiles (whole extent walked, proved and replayed by the profile's own module, the rules binders);
  before, base round 246's build had no branch for them and they fell to the ordinary path (`handler_gaps`:
  incomplete_decode on a table between index chunks);
* d7-case-table-gap-v1 (decomp/toolchain/c3/d7_case_table_gap.py): when such a row's own index entry has several
  chunks, every gap between them must be exactly the byte/jump tables of one guarded dispatch of the native walk
  (starting at the dispatch jmp's end, every target a walked instruction inside the row, no other index entry
  touching it); the evidence is listed in the report as `case_table_gap_rows`.

RTL exception dispatchers (wave 10 TOOLS, 2026-12-02; `RTLX_EDITS`, applied by pack.py only to a round of
d7-rtl-except-handler-v1, on top of the NEST edits): rows of that link profile (decomp/toolchain/c3/
d7_rtl_except_handler.py: System._HandleAnyException, _HandleOnException) get their own branch of the rules link
profiles: the profile's walk on both images, the rules binders, the profile's proof with the threadvar witness and its
replay (the installer head registers the same replay).

Early finally transitions with the dead DoneExcept completion (wave 10 TOOLS2, 2026-12-02; `XTDD_EDITS`, applied by
pack.py only to a round of d7-except-compiler-tail-dead-done-v1, on top of the NEST edits): rows of that exception link
profile (decomp/toolchain/c3/d7_except_tail_dead_done.py: the pinned d7-except-compiler-tail-v4 walk/link with the
pinned d7-except-dead-tail-v1 admission, TDSManager.Compile) take the exception branch with the profile's own prove and
replay (`EXCEPT_LINKS`), exactly as the accepted exception link profiles of RULES2: the whole extent proved, the ordinary,
rules and RULES2 binders, d7-data-refs-v1, d7-catch-class-v1; the installer head registers the same replay.

pack.py writes the program file and the build; nothing here claims, builds or installs.
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

# link profiles with a dedicated branch (selection `profile`); their rows carry the profile's receipt as link_proof
LINK_PROFILES = ('d7-basm-inline-data-v1', 'd7-basm-inline-data-loop-v1', 'd7-threadvar-tls-inline-data-v1',
                 'd7-basm-indirect-v1', 'd7-basm-indirect-condjump-v1', 'd7-guarded-case-opcodes-v1',
                 'd7-except-opcodes-v1', 'd7-except-combo-v1', 'd7-except-combo-jmp-v1', 'd7-threadvar-tls-except-v1')
# ordinary rows with a receipt of their own (TLS) or an own cfg_profile (alignment padding)
ORDINARY_PROFILES = ('d7-threadvar-tls-v1', 'd7-basm-align-pad-v1')
# bounds-only profiles: ordinary link proofs, replayed by the unchanged chain
BOUNDS_ONLY = ('d7-basm-condjump-bounds-v1', 'd7-basm-seh-bounds-v1', 'd7-plain-imm-bounds-v1',
               'd7-plain-imm-frames-bounds-v1', 'd7-plain-imm-basm-bounds-v1', 'd7-basm-opcodes-v1', 'd7-frames-opcodes-v1',
               'd7-frames-cmc-v1')  # the last: rules wave 2

IMPORTS = '''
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
'''

BOUNDED_OLD = '''def bounded(pe, at, upper, handler):
    try:
        return _bounded_core(pe, at, upper, handler)
    except Exception as error:
        if not any(k in str(error) for k in ('opcode', 'external_jump', 'unregistered_segment')):
            raise
    code, shape = BASM.bounded(pe, at, upper, handler)
    return code, shape, BASM.PROFILE
'''
BOUNDED_NEW = '''def _bounded_basm(pe, at, upper, handler):
    try:
        return _bounded_core(pe, at, upper, handler)
    except Exception as error:
        # rules wave: bt/bts/btr, movsb/movsw, int3, fnclex, SSE logic in a frame-aware body (d7-frames-opcodes-v1)
        if 'graph_instruction_not_supported' in str(error):
            code, _, shape = OPF.bounded(pe, at, upper, (handler,))
            return code, shape, OPF.PROFILE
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
                raise error
            return code, shape, ALIGNPAD.PROFILE
        raise


# rules wave: the plain-imm walk on one side may meet the accepted walk of the same family on the other
PLAIN_FAMILY = {PLAIN.PROFILE: ('ordinary', LARGE.PROFILE, CMC.PROFILE, BTR.PROFILE), PLAIN.FRAMES_PROFILE: (frames.PROFILE,),
                PLAIN.BASM_PROFILE: (BASM.PROFILE,)}
RULES_BOUNDS = (CONDJ.PROFILE, SEH.PROFILE, OPB.PROFILE, OPF.PROFILE, ALIGNPAD.PROFILE) + PLAIN.PROFILES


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
        keep[o:o + s] = b'\\x01' * s
    return bytes(x if keep[i] else 0x90 for i, x in enumerate(b))


# rules wave: dedicated link profiles of the selection (`profile`) and the module that proves and replays each
RULES_LINK = {L.PROFILE: L for L in (IDATA, IDATALOOP, TLSDATA, BASMIND, BASMINDC, CASEOPC, EXOPC, EXCOMBO, EXCOMBOJ)}
RULES_LINK[TLS.EXCEPT_PROFILE] = TLS
EXCOMBO_RT = {'raise_except': ('System.@RaiseExcept', 0x404D54), 'class_create': ('System.@ClassCreate', 0x4048EC),
              'after_construction': ('System.@AfterConstruction', 0x404944)}
'''

SETUP_OLD = "    variables = {names[k]: v for k, v in targets.items() if k.split('.')[0].startswith('GC')}\n"
SETUP_NEW = SETUP_OLD + '''    # rules wave 2026-11-30 (tools/d7_lifter/rules_wave.py): data refs, threadvar identities, the shared binder set
    dlayout, drefs = d7_data_refs.Layout(text, c), {}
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
'''

BRANCH_OLD = "        if item.get('profile') == CASE.PROFILE:\n"
BRANCH_NEW = '''        if item.get('profile') in RULES_LINK:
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
                if L is TLSDATA:
                    receipt = L.prove(code, at, c, raw, va, n, bindings, tls, spans=spans, finally_handlers=[FINALLY])
                else:
                    receipt = L.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
                sizes = receipt['instruction_sizes']
            elif L in (BASMIND, BASMINDC, CASEOPC):
                # BASM jump tables / computed jumps, and guarded case tables with the d7_opcodes instructions
                chandlers = [k for k, v in bindings.items() if v == FINALLY]
                code, cshape0, cins, _ = L.bounded(c, at, cend, chandlers)
                raw, nshape0, _, _ = L.bounded(n, va, end, [FINALLY])
                assert len(raw) == item['size'] and len(code) == len(raw)
                vcode, vraw = rules_view(code, cshape0), rules_view(raw, nshape0)
                found = rules_bind(at, vcode, va, vraw, item)
                patches, cshape, _ = L.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
                used_handlers = [h for h in chandlers if any(i.mnemonic in ('jmp', 'call') and i.op_str == hex(h) for i in cins)]
                receipt = dict(schema=1, cfg_profile=L.PROFILE, compiled_va=at, native_va=va, size=len(code),
                               compiled_sha256=sha(code), native_sha256=sha(raw), compiled_finally_handlers=used_handlers,
                               compiled_case_shape=cshape, patches=patches)
                sizes = [i.size for i in cins]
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
''' + BRANCH_OLD

CASE_BIND_OLD = "            tiobjects.update(d7_typeinfo_objects.bindings(c, at, vcode, n, va, vraw, bindings, nrel))\n"
CASE_BIND_NEW = CASE_BIND_OLD + "            drefs.update(d7_data_refs.bindings(c, at, vcode, n, va, vraw, bindings, dlayout, item['unit']))  # rules wave\n"

EXCEPT_OLD = '''            tconsts.update(tconst_bindings(c, at, code, n, va, raw, bindings))
            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}
            receipt = EXCEPT.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, native_runtimes=EXCEPT_NATIVE)
            assert EXCEPT.replay(code, at, c, va, receipt) == raw
'''
EXCEPT_NEW = '''            tconsts.update(tconst_bindings(c, at, code, n, va, raw, bindings))
            # rules wave: the literal/TypeInfo object binders and d7-data-refs-v1, as probe.py binds an exception body
            objects.update(d7_literal_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
            tiobjects.update(d7_typeinfo_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])
            drefs.update(found)
            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}
            receipt = EXCEPT.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, native_runtimes=EXCEPT_NATIVE)
            assert EXCEPT.replay(code, at, c, va, receipt) == raw
            if found:
                d7_data_refs.replay(c, at, code, n, va, raw, bindings, dlayout, item['unit'], found)
'''

AGREE_OLD = "        assert len(raw) == chunks[0]['end'] - va and nprofile == cprofile\n"
AGREE_NEW = '''        assert len(raw) == chunks[0]['end'] - va
        cprofile = rules_bounds(nprofile, cprofile)  # rules wave: the same bounds profile (plain-imm: the same family)
        assert item.get('profile') not in RULES_BOUNDS or item['profile'] == cprofile, (item.get('profile'), cprofile)
'''

PROVE_OLD = '''            tiobjects.update(d7_typeinfo_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
        patches = base.base.p.prove_body(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
'''
PROVE_NEW = '''            tiobjects.update(d7_typeinfo_objects.bindings(c, at, code, n, va, raw, bindings, nrel))
            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])  # rules wave
            drefs.update(found)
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
        elif cprofile in PLAIN.PROFILES:
            patches = PLAIN.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
        elif cprofile == SEH.PROFILE:
            patches = SEH.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY],
                                source=unit_text(item), routine=item['symbol'][len(item['unit']) + 1:])
        else:
            patches = base.base.p.prove_body(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])
'''

REPLAY_OLD = '''        assert replay_link(code, at, c, va, link_proof(q)) == raw
        rows.append(q)
'''
REPLAY_NEW = '''        if receipt is not None:
            q['receipt'] = receipt
        elif cprofile == ALIGNPAD.PROFILE:
            q['receipt'] = dict(link_proof(q), cfg_profile=ALIGNPAD.PROFILE)
        if item.get('profile') == TLS.PROFILE:
            assert TLS.replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw
        elif cprofile == ALIGNPAD.PROFILE:
            assert ALIGNPAD.replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw
        elif cprofile in PLAIN.PROFILES or cprofile == SEH.PROFILE:
            assert (SEH if cprofile == SEH.PROFILE else PLAIN).replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw
        else:
            assert replay_link(code, at, c, va, link_proof(q)) == raw
        if found:
            d7_data_refs.replay(c, at, code, n, va, raw, bindings, dlayout, item['unit'], found)
        rows.append(q)
'''

USED_OLD = "{v[0] for v in tiobjects.values()}, sorted("
# native targets of the data-refs binder, and the resource-string records the strict proof itself identified (evidence
# `resourcestring_all_languages_*`: module binding pinned, every language's text identical; address_link.prove_body)
USED_NEW = ("{v[0] for v in tiobjects.values()} | {v['native_va'] for v in drefs.values()} | {p['native_target'] for q in rows "
            "for p in q['patches'] if str(p.get('evidence', '')).startswith('resourcestring_all_languages_')}, sorted(")

REPORT_OLD = "                  pins={k: v for k, v in pins.items() if k != 'manifest_sha256'})"
REPORT_NEW = ("                  data_ref_bindings=[dict(v, compiled_va=k, binding_profile=d7_data_refs.PROFILE) for k, v in sorted(drefs.items())],\n"
              "                  resourcestring_bindings=[dict(va=q['va'], offset=p['offset'], native_va=p['native_target'], evidence=p['evidence'])\n"
              "                                           for q in rows for p in q['patches'] if str(p.get('evidence', '')).startswith('resourcestring_all_languages_')],\n"
              + REPORT_OLD)

EDITS = (
    ('import d7_typeinfo_objects_v3 as d7_typeinfo_objects\n', 'import d7_typeinfo_objects_v3 as d7_typeinfo_objects\n' + IMPORTS),
    (BOUNDED_OLD, BOUNDED_NEW),
    # the edits of existing lines first, then the inserted blocks (which repeat some of those lines)
    (CASE_BIND_OLD, CASE_BIND_NEW),
    (EXCEPT_OLD, EXCEPT_NEW),
    (AGREE_OLD, AGREE_NEW),
    (PROVE_OLD, PROVE_NEW),
    (REPLAY_OLD, REPLAY_NEW),
    (USED_OLD, USED_NEW),
    (REPORT_OLD, REPORT_NEW),
    (SETUP_OLD, SETUP_NEW),
    (BRANCH_OLD, BRANCH_NEW),
)
# the head of the ordinary path's extent chain, before (`if len(chunks) > 1:`) or after pack's index-merge-v1 patch
# (`if item.get('merges'):`): rows of d7-basm-align-pad-v1 whose index entry has several chunks (BASM code separated by
# alignment filler) take the contiguous extent from their first chunk, with no other index entry inside it
CHAIN_ANCHORS = ("            continue\n        if len(chunks) > 1:\n", "            continue\n        if item.get('merges'):\n")
ALIGN_CHAIN = '''            continue
        if item.get('profile') == ALIGNPAD.PROFILE and len(chunks) > 1 and not item.get('merges'):
            # rules wave: BASM code chunks separated by alignment filler; d7-basm-align-pad-v1 proves every filler byte
            end = va + item['size']
            assert indexed and chunks[-1]['end'] <= end, 'align-pad row ends inside its index entry'
            assert not any(x['start'] < end and va < x['end'] for k, r in index['ranges'].items() if int(k) != va
                           for x in r['chunks']), 'align-pad row overlaps another index entry'
            entry_end = va + sum(x['end'] - x['start'] for x in chunks)
            chunks = [dict(start=va, end=end)]
        el'''
MARK = '# rules wave 2026-11-30 (tools/d7_lifter/rules_wave.py): the owner-approved rule modules'

# ----------------------------------------------------------------------------------------------- rules wave 2 (RULES2)
# link profiles of RULES2 with a dedicated branch (selection `profile`)
RULES2_LINK_PROFILES = ('d7-basm-indirect-call-v1', 'd7-basm-indirect-dead-v1', 'd7-basm-indirect-ladder-v1',
                        'd7-except-opcodes-v2')
# accepted exception link profiles that take the exception branch with their own module (besides d7_except_link's)
EXCEPT_LINK_PROFILES = ('d7-except-multiframe-stack-v2', 'd7-except-early-finally-v3', 'd7-except-compiler-tail-v4',
                        'd7-except-procvar-v1', 'd7-except-dead-tail-v1')
RULES2_IMPORTS = """import d7_data_refs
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
import d7_except_link_v2, d7_except_link_v3, d7_except_link_v4, d7_except_procvar_link, d7_except_dead_tail_link
"""
RULES2_LINK = """RULES_LINK[TLS.EXCEPT_PROFILE] = TLS
RULES_LINK.update({L.PROFILE: L for L in (BASMICALL, BASMDEAD, BASMLADDER, EXOPC2)})  # rules wave 2
"""
RULES2_EXCEPT_LINKS = """import d7_case_link as CASE
# rules wave 2: rows of every accepted exception link profile take the exception branch with their own module
EXCEPT_LINKS = {L.PROFILE: L for L in (EXCEPT, d7_except_link_v2, d7_except_link_v3, d7_except_link_v4, d7_except_procvar_link,
                                       d7_except_dead_tail_link)}
"""
RULES2_SETUP = """        drefs.update(found)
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
"""
RULES2_OPF_OLD = """        if 'graph_instruction_not_supported' in str(error):
            code, _, shape = OPF.bounded(pe, at, upper, (handler,))
            return code, shape, OPF.PROFILE
"""
RULES2_OPF_NEW = """        if 'graph_instruction_not_supported' in str(error):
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
"""
RULES2_FCMC_OLD = """            return code, shape, ALIGNPAD.PROFILE
        raise
"""
RULES2_FCMC_NEW = """            return code, shape, ALIGNPAD.PROFILE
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
"""
RULES2_TAIL = """def rules2_tail(n, va, entry_end, end, index):
    \"\"\"Rules wave 2 (d7-ctor-tail-v1): the checked HandleFinally tail of handler_tail, or else a constructor tail. A
    constructor tail is accepted only when the native body opens with the constructor prologue `test dl, dl; je; add esp,
    -10h; call <@ClassCreate 004048EC>` within its first 64 bytes, the tail [entry_end, end) decodes exactly, contains
    `call <@AfterConstruction 00404944>` immediately followed by `pop dword ptr fs:[0]` (64 8F 05 00000000) and
    `add esp, 0Ch`, ends with `ret`, has no indirect jump and no jump outside [va, end), and no fixed-index entry starts or
    lies in it. The bounds walk of the whole extent must then close exactly at `end` and the strict proof covers every
    byte (as for every row).\"\"\"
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


import d7_except_link as EXCEPT
"""
RULES2_REPLAY = """    # rules wave 2: every binder record re-derived from the images
    for at, vcode, va, vraw, got in r2replay:
        VANY.replay(c, at, vcode, n, va, vraw, bindings, got[VANY.PROFILE])
        ALOW.replay(c, at, vcode, n, va, vraw, bindings, alow_extents, got[ALOW.PROFILE])
        IWS.replay(c, at, vcode, n, va, vraw, bindings, iws_symbol, got[IWS.PROFILE])
        SEXT.replay(c, at, vcode, n, va, vraw, bindings, alow_extents, got[SEXT.PROFILE])
        if XSPANS.PROFILE in got:
            XSPANS.replay(c, at, vcode, n, va, vraw, bindings, spans, got[XSPANS.PROFILE])
    own = {q['va'] for q in rows}
"""
RULES2_EDITS = (
    ('import d7_data_refs\n', RULES2_IMPORTS),
    ('RULES_LINK[TLS.EXCEPT_PROFILE] = TLS\n', RULES2_LINK),
    ('import d7_case_link as CASE\n', RULES2_EXCEPT_LINKS),
    ('        drefs.update(found)\n        return found\n', RULES2_SETUP),
    # rules link branches: the BASM indirect branch also proves the two new BASM profiles
    ('            elif L in (BASMIND, BASMINDC, CASEOPC):\n', '            elif L in (BASMIND, BASMINDC, CASEOPC, BASMICALL, BASMDEAD, BASMLADDER):\n'),
    # the ladder profile walks the compiled body up to the native extent's length (its end label may be a separate body)
    ("                code, cshape0, cins, _ = L.bounded(c, at, cend, chandlers)\n",
     "                code, cshape0, cins, _ = L.bounded(c, at, min(cend, at + item['size']) if L is BASMLADDER else cend, chandlers)\n"),
    # rules link branches: rules_bind is followed by the RULES2 binders (exception bodies: spans and counters too)
    ("                found = rules_bind(at, vcode, va, vraw, item)\n                if L is TLSDATA:\n",
     "                found = rules_bind(at, vcode, va, vraw, item)\n                rules2_bind(at, vcode, va, vraw, item)  # rules wave 2\n"
     "                if L is TLSDATA:\n"),
    ("                found = rules_bind(at, vcode, va, vraw, item)\n                patches, cshape, _ = L.prove(",
     "                found = rules_bind(at, vcode, va, vraw, item)\n                rules2_bind(at, vcode, va, vraw, item)  # rules wave 2\n"
     "                patches, cshape, _ = L.prove("),
    ("                    found = rules_bind(at, vcode, va, vraw, item)\n                else:\n"
     "                    vcode, vraw = code, raw\n                    found = rules_bind(at, code, va, raw, item)\n",
     "                    found = rules_bind(at, vcode, va, vraw, item)\n                else:\n"
     "                    vcode, vraw = code, raw\n                    found = rules_bind(at, code, va, raw, item)\n"
     "                rules2_bind(at, vcode, va, vraw, item, exceptional=True)  # rules wave 2\n"),
    # case branch
    ("            drefs.update(d7_data_refs.bindings(c, at, vcode, n, va, vraw, bindings, dlayout, item['unit']))  # rules wave\n",
     "            drefs.update(d7_data_refs.bindings(c, at, vcode, n, va, vraw, bindings, dlayout, item['unit']))  # rules wave\n"
     "            rules2_bind(at, vcode, va, vraw, item)  # rules wave 2\n"),
    # exception branch: every accepted exception link profile, with its own module (EXL)
    ("        if item.get('profile') == EXCEPT.PROFILE:\n",
     "        if item.get('profile') in EXCEPT_LINKS:\n            EXL = EXCEPT_LINKS[item['profile']]  # rules wave 2\n"),
    ("            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])\n            drefs.update(found)\n"
     "            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}\n"
     "            receipt = EXCEPT.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, native_runtimes=EXCEPT_NATIVE)\n"
     "            assert EXCEPT.replay(code, at, c, va, receipt) == raw\n",
     "            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])\n            drefs.update(found)\n"
     "            rules2_bind(at, code, va, raw, item, exceptional=True)  # rules wave 2\n"
     "            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}\n"
     "            receipt = EXL.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, native_runtimes=EXCEPT_NATIVE)\n"
     "            assert EXL.replay(code, at, c, va, receipt) == raw\n"),
    ("idr_name=item['idr_name'], bounds=EXCEPT.PROFILE)", "idr_name=item['idr_name'], bounds=EXL.PROFILE)"),
    # ordinary path
    ("            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])  # rules wave\n"
     "            drefs.update(found)\n",
     "            found = d7_data_refs.bindings(c, at, code, n, va, raw, bindings, dlayout, item['unit'])  # rules wave\n"
     "            drefs.update(found)\n            rules2_bind(at, code, va, raw, item)  # rules wave 2\n"),
    ("    own = {q['va'] for q in rows}\n", RULES2_REPLAY),
    # admitted native targets: the binder records, and the end label of a ladder row (its @@Done RET, a separate body at
    # the row's end, proved as the same internal offset by d7-basm-indirect-ladder-v1)
    ("{v['native_va'] for v in drefs.values()} | ",
     "{v['native_va'] for v in drefs.values()} | {v['native_va'] for v in r2.values()} | "
     "{q['va'] + q['size'] for q in rows if q.get('bounds') == BASMLADDER.PROFILE} | "),
    # bounds: cmc in a frame-aware body (d7-frames-cmc-v1); the row's bounds profile may be it
    (RULES2_OPF_OLD, RULES2_OPF_NEW),
    (RULES2_FCMC_OLD, RULES2_FCMC_NEW),
    ("RULES_BOUNDS = (CONDJ.PROFILE, SEH.PROFILE, OPB.PROFILE, OPF.PROFILE, ALIGNPAD.PROFILE) + PLAIN.PROFILES\n",
     "RULES_BOUNDS = (CONDJ.PROFILE, SEH.PROFILE, OPB.PROFILE, OPF.PROFILE, ALIGNPAD.PROFILE, FCMC.PROFILE) + PLAIN.PROFILES\n"),
    # constructor tails past the index row (d7-ctor-tail-v1)
    ("\n\nimport d7_except_link as EXCEPT\n", "\n\n" + RULES2_TAIL),
    ("                chunks = handler_tail(n, va, entry_end, va + item['size'], index)\n",
     "                chunks = rules2_tail(n, va, entry_end, va + item['size'], index)  # rules wave 2: also constructor tails\n"),
    ("                  data_ref_bindings=[", "                  rules2_bindings=[dict(v, compiled_va=k) for k, v in sorted(r2.items())],\n"
     "                  data_ref_bindings=["),
)


# ----------------------------------------------------------------------------------------------- rules wave 3 (RULES3)
# link profiles of RULES3: d7-except-dead-unlink-v1 (the exception branch of the rules link profiles, selection
# `profile`) and d7-dead-statement-v1 (an ordinary row with its own cfg_profile receipt, like d7-basm-align-pad-v1)
RULES3_LINK_PROFILES = ('d7-except-dead-unlink-v1', 'd7-basm-label-entry-v1')
RULES3_ORDINARY_PROFILES = ('d7-dead-statement-v1',)
RULES3_BOUNDED_OLD = """            try:
                code, shape = ALIGNPAD.bounded(pe, at, upper, handler)
            except Exception:
                raise error
            return code, shape, ALIGNPAD.PROFILE
"""
RULES3_BOUNDED_NEW = """            try:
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
"""
RULES3_LABEL_OLD = """            else:
                # exception frames: d7_opcodes_except, the combo constructs, threadvars in exception frames
"""
RULES3_LABEL_NEW = """            elif L is LABEL:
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
""" + RULES3_LABEL_OLD
RULES3_EDITS = (
    ('import d7_frames_cmc as FCMC\n',
     'import d7_frames_cmc as FCMC\n# rules wave 3 (RULES3, tools/d7_lifter/rules_wave.py), each SHA-pinned on its bases\n'
     'import d7_except_dead_unlink as EXDEADU\nimport d7_dead_statement as DEADST\nimport d7_basm_label_entry as LABEL\n'),
    ('RULES_LINK.update({L.PROFILE: L for L in (BASMICALL, BASMDEAD, BASMLADDER, EXOPC2)})  # rules wave 2\n',
     'RULES_LINK.update({L.PROFILE: L for L in (BASMICALL, BASMDEAD, BASMLADDER, EXOPC2)})  # rules wave 2\n'
     'RULES_LINK[EXDEADU.PROFILE] = EXDEADU  # rules wave 3: the exception branch of the rules link profiles\n'
     'RULES_LINK[LABEL.PROFILE] = LABEL  # rules wave 3: BASM bodies with an in-body label immediate\n'),
    (RULES3_BOUNDED_OLD, RULES3_BOUNDED_NEW),
    (RULES3_LABEL_OLD, RULES3_LABEL_NEW),
    ("RULES_BOUNDS = (CONDJ.PROFILE, SEH.PROFILE, OPB.PROFILE, OPF.PROFILE, ALIGNPAD.PROFILE, FCMC.PROFILE) + PLAIN.PROFILES\n",
     "RULES_BOUNDS = (CONDJ.PROFILE, SEH.PROFILE, OPB.PROFILE, OPF.PROFILE, ALIGNPAD.PROFILE, FCMC.PROFILE,\n"
     "                DEADST.PROFILE) + PLAIN.PROFILES  # the last: rules wave 3\n"),
    ("        elif cprofile in PLAIN.PROFILES:\n            patches = PLAIN.prove(",
     "        elif cprofile == DEADST.PROFILE:\n"
     "            # rules wave 3: the same dead runs in both bodies, then the strict proof with the CFG without them\n"
     "            patches = DEADST.prove(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[FINALLY])\n"
     "        elif cprofile in PLAIN.PROFILES:\n            patches = PLAIN.prove("),
    ("        elif cprofile == ALIGNPAD.PROFILE:\n            q['receipt'] = dict(link_proof(q), cfg_profile=ALIGNPAD.PROFILE)\n",
     "        elif cprofile == ALIGNPAD.PROFILE:\n            q['receipt'] = dict(link_proof(q), cfg_profile=ALIGNPAD.PROFILE)\n"
     "        elif cprofile == DEADST.PROFILE:\n            q['receipt'] = dict(link_proof(q), cfg_profile=DEADST.PROFILE)  # rules wave 3\n"),
    ("        elif cprofile == ALIGNPAD.PROFILE:\n            assert ALIGNPAD.replay(",
     "        elif cprofile == DEADST.PROFILE:\n"
     "            assert DEADST.replay(code, at, c, va, json.loads(json.dumps(link_proof(q)))) == raw  # rules wave 3\n"
     "        elif cprofile == ALIGNPAD.PROFILE:\n            assert ALIGNPAD.replay("),
    # an index entry whose chunks are separated only by the dead statement takes the contiguous extent, as align-pad rows
    ("        if item.get('profile') == ALIGNPAD.PROFILE and len(chunks) > 1 and not item.get('merges'):\n",
     "        if item.get('profile') in (ALIGNPAD.PROFILE, DEADST.PROFILE) and len(chunks) > 1 and not item.get('merges'):\n"),
)


# ----------------------------------------------------------------------------------------------- rules wave 4 (RULES4)
RULES4_LINK_PROFILES = ('d7-basm-dead-end-ret-v1', 'd7-basm-indirect-dead-end-ret-v1')
RULES4_DEADRET = """            elif L is DEADRET:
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
"""
RULES4_BIDERET = """            elif L is BIDERET:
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
"""
RULES4_TAIL = """def rules4_tail(n, va, entry_end, end, index):
    \"\"\"Rules wave 4 (d7-ret-tail-v1): a tail that is exactly one `ret`/`ret n` is the routine's own final RET past its
    single-chunk index entry (RETTAIL.ret_tail checks it, see decomp/toolchain/c3/d7_ret_tail.py); every other tail is
    rules2_tail's (checked HandleFinally tail, then constructor tail).\"\"\"
    if RETTAIL.tail_instruction(n, entry_end, end) is not None:
        chunks = RETTAIL.ret_tail(n, va, entry_end, end, index)
        RET_TAIL_ROWS.append(va)
        return chunks
    return rules2_tail(n, va, entry_end, end, index)


RET_TAIL_ROWS = []  # rules wave 4: rows extended over their own final RET (report `ret_tail_rows`)


import d7_except_link as EXCEPT
"""
RULES4_EDITS = (
    ('import d7_basm_label_entry as LABEL\n',
     'import d7_basm_label_entry as LABEL\n# rules wave 4 (RULES4, tools/d7_lifter/rules_wave.py), each SHA-pinned on its bases\n'
     'import d7_basm_dead_end_ret as DEADRET\nimport d7_basm_indirect_dead_end_ret as BIDERET\nimport d7_ret_tail as RETTAIL\n'),
    ('RULES_LINK[LABEL.PROFILE] = LABEL  # rules wave 3: BASM bodies with an in-body label immediate\n',
     'RULES_LINK[LABEL.PROFILE] = LABEL  # rules wave 3: BASM bodies with an in-body label immediate\n'
     'RULES_LINK[DEADRET.PROFILE] = DEADRET  # rules wave 4: dead end-RET after a BASM tail jmp/ret\n'
     'RULES_LINK[BIDERET.PROFILE] = BIDERET  # rules wave 4: dead end-RET after a final computed jmp\n'),
    ('            elif L in (BASMIND, BASMINDC, CASEOPC, BASMICALL, BASMDEAD, BASMLADDER):\n', RULES4_BIDERET),
    ('            elif L is LABEL:\n', RULES4_DEADRET),
    ('\n\nimport d7_except_link as EXCEPT\n', '\n\n' + RULES4_TAIL),
    ("                chunks = rules2_tail(n, va, entry_end, va + item['size'], index)  # rules wave 2: also constructor tails\n",
     "                chunks = rules4_tail(n, va, entry_end, va + item['size'], index)  # rules waves 2/4: ctor tails, own RET\n"),
    ("                  rules2_bindings=[", "                  ret_tail_rows=sorted(RET_TAIL_ROWS),  # rules wave 4\n                  rules2_bindings=["),
)

# index-split-v1 (pack.py INDEX_SPLIT=1, rows with `splits`): the ownership view of rows that own part of an index entry
SPLIT_EDITS = (
    ('import d7_ret_tail as RETTAIL\n', 'import d7_ret_tail as RETTAIL\nimport d7_index_split as SPLIT  # index-split-v1\n'),
    ("        chunks = index['ranges'][str(va)]['chunks'] if indexed else [dict(start=va, end=va + item['size'])]\n"
     "        assert chunks[0]['start'] == va\n",
     "        chunks = index['ranges'][str(va)]['chunks'] if indexed else [dict(start=va, end=va + item['size'])]\n"
     "        split = SPLIT.check_row(index, va, item['size'], item.get('splits', []), item.get('merges', []))  # index-split-v1\n"
     "        if split and not item.get('merges'):\n"
     "            # index-split-v1: the row's index view is the chunks of its own and split entries wholly inside it\n"
     "            kinds = SPLIT.classify(index, va, item['size'])\n"
     "            chunks = sorted((c for k, kind in kinds.items() if kind in ('own', 'split') for c in index['ranges'][str(k)]['chunks']\n"
     "                             if va <= c['start'] and c['end'] <= va + item['size']), key=lambda c: c['start'])\n"
     "            indexed = True\n"
     "        assert chunks[0]['start'] == va\n"),
    ("            covered = {va, *item.get('merges', [])}\n"
     "            owned = [(x['start'], x['end']) for k, r in index['ranges'].items() if int(k) not in covered for x in r['chunks']]\n",
     "            covered = {va, *item.get('merges', [])} - set(split)  # index-split-v1: split entries counted below\n"
     "            owned = [(x['start'], x['end']) for k, r in index['ranges'].items() if int(k) not in covered and int(k) not in split\n"
     "                     for x in r['chunks']]\n"),
    ("            in_index = sum(x['end'] - x['start'] for x in mine)\n            cend =",
     "            in_index = sum(x['end'] - x['start'] for x in mine) + sum(split.values())  # index-split-v1\n            cend ="),
)


# ------------------------------------------------------------------------------------------------ NEST (wave 8, 2026-12-01)
# Rows of the exception link profiles gain the binder the NEST probe gives them:
# * d7-catch-class-v1 (decomp/toolchain/c3/d7_catch_class.py): the class cell of a typed handler table (`on E: TC<cell>
#   do`) binds to the native cell at the same body offset (both VMT self-pointer cells, TC<native cell> naming, native
#   class derived from SysUtils.Exception); also on the exception sub-branch of the rules link profiles. The bindings
#   are re-derived from the images after all proofs (fresh binding map), admitted in the native-target check and listed
#   as `catch_class_bindings`;
NEST_CATCH_DEF = """    catches, catch_rows = {}, []  # NEST: d7-catch-class-v1
    def catch_bind(at, code, va, raw, crt, nrt):
        found = CATCH.bindings(c, at, len(code), n, va, len(raw), bindings, (XCFG3, XCFG2, XCFG1), (crt, nrt))
        catches.update(found)
        if found:
            catch_rows.append((at, len(code), va, len(raw), dict(crt), dict(nrt), found))
"""
NEST_CATCH_REPLAY = """    for at_, cn_, va_, nn_, crt_, nrt_, found_ in catch_rows:
        # NEST: d7-catch-class-v1 replayed from the images alone (fresh binding map)
        assert CATCH.bindings(c, at_, cn_, n, va_, nn_, {}, (XCFG3, XCFG2, XCFG1), (crt_, nrt_)) == found_, hex(va_)
"""
NEST_EDITS = (
    ('import d7_ret_tail as RETTAIL\n',
     'import d7_ret_tail as RETTAIL\n# NEST (wave 8): typed handler class cells (tools/d7_lifter/rules_wave.py NEST_EDITS)\n'
     'import d7_catch_class as CATCH\nimport d7_except_cfg as XCFG1, d7_except_cfg_v2 as XCFG2, d7_except_cfg_v3 as XCFG3\n'),
    ("    dlayout, drefs = d7_data_refs.Layout(text, c), {}\n",
     "    dlayout, drefs = d7_data_refs.Layout(text, c), {}\n" + NEST_CATCH_DEF),
    # exception branch (EXCEPT_LINKS)
    ("            rules2_bind(at, code, va, raw, item, exceptional=True)  # rules wave 2\n"
     "            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}\n",
     "            rules2_bind(at, code, va, raw, item, exceptional=True)  # rules wave 2\n"
     "            crt = {k: names[v] for k, v in EXCEPT_NAMES.items() if v in names}\n"
     "            catch_bind(at, code, va, raw, crt, EXCEPT_NATIVE)  # NEST: d7-catch-class-v1\n"),
    # exception sub-branch of the rules link profiles
    ("                rules2_bind(at, vcode, va, vraw, item, exceptional=True)  # rules wave 2\n"
     "                if L is TLS:\n",
     "                rules2_bind(at, vcode, va, vraw, item, exceptional=True)  # rules wave 2\n"
     "                catch_bind(at, code, va, raw, crt, nrt)  # NEST: d7-catch-class-v1\n"
     "                if L is TLS:\n"),
    ("    used = {p['native_target'] for q in rows for p in q['patches'] if not q['va'] <= p['native_target'] < q['va'] + q['size']}\n",
     NEST_CATCH_REPLAY + "    used = {p['native_target'] for q in rows for p in q['patches'] if not q['va'] <= p['native_target'] < q['va'] + q['size']}\n"),
    ("{v['native_va'] for v in r2.values()} | ", "{v['native_va'] for v in r2.values()} | set(catches.values()) | "),
    ("                  rules2_bindings=[",
     "                  catch_class_bindings=[dict(compiled_va=k, native_va=v, profile=CATCH.PROFILE) for k, v in sorted(catches.items())],  # NEST\n"
     "                  rules2_bindings=["),
)


# ------------------------------------------------------------------------------- case-table gaps (wave 10 TOOLS, 2026-12-02)
# Rows of the guarded two-level case profile v2 take the guarded-case sub-branch of the rules link profiles; a multi-chunk
# index entry of such a row is admitted only when every gap between its chunks is exactly one dispatch's case tables
# (d7-case-table-gap-v1, decomp/toolchain/c3/d7_case_table_gap.py). pack.py applies these edits only to a round whose
# profile is listed here (casegap=True), so every other round's build stays byte-identical.
CASEGAP_PROFILES = ('d7-guarded-two-level-case-v2',)
CASEGAP_EDITS = (
    ('import d7_catch_class as CATCH\n',
     'import d7_catch_class as CATCH\n# case-table gaps (wave 10 TOOLS, tools/d7_lifter/rules_wave.py CASEGAP_EDITS), each SHA-pinned on its bases\n'
     'import d7_case_byte_link_v2 as CASEB2\nimport d7_case_table_gap as CASEGAP\n'),
    ('RULES_LINK[BIDERET.PROFILE] = BIDERET  # rules wave 4: dead end-RET after a final computed jmp\n',
     'RULES_LINK[BIDERET.PROFILE] = BIDERET  # rules wave 4: dead end-RET after a final computed jmp\n'
     'RULES_LINK[CASEB2.PROFILE] = CASEB2  # wave 10: guarded two-level case tables v2 (the guarded-case sub-branch)\n'
     'CASEGAP_ROWS = []  # wave 10: d7-case-table-gap-v1 evidence (report `case_table_gap_rows`)\n'),
    ('            elif L in (BASMIND, BASMINDC, CASEOPC, BASMICALL, BASMDEAD, BASMLADDER):\n',
     '            elif L in (BASMIND, BASMINDC, CASEOPC, BASMICALL, BASMDEAD, BASMLADDER, CASEB2):\n'),
    ("                raw, nshape0, _, _ = L.bounded(n, va, end, [FINALLY])\n"
     "                assert len(raw) == item['size'] and len(code) == len(raw)\n",
     "                raw, nshape0, _, _ = L.bounded(n, va, end, [FINALLY])\n"
     "                assert len(raw) == item['size'] and len(code) == len(raw)\n"
     "                if L is CASEB2:\n"
     "                    # wave 10 (d7-case-table-gap-v1): the gaps between the row's index chunks are exactly case tables\n"
     "                    CASEGAP_ROWS.append(CASEGAP.check(index, va, item['size'], nshape0, L.PROFILE, raw))\n"),
    ("                  catch_class_bindings=[",
     "                  case_table_gap_rows=CASEGAP_ROWS,  # wave 10: d7-case-table-gap-v1\n"
     "                  catch_class_bindings=["),
)


# --------------------------------------------------------------- RTL exception dispatchers (wave 10 TOOLS, 2026-12-02)
# Rows of d7-rtl-except-handler-v1 (decomp/toolchain/c3/d7_rtl_except_handler.py: System._HandleAnyException and
# _HandleOnException) get their own branch of the rules link profiles: the profile's walk on both images (label entries
# with the @HandleFinally continuation, computed jumps, procedure-variable calls, explicit FS accesses), the rules
# binders, then the profile's proof with the threadvar witness (`tls`, as d7-threadvar-tls-v1 rows). pack.py applies
# these edits only to a round of that profile (rtlx=True), so every other round's build stays byte-identical.
RTLX_PROFILES = ('d7-rtl-except-handler-v1',)
RTLX_BRANCH = """            elif L is RTLX:
                # wave 10 (d7-rtl-except-handler-v1): the RTL's BASM exception dispatchers; the TLS displacements are bound
                # through the carrier witness inside the profile's proof, the walk shape is the same on both images
                raw, nshape0 = RTLX.bounded(n, va, end, FINALLY, RTLX.EXCEPT_RUNTIMES)
                code, cshape0 = RTLX.bounded(c, at, cend, handler, RTLX.compiled_except_handlers(bindings))
                assert len(raw) == item['size'] and len(code) == len(raw)
                assert (nshape0['labels'], nshape0['computed']) == (cshape0['labels'], cshape0['computed'])
                vcode, vraw = code, raw
                found = rules_bind(at, code, va, raw, item)
                rules2_bind(at, code, va, raw, item)
                receipt = RTLX.prove(code, at, c, raw, va, n, bindings, tls, spans=spans, source=unit_text(item),
                                     routine=item['symbol'][len(item['unit']) + 1:], compiled_finally=handler)
                sizes = receipt['instruction_sizes']
            elif L is LABEL:
"""
RTLX_EDITS = (
    ('import d7_catch_class as CATCH\n',
     'import d7_catch_class as CATCH\n# RTL exception dispatchers (wave 10 TOOLS, tools/d7_lifter/rules_wave.py RTLX_EDITS), SHA-pinned on its bases\n'
     'import d7_rtl_except_handler as RTLX\n'),
    ('RULES_LINK[BIDERET.PROFILE] = BIDERET  # rules wave 4: dead end-RET after a final computed jmp\n',
     'RULES_LINK[BIDERET.PROFILE] = BIDERET  # rules wave 4: dead end-RET after a final computed jmp\n'
     'RULES_LINK[RTLX.PROFILE] = RTLX  # wave 10: the RTL\'s BASM exception dispatchers\n'),
    ('            elif L is LABEL:\n', RTLX_BRANCH),
)
# Rows of d7-rtl-except-handler-v2 (wave 13, owner decision Q-EXECC-2; decomp/toolchain/c3/d7_rtl_except_handler_v2.py:
# System._DoneExcept, _RaiseAgain) take v1's branch with the row's own module: on top of RTLX_EDITS, the v2 module is
# imported and registered and the branch runs `L` (v1 or v2). Applied by pack_v3.py (patch_rtlx2) only to a round of
# that profile; RTLX_PROFILES and every other round's build are unchanged.
RTLX2_PROFILES = ('d7-rtl-except-handler-v2',)
RTLX2_EDITS = (
    ('import d7_rtl_except_handler as RTLX\n',
     'import d7_rtl_except_handler as RTLX\n'
     'import d7_rtl_except_handler_v2 as RTLX2  # wave 13 (Q-EXECC-2): v2 on the SHA-pinned v1\n'),
    ("RULES_LINK[RTLX.PROFILE] = RTLX  # wave 10: the RTL's BASM exception dispatchers\n",
     "RULES_LINK[RTLX.PROFILE] = RTLX  # wave 10: the RTL's BASM exception dispatchers\n"
     "RULES_LINK[RTLX2.PROFILE] = RTLX2  # wave 13: _DoneExcept/_RaiseAgain (label entry or computed jump, dead end-RET)\n"),
    (RTLX_BRANCH, RTLX_BRANCH.replace('            elif L is RTLX:\n', '            elif L is RTLX or L is RTLX2:\n')
     .replace('RTLX.', 'L.')),
)


def patch_rtlx2(text):
    """A round build with the RTL exception-dispatcher edits (RTLX_EDITS applied) gets the v2 module (RTLX2_EDITS)."""
    for old, new in RTLX2_EDITS:
        if text.count(old) != 1:
            raise SystemExit('rules_wave: RTLX build.py has no single ' + repr(old.strip()[:70]))
        text = text.replace(old, new)
    return text


# ------------------------------------- early finally transitions + dead DoneExcept completion (wave 10 TOOLS2, 2026-12-02)
# Rows of d7-except-compiler-tail-dead-done-v1 (decomp/toolchain/c3/d7_except_tail_dead_done.py) take the exception branch
# with the profile's own module (EXCEPT_LINKS), as the accepted exception link profiles of RULES2. pack.py applies these
# edits only to a round of that profile (xtdd=True), so every other round's build stays byte-identical.
XTDD_PROFILES = ('d7-except-compiler-tail-dead-done-v1',)
XTDD_EDITS = (
    ('import d7_catch_class as CATCH\n',
     'import d7_catch_class as CATCH\n# early finally transitions with the dead DoneExcept completion (wave 10 TOOLS2, tools/d7_lifter/rules_wave.py'
     ' XTDD_EDITS), SHA-pinned on its bases\nimport d7_except_tail_dead_done as XTDD\n'),
    ('                                       d7_except_dead_tail_link)}\n',
     '                                       d7_except_dead_tail_link)}\n'
     "EXCEPT_LINKS[XTDD.PROFILE] = XTDD  # wave 10 (TOOLS2): the exception branch with the profile's own prove and replay\n"),
)


def patch_build(text, rules2=True, rules3=True, rules4=True, split=False, nest=True, casegap=False, rtlx=False, xtdd=False):
    """The base round's build.py with the rules-wave branches (and, unless rules2=False, the RULES2 edits, then, unless
    rules3=False, the RULES3 edits, which need the RULES2 ones, then, unless rules4=False, the RULES4 edits, which need
    the RULES3 ones, and with split=True the index-split-v1 edits, which need the RULES4 ones, then, unless nest=False,
    the NEST edits (d7-catch-class-v1), applied only on top of the RULES4 edits, and with casegap=True the case-table
    gap edits (wave 10), with rtlx=True the RTL exception-dispatcher edits (wave 10), with xtdd=True the edits of
    d7-except-compiler-tail-dead-done-v1 (wave 10 TOOLS2), each applied only on top of the NEST edits); every edit must
    match exactly once."""
    if MARK in text:
        raise SystemExit('rules_wave: base build.py already carries the rules wave')
    for old, new in EDITS:
        if text.count(old) != 1:
            raise SystemExit('rules_wave: base build.py has no single ' + repr(old.strip()[:70]))
        text = text.replace(old, new)
    found = [a for a in CHAIN_ANCHORS if text.count(a) == 1]
    if len(found) != 1 or sum(text.count(a) for a in CHAIN_ANCHORS) != 1:
        raise SystemExit('rules_wave: base build.py has no single extent chain head')
    text = text.replace(found[0], ALIGN_CHAIN + found[0][len('            continue\n        '):])
    if rules2:
        for old, new in RULES2_EDITS:
            if text.count(old) != 1:
                raise SystemExit('rules_wave: rules-wave build.py has no single ' + repr(old.strip()[:70]))
            text = text.replace(old, new)
        if rules3:
            for old, new in RULES3_EDITS:
                if text.count(old) != 1:
                    raise SystemExit('rules_wave: RULES2 build.py has no single ' + repr(old.strip()[:70]))
                text = text.replace(old, new)
            if rules4:
                for old, new in RULES4_EDITS + (SPLIT_EDITS if split else ()):
                    if text.count(old) != 1:
                        raise SystemExit('rules_wave: RULES3 build.py has no single ' + repr(old.strip()[:70]))
                    text = text.replace(old, new)
    if split and not (rules2 and rules3 and rules4):
        raise SystemExit('rules_wave: index-split-v1 needs the RULES2/RULES3/RULES4 edits')
    if nest and rules2 and rules3 and rules4:
        # NEST (wave 8): after the RULES4 (and split) edits; like RULES4 under RULES3, only on top of the RULES4 build
        for old, new in NEST_EDITS:
            if text.count(old) != 1:
                raise SystemExit('rules_wave: RULES4 build.py has no single ' + repr(old.strip()[:70]))
            text = text.replace(old, new)
    if casegap:
        # wave 10 (case-table gaps): only on top of the NEST build
        if not (nest and rules2 and rules3 and rules4):
            raise SystemExit('rules_wave: the case-table gap edits need the RULES2/RULES3/RULES4 and NEST edits')
        for old, new in CASEGAP_EDITS:
            if text.count(old) != 1:
                raise SystemExit('rules_wave: NEST build.py has no single ' + repr(old.strip()[:70]))
            text = text.replace(old, new)
    if rtlx:
        # wave 10 (RTL exception dispatchers): only on top of the NEST build
        if not (nest and rules2 and rules3 and rules4):
            raise SystemExit('rules_wave: the RTL exception-dispatcher edits need the RULES2/RULES3/RULES4 and NEST edits')
        for old, new in RTLX_EDITS:
            if text.count(old) != 1:
                raise SystemExit('rules_wave: NEST build.py has no single ' + repr(old.strip()[:70]))
            text = text.replace(old, new)
    if xtdd:
        # wave 10 TOOLS2 (early finally transitions + dead DoneExcept completion): only on top of the NEST build
        if not (nest and rules2 and rules3 and rules4):
            raise SystemExit('rules_wave: the d7-except-compiler-tail-dead-done-v1 edits need the RULES2/RULES3/RULES4 and NEST edits')
        for old, new in XTDD_EDITS:
            if text.count(old) != 1:
                raise SystemExit('rules_wave: NEST build.py has no single ' + repr(old.strip()[:70]))
            text = text.replace(old, new)
    return text


# ------------------------------------------------------------------------ program carrier (wave 10 PROG, 2026-12-02)
# A round whose rows are a program's own routines (pack.py PROGRAM: every item carries `program`, its `text` is the whole
# .dpr) compiles that real program (<program>.dpr -> <program>.exe) instead of the GameTemplateBodies library. Its
# ordinary routines (e.g. the program's Finalization) take the ordinary paths unchanged; rows of d7-program-block-v1
# (decomp/toolchain/c3/d7_program_block.py: the main block, the PE entry point) get their own branch: both walks up to
# the terminal call @Halt0, the shared binders, the post-body PChar literals up to the end of CODE, the profile's proof
# (InitTable operand, entry points) and replay. pack.py applies these edits only to a program round (prog=<name>).
PROG_BRANCH = """        assert chunks[0]['start'] == va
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
"""
PROG_EDITS = (
    ('import d7_catch_class as CATCH\n',
     'import d7_catch_class as CATCH\n# program carrier (wave 10 PROG, tools/d7_lifter/rules_wave.py PROG_EDITS), SHA-pinned on address_link\n'
     'import d7_program_block as PROG\n'),
    ("    catches, catch_rows = {}, []  # NEST: d7-catch-class-v1\n",
     "    catches, catch_rows = {}, []  # NEST: d7-catch-class-v1\n"
     "    progs, progpchars = {}, {}  # PROG: program InitTable operands, post-body PChar literals up to the end of CODE\n"),
    ("        assert chunks[0]['start'] == va\n", PROG_BRANCH),
    ("| set(catches.values()) |", "| set(catches.values()) | set(progs.values()) | set(progpchars.values()) |"),
    ("                  data_ref_bindings=[",
     "                  program_bindings=dict(init_table=[dict(compiled_va=k, native_va=v) for k, v in sorted(progs.items())],\n"
     "                                        tail_pchars=[dict(compiled_va=k, native_va=v) for k, v in sorted(progpchars.items())]),  # PROG\n"
     "                  data_ref_bindings=["),
)
PROG_PROFILES = ('d7-program-block-v1',)


def program_build(text, program):
    """The carrier names of a program round: ENTRY/IMAGE and the MAP path are the program's (one match each)."""
    import re as _re
    found = _re.findall(r"^ENTRY, IMAGE = '(GameTemplateBodies\d+)\.dpr', '\1\.dll'$", text, _re.M)
    if len(found) != 1 or text.count("build/%s.map'" % found[0]) != 1 or not _re.fullmatch(r'[A-Za-z_]\w*', program):
        raise SystemExit('rules_wave: base build.py has no single library carrier name')
    text = text.replace("ENTRY, IMAGE = '%s.dpr', '%s.dll'" % (found[0], found[0]),
                        "ENTRY, IMAGE = '%s.dpr', '%s.exe'  # PROG: a program carrier" % (program, program))
    return text.replace("build/%s.map'" % found[0], "build/%s.map'" % program)


def patch_program(text, program):
    """wave 10 PROG: the program-carrier edits on top of a NEST build (patch_build with the RULES2/RULES3/RULES4 and NEST
    edits; pack.py calls it after patch_build, for a program round only): PROG_EDITS, each matching exactly once, then
    the program's carrier names (program_build). Every other round's build is untouched."""
    if MARK not in text or "    catches, catch_rows = {}, []  # NEST: d7-catch-class-v1\n" not in text:
        raise SystemExit('rules_wave: the program-carrier edits need the RULES2/RULES3/RULES4 and NEST edits')
    for old, new in PROG_EDITS:
        if text.count(old) != 1:
            raise SystemExit('rules_wave: NEST build.py has no single ' + repr(old.strip()[:70]))
        text = text.replace(old, new)
    return program_build(text, program)


def _tls():
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import d7_tls_link
    return d7_tls_link


def declared_threadvars(items, targets):
    """{Unit.Var: native VA} of the bound threadvars of all units (interface threadvars named dep_XXXXXXXX or bound by
    the round's targets, as the build reads them)."""
    tls = _tls()
    units = {}
    for g in items:
        units[g['unit']] = g['text']
        units.update(g.get('extra', {}))
    return tls.declared_threadvars(units, targets)


def dpr_witness(items, targets):
    """(units to append to `uses`, var declaration, statements) for the program file: one witness per bound threadvar
    (d7_tls_link.witness_source). The declaring units are already linked before the program, so appending them to the
    uses clause does not change the layout."""
    declared = declared_threadvars(items, targets)
    decl, body = _tls().witness_source(sorted(declared))
    listed = {g['unit'] for g in items}
    uses = []
    for q in sorted(declared):
        unit = q.rsplit('.', 1)[0]
        if unit not in listed and unit not in uses:
            uses.append(unit)
    return uses, decl, body
