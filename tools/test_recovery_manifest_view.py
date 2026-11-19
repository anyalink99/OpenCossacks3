"""Controls for the authenticated project.json → Pascal projection used by saved-carrier trials."""
import json
import os
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

import recovery_prebind  # initialize the frozen verifier's module paths
import project_manifest as m
from recovery_manifest_view import for_carrier
from test_project_manifest import fixture


class ManifestViewTest(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.cache = self.root/'cache'
        self.full = self.root/m.LEGACY
        self.value = fixture()
        self.full.write_bytes(m.encode(self.value))
        m.pack(self.root)
        self.original = m.sha(self.full.read_bytes())
        self.assertEqual(self.view(),({'pascal':self.value['pascal']},'verified_cold'))
        self.assertEqual(self.view()[1],'verified_hit')

    def view(self, digest=None):
        return for_carrier(self.root,digest or m.sha(self.full.read_bytes()),self.cache)

    def test_local_pascal_edit_survives_false_generation_stamp_and_restored_mtime(self):
        stamp = self.full.stat()
        self.value['pascal']['libraries'][0]['path']='b.dcu'
        edited = m.encode(self.value)
        self.assertEqual(len(edited),stamp.st_size)
        self.full.write_bytes(edited)
        os.utime(self.full,ns=(stamp.st_atime_ns,stamp.st_mtime_ns))
        receipt = self.root/'.local/project-manifest-generated.json'
        receipt.parent.mkdir(exist_ok=True)
        receipt.write_text(json.dumps({'sha256':m.sha(edited)}))
        view, mode = self.view()
        self.assertEqual((mode,view['pascal']),('full_manifest_differs',self.value['pascal']))
        self.assertEqual(self.full.read_bytes(),edited)

    def test_local_edit_outside_pascal_is_detected(self):
        self.value['schema']=2
        self.full.write_bytes(m.encode(self.value))
        self.assertEqual(self.view(),({'pascal':self.value['pascal']},'full_manifest_differs'))

    def test_stale_or_substituted_shared_part(self):
        ref=json.loads((self.root/m.INDEX).read_bytes())['pascal']
        layer=json.loads((self.root/ref['path']).read_bytes())
        path=self.root/layer['libraries']['path']
        path.write_text('[]')
        with self.assertRaisesRegex(ValueError,'part hash mismatch'):
            self.view()

    def test_matching_forged_index_and_layer_hash_do_not_override_actual_pascal(self):
        index=self.root/m.INDEX
        data=json.loads(index.read_bytes())
        part=self.root/data['pascal']['path']
        layer=json.loads(part.read_bytes())
        layer['source_directory']='changed'
        part.write_bytes(m.encode(layer))
        data['pascal']['sha256']=m.sha(part.read_bytes())
        index.write_bytes(m.encode(data))
        with self.assertRaisesRegex(ValueError,'projection differs'):
            self.view()

    def test_stale_expanded_digest_uses_checked_full_file(self):
        path=self.root/m.INDEX
        index=json.loads(path.read_bytes())
        index['expanded_sha256']='0'*64
        path.write_bytes(m.encode(index))
        self.assertEqual(self.view(),({'pascal':self.value['pascal']},'full_manifest_differs'))

    def test_modified_cache_receipt_is_rebuilt(self):
        receipt,=self.cache.glob('entries/*/*/receipt.json')
        envelope=json.loads(receipt.read_bytes())
        envelope['payload']['result']['pascal']='0'*64
        receipt.write_bytes(m.encode(envelope))
        self.assertEqual(self.view(),({'pascal':self.value['pascal']},'verified_cold'))
        self.assertEqual(self.view()[1],'verified_hit')

    def test_miss_checks_same_snapshot_and_old_format(self):
        with self.assertRaisesRegex(ValueError,'changed during'):
            self.view('f'*64)
        (self.root/m.INDEX).unlink()
        self.assertEqual(self.view(),({'pascal':self.value['pascal']},'full_legacy'))

    def test_different_serialization_with_same_content(self):
        self.full.write_text(json.dumps(self.value))
        self.assertNotEqual(m.sha(self.full.read_bytes()),self.original)
        self.assertEqual(self.view(),({'pascal':self.value['pascal']},'verified_cold'))


if __name__=='__main__':
    unittest.main()
