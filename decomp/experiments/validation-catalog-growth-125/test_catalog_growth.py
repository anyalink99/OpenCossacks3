"""The catalog-count repair changes one exact test identity only; unique log name."""
import hashlib,json,unittest
import runner as r

class MigrationTests(unittest.TestCase):
    def test_only_catalog_test_identity_changes(self):
        old=json.loads((r.ROOT/'decomp/experiments/validation-tooling-124/reviewed-inputs.json').read_bytes())
        new=json.loads(r.tooling.INVENTORY.read_bytes())
        self.assertEqual(set(old['files']),set(new['files']))
        changed=[name for name in old['files'] if old['files'][name]!=new['files'][name]]
        self.assertEqual(changed,['tools/test_native_catalog_cli.py'])
        row=new['files'][changed[0]]
        self.assertEqual(row['before'],old['files'][changed[0]]['before'])
        raw=(r.ROOT/changed[0]).read_bytes().replace(b'\r\n',b'\n')
        blob=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
        self.assertEqual(row['after'],blob)

    def test_new_identity_and_unreviewed_change(self):
        name='tools/test_native_catalog_cli.py'
        row=json.loads(r.tooling.INVENTORY.read_bytes())['files'][name]
        r.tooling.reviewed({name:row['before']},{name:row['after']},{name:row})
        for actual in ['unreviewed',None]:
            with self.assertRaises(ValueError):
                r.tooling.reviewed({name:row['before']},{name:actual},{name:row})

if __name__=='__main__':unittest.main()
