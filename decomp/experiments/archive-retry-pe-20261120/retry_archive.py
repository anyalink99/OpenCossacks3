"""A frozen-snapshot retry ranking and an impact report for archived consumers."""
from collections import defaultdict
from hashlib import sha256
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(EXP/'first-trial-bindings-20261119'))
from compare import cohort, run_arm, Carrier, boundary_evidence


def read(path):
    return json.loads(path.read_bytes())


def save(path, result):
    path.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')


def freeze(snapshots):
    previous = {}
    result = []
    for snap in snapshots:
        scope = snap['archive_sha256']
        options = snap['options']
        known = {(d['compiled'],d['native']) for f in options for b in f['bodies'] for d in b['bindings']
                 if d['statuses']==['recorded_pair']}
        new = known - previous.get(scope,known)
        new_rows = defaultdict(dict)
        family_metrics = {}
        for option in options:
            usable = set()
            for b in option['bodies']:
                required = {(d['compiled'],d['native']) for d in b['bindings']}
                ready = not b['blocked'] and required <= known
                for pair in required & new:
                    new_rows[pair][b['va']] = dict(size=b['size'], symbol=b['symbol'], ready=ready,
                                                  unresolved=sorted(required-known))
                    if ready:
                        usable.add(b['va'])
            family_metrics[option['storage']] = sum(b['size'] for b in option['bodies'] if b['va'] in usable)
        baseline = snap['orders']['rate']
        promoted = sorted(baseline,key=lambda key:-family_metrics[key])
        facts = [dict(compiled=a,native=b,consumers=consumers,
                      ready_bodies=sum(v['ready'] for v in consumers.values()),
                      ready_bytes=sum(v['size'] for v in consumers.values() if v['ready']))
                 for (a,b),consumers in sorted(new_rows.items())]
        result.append(dict(label=snap['label'],selection=snap['selection'],archive_sha256=scope,
                           options=options, orders={**snap['orders'],'new_fact':promoted}, facts=facts))
        previous.setdefault(scope,set()).update(known)
    return result


def grade(archive, frozen):
    output = []
    for snap, later in zip(frozen,archive['snapshots'],strict=True):
        if snap['label'] != later['label']:
            raise ValueError('Mismatched historical snapshots')
        verified = {va for r in later['policies']['rate']['curve'] for va in r['observed']}
        eligible = {o['storage']:o['bodies'] for o in snap['options']}
        def top(order, cutoff):
            bodies = {b['va']:b['size'] for storage in order[:cutoff] for b in eligible[storage]
                      if b['va'] in verified}
            return sum(bodies.values())
        def ranks(order):
            return [i for i,storage in enumerate(order,1) if any(b['va'] in verified for b in eligible[storage])]
        result = {s:dict(top={str(k):top(o,k) for k in (3,5,10)},observed_ranks=ranks(o))
                  for s,o in snap['orders'].items()}
        for s in ('size','ready','rate'):
            if result[s]['top'] != later['policies'][s]['top']:
                raise ValueError('Original ranking results changed')
        output.append(dict(label=snap['label'], facts=snap['facts'], grade=result,
                           moved=snap['orders']['rate'] != snap['orders']['new_fact']))
    return output


def verdicts(carrier, bodies, pairs):
    observed = {}
    for name,b in bodies.items():
        try:
            proof = carrier.prove(b,pairs)
            observed[name] = dict(passed=True,sha256=sha256(
                json.dumps(proof,sort_keys=True).encode()).hexdigest())
        except (ValueError,AssertionError,KeyError) as error:
            observed[name] = dict(passed=False,reason=str(error))
    return observed


def compare(before,after):
    categories = defaultdict(list)
    for name,b in before.items():
        a = after[name]
        if a['passed']:
            category = ('retained' if a == b else 'changed') if b['passed'] else 'newly_passing'
        else:
            category = 'lost' if b['passed'] else 'still_refused'
        categories[category].append(name)
    return dict(categories)


def impact():
    result = []
    for i,(family,home,receipt,record,path) in enumerate(cohort()):
        historical = run_arm(i,'previous_shared',False)
        bodies = {b['symbol']:b for b in family['bodies']}
        carrier = Carrier(home,receipt)
        old,_ = boundary_evidence(family,carrier.images,carrier.entries,carrier.mapped,carrier.idr,carrier.frozen)
        known,witnesses,plan = carrier.plan(list(bodies.values()))
        new = {**known,**{ca:va for ca,(va,_) in witnesses.items()}}
        before = verdicts(carrier,bodies,old)
        after = verdicts(carrier,bodies,new)
        references = {r['symbol']:sha256(json.dumps(r,sort_keys=True).encode()).hexdigest()
                      for r in read(path/'proof.json')['functions']}
        if any(v.get('sha256') != references[name] for name,v in after.items()):
            raise ValueError('Strict archive check differs')
        poisons = []
        # One independently witnessed pair at a time, testing all bodies in the carrier,
        # including those that do not depend on the selected pair.
        for fact in plan['bindings']:
            consumers = set(fact['consumers']['symbols'])
            if fact['basis'] is None or len(consumers)<2:
                continue
            ca,va = fact['compiled'],fact['native']
            poisoned = verdicts(carrier,bodies,{**new,ca:va+4})
            delta = compare(after,poisoned)
            if set(delta.get('lost',[])) != consumers or delta.get('changed'):
                raise ValueError('Affected bodies do not match the observed losses')
            poisons.append(dict(binding=ca,candidate=va,delta=delta))
        result.append(dict(family=i,receipt=receipt,previous_attempts=historical['attempts'],
                           prepared_attempts=len(bodies),before=before,after=after,
                           delta=compare(before,after),shared_substitutions=poisons))
        print('Impact',i,len(bodies),len(poisons),flush=True)
    if (sum(r['prepared_attempts'] for r in result),sum(r['previous_attempts'] for r in result)) != (17,40):
        raise ValueError('Historical body cohort changed')
    if not any(r['shared_substitutions'] for r in result):
        raise ValueError('No common binding control ran')
    return result


def main(out):
    data = EXP/'last-dependency-20261119'
    raw = (data/'historical-forecast.json').read_bytes()
    snapshots = json.loads(raw)
    candidates = freeze(snapshots)
    save(out/'rankings-frozen.json',candidates)
    archive = read(data/'historical-results.json')
    if len(candidates)!=11 or archive['forecast_sha256']!=sha256(raw).hexdigest():
        raise ValueError('Wrong frozen forecast')
    save(out/'ranking.json',grade(archive,read(out/'rankings-frozen.json')))
    print('Ranked',len(candidates),'snapshots',flush=True)
    save(out/'impact.json',impact())


if __name__ == '__main__':
    main(Path(sys.argv[1]))
