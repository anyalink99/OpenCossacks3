"""Fresh preservation and mode-boundary tests; historical execution scope is explicit."""
import json
from pathlib import Path
import checks
import policy

if __name__ == '__main__':
    policy.raw_git_environment()
    result = checks.run()
    expected = json.loads(Path(__file__).with_name('proof.json').read_bytes())
    policy.require(expected['regressions'] == result, 'Policy regression proof differs')
    checked = policy.audit()
    policy.require(policy.VERIFY in checked['fresh'], 'Policy verifier must execute fresh')
    print(json.dumps(dict(passed=True,regressions=result,historical_scripts=len(checked['historical']),
                         fresh_scripts=checked['fresh'],coverage_credit=0)))
