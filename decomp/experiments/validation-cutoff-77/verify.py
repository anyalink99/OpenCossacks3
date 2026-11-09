"""Fresh maintenance audit, never an alias for a recovery proof."""
import json,sys
import cutoff
checks=cutoff.flow.legacy.load(cutoff.EXP/'checks.py','_cutoff77_checks')

def main():
    freeze=sys.argv[1:]==['--freeze']
    if sys.argv[1:]not in [[],['--freeze']]:raise ValueError('Unknown argument')
    if freeze:
        if (cutoff.EXP/'proof.json').exists():raise ValueError('Frozen evidence already exists')
        (cutoff.EXP/'inputs-sha256.json').write_bytes(cutoff.flow.ENC(cutoff.inputs()))
    result=dict(schema=1,module='validation-cutoff-77',functions=[],regressions=checks.run(),
                checkpoint=cutoff.BASE,preservation=cutoff.preservation(),old_checkers_unchanged=True,coverage_credit=0)
    if freeze:(cutoff.EXP/'proof.json').write_bytes(cutoff.flow.ENC(result))
    else:
        cutoff.assignments(json.loads((cutoff.ROOT/'recovery/accepted.json').read_bytes()))
        if json.loads((cutoff.EXP/'proof.json').read_bytes())!=result:raise ValueError('Frozen maintenance proof differs')
    print(json.dumps(dict(passed=True,tests=result['regressions']['test_methods'],coverage_credit=0)))
if __name__=='__main__':main()
