"""Score an already saved precompile forecast against the first two ActionFamily carriers."""
import argparse
import json
from pathlib import Path
import sys

from action_archive import LOCAL, checked, helper, require

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent/'batch-preparation-20261118'))
from map_requirements import CUTOFF, forecast, lex, reference, sha, read_blobs

RESULT_COMMIT = '91e37f2d4d062348ff56c170a83b9b881da5a173'
UNIT = 'pascal-action-family/'
DPR = UNIT+'ActionFamily.dpr'


def grade(prediction, entries):
    required = prediction['required_symbols']
    seen = {r['symbol'] for r in entries}  # Same name lookup as the frozen terminals() helper.
    missing = [s for s in required if s not in seen]
    warned = prediction['warning_by_symbol']
    return dict(required=len(required), present=len(required)-len(missing), missing=missing,
                correctly_warned=[s for s in missing if s in warned],
                false_warnings=[s for s in warned if s in seen],
                missed=[s for s in missing if s not in warned])


def study(archives, prediction, rtl_archive=None, second_prediction=None):
    # Verify the independent forecast before scoring. Nothing from the second
    # DPR, maps, original refusal, or the later proof enters forecast().
    ref = reference()
    pfx = 'decomp/experiments/action-family-20261118/'
    journal_path, inventory_path = pfx+'journal.jsonl', pfx+'artifact-inventory.json'
    records = read_blobs(RESULT_COMMIT, [journal_path, inventory_path], False)
    journal = [json.loads(line) for line in records[journal_path].splitlines()]
    require(journal[0]['environment']['start_head']==CUTOFF, 'Cutoff differs from journal')
    inventory = json.loads(records[inventory_path])
    first, second = inventory[:2]
    graph = None
    if rtl_archive:
        from map_reachability import ReferenceGraph, applies, check_units, refine
        require(applies(HERE.parent/'action-family-20261118/build.py'), 'ActionFamily profile must apply')
        graph = ReferenceGraph(rtl_archive,ref)
    def predict(dpr):
        base = forecast(dpr,ref)
        if graph:
            check_units(dpr)
            return refine(base,graph)
        return base
    require(predict(archives/first['archive']/DPR)==prediction, 'Precommitted forecast differs')
    if graph:
        require(predict(archives/second['archive']/DPR)==second_prediction, 'Second forecast differs')
    def guard(event, _):
        if event in ('subprocess.Popen','os.system','os.spawn','os.posix_spawn'):
            raise RuntimeError('Child process forbidden during archive grading')
    sys.addaudithook(guard)
    b = helper().build
    native, _, _, _ = b.b.base.p.inputs()
    scores = []
    for n,record in enumerate((first, second)):
        folder = archives/record['archive']
        raw = {p:checked(folder/p, h['sha256']) for p,h in record['files'].items()}
        compiled = b.b.base.p.load_pe(raw[UNIT+'build/ActionFamily.dll'])
        entries = b.b.base.b.b.b.map_entries(raw[UNIT+'build/ActionFamily.map'].decode('cp1252'), compiled)
        active = prediction if n==0 else (second_prediction or forecast(folder/DPR, ref))
        score = grade(active, entries)
        if graph:
            before = grade(forecast(folder/DPR,ref),entries)
            score['baseline'] = {k:before[k] for k in ('correctly_warned','false_warnings','missed')}
        names = {r['symbol']:r['address'] for r in entries}
        try:
            b.b.terminals(compiled,native,names)
            refusal = None
        except KeyError as exc:
            refusal, = exc.args
        require(refusal==next(iter(score['missing']), None), 'Frozen helper disagrees with MAP grading')
        require(b'Borland Delphi' in raw[UNIT+'build/compiler.log'], 'Missing original DCC log')
        score.update(archive=record['archive'], dpr_sha256=sha(raw[DPR]),
                     map_sha256=sha(raw[UNIT+'build/ActionFamily.map']), first_missing_at_lookup=refusal,
                     suggested_classes=active['append_reference_classes'])
        scores.append(score)
    observed_dpr = (archives/second['archive']/DPR).read_bytes()
    exact_fix = prediction['proposed_dpr_tokens_sha256']==sha(lex(observed_dpr).encode())
    def other_sources(record):
        return {p:h for p,h in record['files'].items() if p.endswith(('.dpr','.pas')) and p!=DPR}
    require(other_sources(first)==other_sources(second), 'Other carrier source changed between probes')
    starts = [r for r in journal if r['event']=='run-start' and r['kind']=='proof']
    exploratory_command = starts[0]['command_sha256']
    starts = [r for r in starts if r['command_sha256']==exploratory_command]
    end = next(r for r in journal if r['event']=='run-end' and r['id']==starts[0]['id'])
    require(end['exit_code']==1 and len(starts)==4, 'Unexpected historical run sequence')
    refusal = scores[0]['first_missing_at_lookup']
    log = (LOCAL/'probe-01.log').read_text()
    require(refusal and f"KeyError: '{refusal}'" in log and 'names[symbol]' in log,
            'Original failure not reproduced')
    avoidable = exact_fix and refusal in prediction['warning_by_symbol'] and not scores[1]['missing']
    result = dict(cutoff=CUTOFF, forecast=prediction, scores=scores, corrected_dpr_matches_prediction=exact_fix,
                historical_probe_count=len(starts), avoided_probe_ids=[starts[0]['id']] if avoidable else [],
                original_error=refusal, later_probe_end_to_end_success_claimed=False,
                compiler_launches=0, source_credit=0)
    if graph:
        control = HERE.parent/'action-dispatch-20261117/verify.py'
        require(not applies(control),'ActionDispatch must not inherit the terminal requirements')
        result['negative_control'] = dict(producer=control.name,module=control.parent.name,
                                          producer_sha256=sha(control.read_bytes()),applicable=False,required=0,warnings=0)
    return result


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path, default=LOCAL)
    parser.add_argument('--forecast', type=Path, required=True)
    parser.add_argument('--rtl-archive', type=Path)
    parser.add_argument('--second-forecast', type=Path)
    args = parser.parse_args()
    if bool(args.rtl_archive)!=bool(args.second_forecast):
        parser.error('Supply both --rtl-archive and --second-forecast for transitive scoring')
    second = json.loads(args.second_forecast.read_bytes()) if args.second_forecast else None
    print(json.dumps(study(args.archives,json.loads(args.forecast.read_bytes()),args.rtl_archive,second),indent=2))
