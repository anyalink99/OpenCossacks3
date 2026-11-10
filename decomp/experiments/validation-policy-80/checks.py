"""Real policy regressions: documentation freedom must not hide proof mutations."""
import copy
import io
import unittest
import policy as p


class Checks(unittest.TestCase):
    def setUp(self):
        self.old = {'AGENTS.md':'doc', 'README.md':'readme',
                    'decomp/recovered/pascal/Unit.pas':'source',
                    'decomp/toolchain/c3/address_link.py':'checker',
                    'decomp/experiments/old/proof.json':'proof',
                    'decomp/reference/native_ranges.json':'index'}

    def test_documentation_only(self):
        changed = dict(self.old, **{'AGENTS.md':'new policy', 'README.md':'short'})
        p.compare_trees(self.old, changed)
        changed['PROGRESS.md'] = 'new narrative'
        p.compare_trees(self.old, changed)

    def test_code_checker_proof_index_and_removal(self):
        for name in self.old.keys() - p.DOCS:
            changed = dict(self.old); changed[name] = 'mutated'
            with self.assertRaisesRegex(ValueError, 'Historical proof/code'):
                p.compare_trees(self.old, changed)
        changed = dict(self.old); del changed['AGENTS.md']
        with self.assertRaisesRegex(ValueError, 'removed'):
            p.compare_trees(self.old, changed)

    def test_shadows_and_unreviewed_exemptions(self):
        for name in ['decomp/recovered/pascal/shadow.pas', 'decomp/toolchain/c3/shadow.py',
                     'tools/hidden.py', 'decomp/experiments/old/README.md',
                     'decomp/experiments/old/extra-proof.json']:
            with self.assertRaisesRegex(ValueError, 'shadow'):
                p.compare_trees(self.old, dict(self.old, **{name:'injected'}))
        for name in p.NEW_FILES:
            p.compare_trees(self.old, dict(self.old, **{name:'new reviewed frontend'}))
        p.compare_trees(self.old, dict(self.old, **{'decomp/experiments/new/verify.py':'new obligation'}))

    def test_metadata_preserves_intervals_and_assignments(self):
        project = {'pascal_layers':[{'module':'old'}], 'image_base':4194304}
        ledger = {'functions':[{'va':1,'ranges':[[1,5]]}], 'binary_sha256':'binary',
                  'index_sha256':'index','denominator':2997258,'experiments':['old.json'],
                  'experiment_verifiers':{'old.json':'old.py'}}
        p.metadata(project, project, ledger, ledger)
        for key in ['binary_sha256','index_sha256','denominator','functions','experiment_verifiers']:
            bad = copy.deepcopy(ledger); bad[key] = [] if key=='functions' else {} if key=='experiment_verifiers' else 'changed'
            with self.assertRaises(ValueError): p.metadata(project, project, ledger, bad)
        bad = copy.deepcopy(ledger); bad['experiment_verifiers']['new.json'] = 'old.py'
        with self.assertRaisesRegex(ValueError, 'historical verifier'): p.metadata(project,project,ledger,bad)
        bad = copy.deepcopy(project); bad['pascal_layers'][0]['module'] = 'changed'
        with self.assertRaises(ValueError): p.metadata(project,bad,ledger,ledger)

    def test_complete_execution_required(self):
        sha = p.load_json(p.BASE, 'decomp/recovered/project.json')['original_sha256']
        good = dict(passed=True,complete=True,head=p.BASE,full_EXE_sha256=sha,
                    plan=dict(required=['a','b'],historical=['a'],additional_fresh=['b']),
                    results=[dict(kind='history'),dict(kind='fresh',script='b',exit_code=0,isolated_snapshot=True)])
        p.validate_history_result(good,['a','b'])
        for key,value in [('complete',False),('passed',False),('head','wrong'),('full_EXE_sha256','wrong'),('results',[])]:
            bad = copy.deepcopy(good); bad[key] = value
            with self.assertRaises(ValueError): p.validate_history_result(bad,['a','b'])
        for change in ['fail','duplicate','missing']:
            bad = copy.deepcopy(good)
            if change == 'fail': bad['results'][1]['exit_code']=1
            elif change == 'duplicate': bad['results'].append(dict(bad['results'][1]))
            else: bad['results'].pop()
            with self.assertRaises(ValueError): p.validate_history_result(bad,['a','b'])

    def test_maintenance_refuses_source_growth_or_installed_changes(self):
        project = {'pascal_layers':[{'module':'old'}], 'image_base':4194304}
        ledger = {'functions':[{'va':1,'ranges':[[1,5]]}], 'binary_sha256':'binary',
                  'index_sha256':'index', 'denominator':2997258, 'indexed_bytes':4,
                  'experiments':['old.json'], 'experiment_verifiers':{'old.json':'old.py'}}
        added = copy.deepcopy(ledger)
        added['experiments'].append('maintenance.json')
        added['experiment_verifiers']['maintenance.json'] = 'maintenance.py'
        p.maintenance_contract(project, project, ledger, added)
        for key,value in [('pascal_layers', project['pascal_layers'] + [{'module':'new'}]),
                          ('image_base', 123)]:
            bad = dict(project, **{key:value})
            with self.assertRaisesRegex(ValueError, 'unchanged installed'):
                p.maintenance_contract(project, bad, ledger, added)
        for key,value in [('functions', ledger['functions'] + [{'va':5,'ranges':[[5,8]]}]),
                          ('indexed_bytes', 7), ('denominator', 1), ('binary_sha256', 'other')]:
            bad = dict(added, **{key:value})
            with self.assertRaisesRegex(ValueError, 'unchanged accepted'):
                p.maintenance_contract(project, project, ledger, bad)
        bad = copy.deepcopy(added)
        bad['experiment_verifiers']['maintenance.json'] = 'old.py'
        with self.assertRaisesRegex(ValueError, 'historical verifier'):
            p.maintenance_contract(project, project, ledger, bad)


def run():
    stream=io.StringIO()
    result=unittest.TextTestRunner(stream=stream).run(unittest.defaultTestLoader.loadTestsFromTestCase(Checks))
    if not result.wasSuccessful(): raise AssertionError(stream.getvalue())
    return dict(passed=True,test_methods=result.testsRun,coverage_credit=0)


if __name__=='__main__':
    print(run())
