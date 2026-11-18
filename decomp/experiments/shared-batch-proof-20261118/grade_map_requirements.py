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


def study(archives, prediction):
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
    require(forecast(archives/first['archive']/DPR, ref)==prediction, 'Precommitted forecast differs')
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
        active = prediction if n==0 else forecast(folder/DPR, ref)
        score = grade(active, entries)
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
    return dict(cutoff=CUTOFF, forecast=prediction, scores=scores, corrected_dpr_matches_prediction=exact_fix,
                historical_probe_count=len(starts), avoided_probe_ids=[starts[0]['id']] if avoidable else [],
                original_error=refusal, later_probe_end_to_end_success_claimed=False,
                compiler_launches=0, source_credit=0)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path, default=LOCAL)
    parser.add_argument('--forecast', type=Path, required=True)
    args = parser.parse_args()
    print(json.dumps(study(args.archives, json.loads(args.forecast.read_bytes())), indent=2))
