"""Assess a readiness-first hybrid against frozen rankings and recorded clocks."""
from hashlib import sha256
import json
from pathlib import Path
from statistics import median
import sys

HERE = Path(__file__).resolve().parent
DATA = HERE.parent/'last-dependency-20261119'


def signature(rows):
    return sha256(json.dumps(rows,sort_keys=True,separators=(',',':')).encode()).hexdigest()


def freeze(snapshots):
    schedules = {}
    for s in snapshots:
        # Ready candidates precede blocked ones. Preserve the estimated-rate
        # ordering within each group and use no result from the next receipt.
        options = {o['storage']:o for o in s['options']}
        hybrid = sorted(s['orders']['rate'],key=lambda x:options[x]['score']['ready']==0)
        schedules[s['label']] = dict(options=options,orders={**s['orders'],'ready_then_rate':hybrid})
    return schedules


def replay_clock(trace, initial, budget):
    elapsed = initial
    accepted = {}
    attempts = 0
    first = None
    for measured in trace:
        if elapsed >= budget:
            break
        for event in measured['events']:
            if elapsed+event['seconds']>budget:
                break
            attempts += 1
            if event['verified_core']:
                accepted[event['va']] = event['size']
                if first is None:
                    first = elapsed+event['seconds']
        elapsed += measured['seconds']
    return dict(bytes=sum(accepted.values()),attempts=attempts,first=first,
                bytes_hour=3600*sum(accepted.values())/budget)


def grade(schedules, receipts, archive):
    results = []
    clocks = {row['label']:row['policies'] for row in archive['snapshots']}
    for receipt in receipts['snapshots']:
        label = receipt['label']
        policies = schedules[label]
        observed = {va for r in receipt['policies']['rate']['curve'] for va in r['observed']}
        by_policy = {}
        for mode,order in policies['orders'].items():
            by_policy[mode] = dict(top={str(k):sum({b['va']:b['size'] for storage in order[:k]
                                                        for b in policies['options'][storage]['bodies']
                                                        if b['va'] in observed}.values())
                                        for k in (3,5,10)})
            if mode in receipt['policies'] and by_policy[mode]['top']!=receipt['policies'][mode]['top']:
                raise ValueError('Original ranking did not reproduce')
            budget_rows = {}
            if label in clocks:
                trace = [archive['traces'][signature(policies['options'][storage]['bodies'])] for storage in order]
                for budget in (5,7,10):
                    rounds = [replay_clock([f[rep] for f in trace],start,budget)
                              for rep,start in enumerate(archive['startup'])]
                    if mode in clocks[label] and [r['bytes'] for r in rounds]!=[
                            r['budgets'][str(budget)] for r in clocks[label][mode]]:
                        raise ValueError('Original saved-clock outcomes did not reproduce')
                    budget_rows[str(budget)] = dict(bytes=median(r['bytes'] for r in rounds),
                                                     attempts=median(r['attempts'] for r in rounds),
                                                     bytes_hour=median(r['bytes_hour'] for r in rounds),
                                                     first_seconds=median(r['first'] for r in rounds)
                                                     if all(r['first'] is not None for r in rounds) else None)
            by_policy[mode]['clock'] = budget_rows
        results.append(dict(label=label,policies=by_policy))
    return results


def main(out):
    raw = (DATA/'historical-forecast.json').read_bytes()
    schedules = freeze(json.loads(raw))
    frozen_ranks = {label:values['orders'] for label,values in schedules.items()}
    (out/'rankings-frozen.json').write_text(json.dumps(frozen_ranks,indent=2)+'\n',encoding='utf8')
    future = json.loads((DATA/'historical-results.json').read_bytes())
    if future['forecast_sha256']!=sha256(raw).hexdigest():
        raise ValueError('Changed archive forecast')
    clock = json.loads((DATA/'historical-clock.json').read_bytes())
    results = grade(schedules,future,clock)
    if len(results)!=11 or sum(bool(r['policies']['size']['clock']) for r in results)!=4:
        raise ValueError('Wrong ranking cohort')
    sums = {m:sum(r['policies'][m]['top']['10'] for r in results) for m in next(iter(frozen_ranks.values()))}
    result = dict(snapshots=results,top10=sums,observation_scope='frozen receipts and already recorded clocks',
                  formula='positive ready bytes first; descending estimated rate within each group')
    (out/'ranking15.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print('15',sums,flush=True)


if __name__ == '__main__':
    main(Path(sys.argv[1]))
