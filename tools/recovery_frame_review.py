"""Re-check scanner refusals of Delphi frame bodies through both frame profiles.

For every refused pair whose native IDR name matches the compiled MAP symbol
(exactly, or after the OSW fork's osw->gl rename), using the saved carrier DLL/MAP:

1. ``d7_frames_bounds`` (try/finally any register, constructor frames) with the
   ordinary ``prove_body``/``replay_link`` proof; else
2. the versioned exception profiles in order (v1-v4 and the sparse-case v6:
   try/except, typed ``on`` tables, early finally exits, two-level case tables,
   recursion), each with its own prove/replay and pinned runtime identities.

Native bodies may extend past their indexed end up to the next indexed start
(handler stubs and epilogues); those bytes are reported as outside-index bytes.
Bindings: unique names, rename-aware names, class headers, installed symbols,
typed-constant windows and the finally runtime. Output is discovery only: each
ready body still needs its own experiment with a fresh compile and full proof.

    python tools/recovery_frame_review.py --scan .local/scan.json --out .local/frame-review.json
"""
import argparse
import bisect
from collections import Counter, defaultdict
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))

NATIVE_RUNTIMES = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0,
                   'raise': 0x404D7C, 'exit_finally': 0x404E00}
RUNTIME_NAMES = {'finally': 'system.@handlefinally', 'any': 'system.@handleanyexception',
                 'typed': 'system.@handleonexception', 'done': 'system.@doneexcept',
                 'raise': 'system.@raiseagain', 'exit_finally': 'system.@tryfinallyexit'}
FRAME_REASONS = ('frames_', 'graph_segment_or_seh_reference', 'recovery_seh_', 'd7_except_')


