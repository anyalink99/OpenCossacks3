"""Compare cold and warm witness preparation on the same six VCL142 families."""

import argparse
from pathlib import Path
from statistics import median
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
OLDER = HERE.parent/'recovery-techniques-20261120'
sys.path.insert(0, str(OLDER))
from route_benchmark import (BASE, CREATE, METRICS, ROOT, WITNESS, Carrier, Evidence, Snapshot,
                             cohort, forms, grade, initial_bindings, prepare, read, require, run_arm, save, v)
from recovery_installed_witnesses import InstalledWitnesses
from screen_followup import negative_controls


def installed(carrier):
    return InstalledWitnesses(ROOT, WITNESS, carrier.frozen['pins']['binary_sha256'],
                              carrier.compiler_config, carrier.frozen['sources'])


def controls(work, carrier, sets, earlier, chosen):
    screen = dict(sets[CREATE][0], verification_profile='constructor')
    base, needs = initial_bindings(carrier, {k: sets[k][0] for k in (CREATE, METRICS)}, earlier)
    provider = installed(carrier)
    facts = provider.find(carrier.images, carrier.mapped, needs, chosen)
    require(len(facts) == 2 and provider.stats['donor_replays'] == 1, 'One donor must verify both callback pairs')
    require(not provider.find(carrier.images, carrier.mapped, {(a,b+4) for a,b in needs}, chosen),
            'Substituted address matched an installed witness')
    require(not provider.find(carrier.images, carrier.mapped, needs, chosen | {0x47A0FC}), 'Excluded donor still used')
    from recovery_family_evidence import FamilyEvidence
    initial, verified, plan = carrier.plan([screen], FamilyEvidence(carrier), installed(carrier))
    proof = carrier.prove(screen, initial | {a:b for a,(b,_) in verified.items()})
    grade({CREATE: proof})
    address_controls = negative_controls(carrier, screen, base[CREATE], {a:b for a,b,_ in facts})
    home = work/'fresh-1'
    receipt = v.sha((home/'producer.json').read_bytes())
    artifact_controls = []
    for extension in ('dll', 'map'):
        path = home/v.UNIT/'build'/f'{v.ENTRY}.{extension}'
        raw = path.read_bytes()
        try:
            path.write_bytes(raw + b'\0')
            try:
                Carrier(home, receipt)
            except ValueError as exc:
                require(str(exc) == 'Changed DLL/MAP/DCU', 'Wrong artifact rejection: '+str(exc))
                artifact_controls.append(dict(artifact=extension, error=str(exc)))
            else:
                raise ValueError('Substituted carrier accepted: '+extension)
        finally:
            path.write_bytes(raw)
    return dict(plan=plan['installed_witnesses'], strict_sha256=v.sha(v.ENC(proof)), source_credit=0,
                address=address_controls, artifacts=artifact_controls, excluded_donor=True)


def measure(output):
    selector = read(OLDER/'route-selector.json')
    selection = selector['selection']
    sets, chosen = cohort(selection, output)
    began = perf_counter()
    earlier = Evidence(Snapshot({**selection, 'head': BASE}))
    existing_snapshot_seconds = perf_counter()-began
    _, _, project, _ = v.s.base.p.inputs()
    sources = read(forms.FROZEN)['sources']
    rows = []
    expected = None
    old_options = {**selection, 'head': WITNESS, 'remote_main': WITNESS}
    for run in range(1,4):
        home = output/f'fresh-{run}'
        began = perf_counter()
        prepare(home, project, sources, fresh=True)
        receipt = v.sha((home/'producer.json').read_bytes())
        carrier = Carrier(home, receipt)
        carrier.index_bounds()
        setup = perf_counter()-began
        if run == 1:
            first_carrier = carrier

        provider = None
        for which in (('older', 'batch') if run % 2 else ('batch', 'older')):
            began = perf_counter()
            if which == 'older':
                later = Evidence(Snapshot(old_options))
                catalog = perf_counter()-began
                proofs, cold = run_arm(carrier, sets, chosen, earlier, later, setup, False)
                extra = {}
            else:
                provider = installed(carrier)
                catalog = perf_counter()-began

                def lookup(needs):
                    return {a:b for a,b,_ in provider.find(carrier.images, carrier.mapped, needs, chosen)}

                proofs, cold = run_arm(carrier, sets, chosen, earlier, None, setup, True, lookup=lookup)
                extra = dict(provider.stats)
            if expected is None:
                expected = proofs
            require(proofs == expected, 'Cold strict proofs differ')
            rows.append(dict(run=run, mode=which+'_cold', added_catalog_seconds=catalog,
                             elapsed_seconds=cold['seconds']+catalog, **cold, **extra))
            if which == 'older':
                proofs, warm = run_arm(carrier, sets, chosen, earlier, later, setup, False)
            else:
                before = dict(provider.stats)
                proofs, warm = run_arm(carrier, sets, chosen, earlier, None, setup, True, lookup=lookup)
                extra = {key: value-before[key] for key, value in provider.stats.items()}
                require(extra['blob_reads'] == extra['parsed_blobs'] == 0, 'Warm query reread the Git snapshot')
            require(proofs == expected, 'Warm strict proofs differ')
            rows.append(dict(run=run, mode=which+'_warm', added_catalog_seconds=0,
                             elapsed_seconds=warm['seconds'], **warm, **extra))
        print(run, [(r['mode'], round(r['elapsed_seconds'],3)) for r in rows if r['run']==run], flush=True)
    grade(expected)
    save(output, 'witness-measurements', dict(
        existing_snapshot_seconds=existing_snapshot_seconds,
        medians={mode: {k: median(x[k] for x in rows if x['mode']==mode)
                        for k in ('elapsed_seconds', 'strict_attempts', 'strict_bytes')}
                 for mode in dict.fromkeys(x['mode'] for x in rows)},
        proof_sha256={k:v.sha(v.ENC(p)) for k,p in expected.items()}, samples=rows, source_credit=0))
    save(output, 'witness-controls', controls(output, first_carrier, sets, earlier, chosen))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path)
    out = parser.parse_args().output.resolve()
    require(out.is_relative_to(ROOT/'.local') and out != ROOT/'.local', 'Use an isolated .local directory')
    out.mkdir(parents=True)
    measure(out)
