"""Exercise fast-forwarding a verified batch into a checkout with original drafts."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
import unittest

from recovery_batch_merge import integrate
from recovery_accept_batches import check_queue


class QueueChecks(unittest.TestCase):
    def test_every_fresh_body_must_match_the_selected_queue(self):
        rows=[dict(va=10,size=5,native_sha256='first'),dict(va=20,size=6,native_sha256='second')]
        check_queue({10:(5,'first'),20:(6,'second'),30:(7,'unrelated')},rows)
        for wrong in ({10:(5,'first')},{10:(6,'first'),20:(6,'second')},
                      {10:(5,'wrong'),20:(6,'second')}):
            with self.assertRaises(ValueError):
                check_queue(wrong,rows)


class BatchMergeTests(unittest.TestCase):
    def git(self, *args):
        return subprocess.check_output(['git',*args],cwd=self.root,stderr=subprocess.STDOUT,text=True).strip()

    def setUp(self):
        work=TemporaryDirectory()
        self.addCleanup(work.cleanup)
        self.root=Path(work.name).resolve()/'source'
        self.stage=Path(work.name).resolve()/'verified'
        self.root.mkdir()
        self.stage.mkdir()
        self.git('init','-b','main')
        self.git('config','user.name','Batch fixture')
        self.git('config','user.email','fixture@localhost')
        self.git('config','core.autocrlf','false')
        (self.root/'ledger').write_bytes(b'old\n')
        self.git('add','ledger')
        self.git('commit','-m','base')
        self.base=self.git('rev-parse','HEAD')
        self.git('switch','-c','staging')
        (self.root/'ledger').write_bytes(b'new\n')
        for path in (self.root/'draft',self.stage/'draft'):
            path.write_bytes(b'pascal\n')
        self.git('add','ledger','draft')
        self.git('commit','-m','pass')
        self.commit=self.git('rev-parse','HEAD')
        self.git('switch','main')
        (self.root/'draft').write_bytes(b'pascal\n')

    def test_identical_untracked_source_can_be_adopted(self):
        integrate(self.root,self.stage,self.base,self.commit)
        self.assertEqual(self.git('rev-parse','HEAD'),self.commit)
        self.assertEqual(self.git('status','--porcelain'),'')

    def test_different_untracked_source_is_preserved(self):
        (self.root/'draft').write_bytes(b'new user edit\n')
        with self.assertRaises(ValueError):
            integrate(self.root,self.stage,self.base,self.commit)
        self.assertEqual(self.git('rev-parse','HEAD'),self.base)
        self.assertEqual((self.root/'draft').read_bytes(),b'new user edit\n')
        self.assertEqual(self.git('diff','--cached','--name-only'),'')

    def test_conflict_undoes_only_our_staging(self):
        (self.root/'ledger').write_bytes(b'concurrent work\n')
        (self.root/'unrelated').write_bytes(b'working\n')
        self.git('add','unrelated')
        with self.assertRaises(ValueError):
            integrate(self.root,self.stage,self.base,self.commit)
        self.assertEqual(self.git('rev-parse','HEAD'),self.base)
        self.assertEqual(self.git('diff','--cached','--name-only'),'unrelated')
        self.assertEqual((self.root/'ledger').read_bytes(),b'concurrent work\n')
        self.assertEqual((self.root/'draft').read_bytes(),b'pascal\n')


if __name__=='__main__':
    unittest.main()
