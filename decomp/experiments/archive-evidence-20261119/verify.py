"""Exercise the seven archive work packages and fail closed on substituted evidence."""
from collections import Counter
from contextlib import redirect_stdout
import io
import json
from pathlib import Path
import runpy
import sys
from tempfile import TemporaryDirectory
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_archive_evidence import (ArchiveEvidence, BASE, CARRIERS, PRODUCTS,
                                      checked, compiler_findings, library)
from recovery import main

SYMBOLS = ('ComCtrls.TToolButton.SetDown','Forms.HookHintHooks','Graphics.InitScreenLogPixels',
           'Controls.TControl.BeginDrag','Dialogs.TFindDialog.MessageHook','WinHelpViewer.TWinHelpViewer.GetViewerName')


def rejected(f):
    try:
        f()
    except ValueError as exc:
        return str(exc)
    raise AssertionError('Substitution passed')


def compiler():
    first, = compiler_findings('literal or named')
    second, = compiler_findings('trimmed set')
    literal = [r['relocated_targets'][0] for r in first['methods'].values()]
    assert [r['section'] for r in literal]==['CODE','CODE','DATA']
    assert len({r['bytes'][:4] for r in literal})==1
    bounds = [[s for s in r['instructions'] if s.startswith('cmp al,')] for r in second['methods'].values()]
    assert bounds==[['cmp al, 0x4f'],['cmp al, 0x47'],['cmp al, 0x4f']]
    assert [r['relocated_targets'][0]['bytes'] for r in second['methods'].values()][::2]==['00fd7ffc87fbffff1f02']*2
    return dict(literal_sections=[r['section'] for r in literal],membership_bounds=bounds)


def queue():
    measure = runpy.run_path(str(HERE.parent/'shared-carrier-sequence-20261119/measure.py'))
    oracle = runpy.run_path(str(HERE.parent/'controls-boundary-plan-20261119/measure.py'))
    refs = json.loads((HERE.parent/'idr-lazy-plan-20261119/results.json').read_bytes())
    out = io.StringIO()
    with redirect_stdout(out):
        assert main(measure['command'](()))==2
    r = json.loads(out.getvalue())
    plan = oracle['sha'](oracle['normalized'](r))
    assert plan==refs['plans']['queue']['plan_sha256']
    proofs = {a['symbol']:a['proof_sha256'] for a in r['queue']['attempts']}
    assert proofs==refs['proof_sha256']
    return dict(plan_sha256=plan,proofs=len(proofs),decisions=len(r['verdicts']),bindings=len(r['bindings']))


def verify():
    a = ArchiveEvidence()
    refs = library(a)
    assert sum(len(r['definitions']) for r in refs)==40
    assert sorted(r['adapted'] for r in refs if r['legie'])==[False,True]
    findings = {s:a.finding(s)[0] for s in SYMBOLS}
    assert all(x['controls'] and x['source']['declaration_lines'] for x in findings.values())
    assert not a.finding('Unknown.ArchiveMethod')
    resource = a.text('Canvas does not allow drawing')
    assert len(resource)==2 and all(x['referrers'] for x in resource)
    assert a.text('Canvas does not allow')==[]
    assert a.text('Canvas does not allow',True)==resource
    ansi = a.text('Arial',encoding='latin1')
    assert any(x['referrers'] for x in ansi) and not a.text('Aria',encoding='latin1')
    graphs = {s:a.graph(s)[0] for s in SYMBOLS}
    hooks = graphs['Forms.HookHintHooks']
    store, = [w for w in hooks['writes'] if w['value'].get('storage')=='HintHook']
    assert store['value']['api']=='SetWindowsHookEx' and len(store['fallthrough_conditions'])>=2 and hooks['callers']
    assert any(w['target'] is None for w in graphs['Dialogs.TFindDialog.MessageHook']['writes'])
    classes = [b for d in graphs['Controls.TControl.BeginDrag']['dependencies']
               for b in d['boundaries'] if 'rtti' in b]
    assert classes and all(r['rtti'] for r in classes)
    baseline = a.audit()
    assert [r['value'] for r in baseline['indexed_table_elements']]==[1027,1026]
    assert baseline['initializers'] and baseline['multiple_named_views']
    assert any(r['kind']=='complete6byte_import_thunk_identity' for group in a.boundaries.values() for r in group)

    # Inject a second compiled storage cell for one native cell in one carrier.
    native,rows = next((va,v) for va,v in a.boundaries.items() if any(b['kind']=='native_class_reference_cell' for b in v))
    row = next(b for b in rows if b['kind']=='native_class_reference_cell')
    with patch.dict(a.boundaries,{native:rows+[dict(row,compiled=row['compiled']+4)]}):
        assert any(d['native_va']==native and d['archive']==row['archive'] for d in a.audit()['candidate_duplicate_storage'])
    target = next(r for r in a.excluded if r['symbol']==SYMBOLS[0])
    damaged = dict(target,error=target['error'].replace('008f39f0','008f39f4'))
    assert damaged['error']!=target['error']
    with patch.object(a,'excluded',[damaged]):
        assert not a.finding(SYMBOLS[0])[0]['controls']
    with patch.object(a,'resource',return_value=('wrong label',resource[0]['native_va'],0)):
        text_error = rejected(lambda:a.text(resource[0]['text']))
    with TemporaryDirectory(dir=ROOT/'.local') as tmp:
        path = Path(tmp)/'copy.map'
        original = ROOT/(PRODUCTS[CARRIERS[1]][0]+'.map')
        raw = original.read_bytes()
        path.write_bytes(raw[:-1]+bytes([raw[-1]^1]))
        rejected(lambda:checked(path,PRODUCTS[CARRIERS[1]][2]))
    adapted = ROOT/next(r['path'] for r in refs if r['legie'] and r['adapted'])
    read = Path.read_bytes
    with patch.object(Path,'read_bytes',lambda p: read(p)+b' ' if p==adapted else read(p)):
        source_error = rejected(lambda:library(a))
    return dict(base=BASE,queue=queue(),compiler=compiler(),library=refs,findings=findings,
                text=dict(resource=resource,ansi=ansi),state=dict(hook_assignment=store,
                callers={s:len(g['callers']) for s,g in graphs.items()},
                unresolved={s:g['next_checks'] for s,g in graphs.items()}),class_example=classes[0],
                inventory=dict(native_targets=baseline['boundary_targets'],proof_bodies=len(a.bodies),
                    map_checks={c:len(a.proofs[c]['functions']) for c in CARRIERS},
                    kinds=dict(Counter(r['kind'] for rs in a.boundaries.values() for r in rs)),
                    multiple_named_views=len(baseline['multiple_named_views']),
                    candidate_duplicate_storage=baseline['candidate_duplicate_storage'],
                    conflicting_storage_targets=baseline['conflicting_storage_targets'],
                    storage_rows_without_map_name=baseline['storage_rows_without_map_name'],
                    initializers=len(baseline['initializers']),table=baseline['indexed_table_elements'],
                    accepted_missing_full_span=baseline['accepted_entries_missing_full_pascal_span'],
                    installed_without_ledger_entry=len(baseline['installed_entries_without_ledger_entry'])),
                negative=dict(wrong_text=text_error,changed_source=source_error,
                    substituted_map_rejected=True,wrong_operand_rejected=True,injected_duplicate_reported=True))


if __name__=='__main__':
    (HERE/'evidence.json').write_text(json.dumps(verify(),indent=2)+'\n')
