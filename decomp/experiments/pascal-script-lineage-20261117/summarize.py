"""Freeze this identification survey and explicitly reject generic match evidence."""
import json
from acquire import ROOT, OUT, LOCAL, save, sha


def main():
    source = json.loads((OUT / 'source-comparison.json').read_bytes())
    history = json.loads((OUT / 'all-history.json').read_bytes())
    compiled = json.loads((OUT / 'compiled-probes.json').read_bytes())
    rows = []
    for p in compiled['probes']:
        lengths = [m['size'] for hit in p.get('literal', []) for m in hit['matches']]
        shapes = p.get('script_window_structural', [])
        rows.append({'label': p['label'], 'exit_code': p['compiler_exit_code'],
                     'linked_symbols': p.get('linked_symbols', 0), 'literal_candidates': len(p.get('literal', [])),
                     'max_literal_bytes': max(lengths, default=0), 'structural_candidates': len(shapes),
                     'max_structural_bytes': max([s['size'] for s in shapes], default=0)})
    paths = [ROOT / p for p in (
        'decomp/game/cossacks.exe', 'decomp/reference/native_ranges.json',
        'decomp/reference/delphi_metadata.json',
        'decomp/experiments/script-engine-20261025/fingerprint.json',
        'decomp/experiments/script-engine-20261025/README.md',
        'decomp/experiments/script-engine-20261025/rpc/compiler-name-disassembly.json',
        'decomp/experiments/dwscript-survey-20261117/survey.py',
        'decomp/recovered/tools/Delphi7/bin/DCC32.EXE',
        'decomp/toolchain/c3/geometry_catalog.py', 'decomp/toolchain/c3/rtl_catalog.py',
        'decomp/toolchain/c3/inventory.py')]
    paths += sorted(p for p in OUT.iterdir() if p.suffix in ('.py', '.json', '.md')
                    and p.name not in ('summary.json', 'verification.json'))
    save('summary.json', {
        'conclusion': 'No identified source/version relationship to the native ds*/x64_* engine; no recovered bytes',
        'source_credit': 0, 'snapshot_count': len(source['candidates']),
        'history_commits': history['commits'], 'history_source_blobs': history['source_blobs'],
        'history_source_bytes': history['source_bytes'], 'history_marker_matches': len(history['matches']),
        'probes': rows,
        'adjudication': [
            {'kind': 'literal', 'result': 'All exact complete-body candidates are at most seven bytes: generic field/count/min helpers. No independent owner identity.'},
            {'kind': 'structural_17', 'result': 'IFPS ErrorType string-return methods match the shape of native compiler-name method 0052F5C8. Native returns x64 Compiler, not Error/Hint/Warning; pointer masking is not literal identity.'},
            {'kind': 'structural_45', 'result': 'TPSProcedure, TPSRuntimeAttribute and TPSProcRec destructors all match native 0051702C after reference masking. Source bodies only free one field then call inherited Destroy; three unrelated classes in one library already share this shape. No established native owner/bindings.'},
            {'kind': 'other_structural', 'result': 'Seven-to-nineteen-byte collection/property accessors, with multiple candidate native addresses; no established class/field ownership.'}],
        'limits': ['CajScript 1.0 standalone sources not acquired; IFPS2 history is not a comparison of every old release.',
                   'Six author-site Wayback ZIP replays have SHA1/CDX mismatch; saved for exploratory comparison only, not authenticated historical vendor identity.',
                   'RemObjects HEAD and 2013 unmodified D7 compiler runs exited 0xC0000005 with no diagnostic; not successful binary comparisons.',
                   'Whole historical Git scan covers eight rare markers; full class/unit/literal comparison covers the sixteen selected source sets.',
                   'Literal comparison uses the historical fixed native function index; structural comparison only 00517000..00536300. Outside-index/unlinked source code not exhaustively compared.',
                   'No DLL execution, gameplay test, source-edit behavior verification, native installation or accepted-ledger update.'],
        'inputs': [{'path': p.relative_to(ROOT).as_posix(), 'sha256': sha(p.read_bytes())} for p in paths]})
    print('Frozen', len(paths), 'inputs;', len(rows), 'probes; zero source credit')


if __name__ == '__main__':
    main()
