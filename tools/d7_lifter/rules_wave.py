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
               'd7-plain-imm-frames-bounds-v1', 'd7-plain-imm-basm-bounds-v1', 'd7-basm-opcodes-v1', 'd7-frames-opcodes-v1')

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


def patch_build(text):
    """The base round's build.py with the rules-wave branches; every edit must match exactly once."""
    if MARK in text:
        raise SystemExit('rules_wave: base build.py already carries the rules wave')
    for old, new in EDITS:
        if text.count(old) != 1:
            raise SystemExit('rules_wave: base build.py has no single ' + repr(old.strip()[:70]))
        text = text.replace(old, new)
    found = [a for a in CHAIN_ANCHORS if text.count(a) == 1]
    if len(found) != 1 or sum(text.count(a) for a in CHAIN_ANCHORS) != 1:
        raise SystemExit('rules_wave: base build.py has no single extent chain head')
    return text.replace(found[0], ALIGN_CHAIN + found[0][len('            continue\n        '):])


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