def rename(name):
    return name.casefold().replace('osw', 'gl')


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--scan', type=Path, action='append', required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    import pefile
    from recovery_compile_group import base
    from recovery_scan_inputs import names_and_bounds
    from address_link import prove_body, replay_link, sha
    import d7_frames_bounds as frames
    import importlib
    except_links = [importlib.import_module(m) for m in ('d7_except_link', 'd7_except_link_v2', 'd7_except_link_v3',
                                                         'd7_except_link_v4', 'd7_except_sparse_link')]
    import recovery_osw_bindings as osw

    native = base.engine.load_image()
    for role, va in NATIVE_RUNTIMES.items():   # pinned identities must still be the runtimes' entries
        assert native.get_offset_from_rva(va - native.OPTIONAL_HEADER.ImageBase) is not None, role
    ids, owners, _, _ = names_and_bounds()
    by_va = defaultdict(set)
    for name, vas in ids.items():
        for va in vas:
            by_va[va].add(rename(name))
    index = json.loads((ROOT / 'decomp/reference/native_ranges.json').read_bytes())
    starts = sorted(c['start'] for owner in index['ranges'].values() for c in owner['chunks'])
    project = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())

    pairs, paths = {}, {}
    for path in args.scan:
        scan = json.loads(path.read_bytes())
        for carrier in scan['carriers']:
            paths[carrier['carrier']] = carrier['path']
        rows = scan['results'] if isinstance(scan['results'], list) else list(scan['results'].values())
        for row in rows:
            reason = str(row.get('reason') or '')
            if not reason.startswith(FRAME_REASONS) or rename(row['symbol']) not in by_va.get(row['va'], ()):
                continue
            pairs.setdefault((row['va'], row['symbol'].casefold()), []).append((row['carrier'], row['compiled']))

    carriers, results = {}, []
    for (va, symbol), options in sorted(pairs.items()):
        outcome = dict(va=va, symbol=symbol, attempts=[])
        chunks = [(c['start'], c['end']) for c in index['ranges'].get(str(va), {}).get('chunks', [])]
        if not chunks:
            outcome['error'] = 'no indexed owner'
            results.append(outcome)
            continue
        last = max(end for _, end in chunks)
        native_upper = starts[bisect.bisect_right(starts, last - 1)] if bisect.bisect_right(starts, last - 1) < len(starts) else last
        for carrier, ca in options:
            if carrier not in carriers:
                mp = Path(paths[carrier])
                pe = pefile.PE(str(mp.with_suffix('.dll')))
                text = mp.read_text(encoding='latin-1')
                entries = base.map_entries(text, pe)
                known = dict(osw.renamed_name_bindings(entries, ids))
                known.update(osw.class_header_bindings(pe, native)[0])
                known.update(osw.installed_symbol_bindings(entries, pe, native, project)[0])
                known.update(base.engine.unique_bindings(entries, ids))
                by_name = defaultdict(set)
                for e in entries:
                    if e['segment'] == 1:
                        by_name[e['symbol'].casefold()].add(e['address'])
                runtimes = {role: next(iter(by_name[name])) for role, name in RUNTIME_NAMES.items()
                            if len(by_name.get(name, ())) == 1}
                if 'finally' in runtimes:
                    known[runtimes['finally']] = NATIVE_RUNTIMES['finally']
                tops = sorted(by_name_addr for names in by_name.values() for by_name_addr in names)
                data = [e['address'] for e in entries if e['segment'] == 2]
                carriers[carrier] = (pe, entries, known, runtimes, tops, data)
            pe, entries, known, runtimes, tops, data = carriers[carrier]
            i = bisect.bisect_right(tops, ca)
            upper = tops[i] if i < len(tops) else ca + 4096
            attempt = dict(carrier=carrier, compiled=ca)
            try:
                try:
                    code, _, cshape = frames.bounded(pe, ca, upper, (runtimes.get('finally'),))
                    raw, _, nshape = frames.bounded(native, va, native_upper, (NATIVE_RUNTIMES['finally'],))
                    attempt['profile'] = 'ordinary+' + frames.PROFILE
                    if len(code) != len(raw):
                        raise ValueError('size differs %d/%d' % (len(code), len(raw)))
                    spans = osw.data_window_spans(pe, entries, native, data)[0]
                    patches = prove_body(code, ca, pe, raw, va, native, known, spans=spans,
                                         finally_handlers=(NATIVE_RUNTIMES['finally'],))
                    proof = dict(schema=1, compiled_va=ca, native_va=va, size=len(code), compiled_sha256=sha(code),
                                 native_sha256=sha(raw), instruction_sizes=[], patches=patches,
                                 compiled_finally_handlers=[runtimes['finally']] if 'finally' in runtimes else [])
                    from address_link import decode
                    proof['instruction_sizes'] = [q.size for q in decode(code, ca)]
                    assert replay_link(code, ca, pe, va, proof) == raw
                except Exception as first:
                    if not str(first).startswith(('frames_handler', 'frames_registration', 'frames_unlink')):
                        raise
                    if set(RUNTIME_NAMES) - set(runtimes):
                        raise ValueError('carrier lacks exception runtimes') from first
                    failures = []
                    for except_link in except_links:
                        except_bounded = importlib.import_module(except_link.bounded.__module__).bounded
                        try:
                            code, cshape, _, _ = except_bounded(pe, ca, upper, runtimes)
                            raw, nshape, _, _ = except_bounded(native, va, native_upper, NATIVE_RUNTIMES)
                            if len(code) != len(raw):
                                raise ValueError('size differs %d/%d' % (len(code), len(raw)))
                            proof = except_link.prove(code, ca, pe, raw, va, native, known,
                                                      compiled_runtimes=runtimes, native_runtimes=NATIVE_RUNTIMES)
                            assert except_link.replay(code, ca, pe, va, proof) == raw
                            attempt['profile'] = except_link.PROFILE
                            break
                        except Exception as error:
                            failures.append(except_link.PROFILE + ': ' + str(error)[:80])
                    else:
                        raise ValueError(' | '.join(failures))
                if va + len(raw) < last:
                    raise ValueError('body does not cover its indexed chunks')
                attempt.update(ok=True, size=len(raw), indexed=sum(e - s for s, e in chunks),
                               outside=len(raw) - sum(e - s for s, e in chunks))
                outcome.update(ready=attempt)
                outcome['attempts'].append(attempt)
                break
            except Exception as error:
                attempt['error'] = repr(error)[:240]
                outcome['attempts'].append(attempt)
        results.append(outcome)
    ready = [r for r in results if 'ready' in r]
    summary = dict(pairs=len(results), ready=len(ready), ready_bytes=sum(r['ready']['size'] for r in ready),
                   reasons=Counter(r['attempts'][-1].get('error', 'ready')[:70] if r['attempts'] else r.get('error')
                                   for r in results).most_common(15))
    args.out.write_text(json.dumps(dict(summary=summary, results=results), indent=1))
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
