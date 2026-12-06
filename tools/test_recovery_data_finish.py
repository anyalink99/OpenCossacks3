"""Data-batch finish evidence against a local bare remote; never touches live origin/main."""
import csv,hashlib,json,tempfile,unittest
from pathlib import Path
from recovery_coordination import Refusal,encoded
from test_recovery_coordination import TwoCloneFixture,git

EXP='fx-batch-20261206'
BINARY='1'*64

class DataFinish(TwoCloneFixture):
    def setUp(self):
        super().setUp()
        proof=self.seed/f'decomp/experiments/{EXP}/proof.json';proof.parent.mkdir(parents=True);proof.write_bytes(encoded({'passed':True}))
        other=self.seed/'decomp/experiments/other-batch-20261206/proof.json';other.parent.mkdir(parents=True);other.write_bytes(encoded({'passed':True}))
        git(self.seed,'add','.');git(self.seed,'commit','-m','publish data batch');git(self.seed,'push','origin','main')
        self.claim_row=self.ra.claim('a',f'Fixture data batch ({EXP})',[{'va':0x401000,'ranges':[[0x401000,0x401020]]}])
        self.inventory=Path(tempfile.mkdtemp(dir=self.root))
        self.write_inventory()
    def write_inventory(self,owner_evidence=f'decomp/experiments/{EXP}/proof.json',availability='source_owned_data',
                        pins=None,binary=BINARY,gap=False):
        pins=pins if pins is not None else {p:hashlib.sha256((self.seed/p).read_bytes()).hexdigest()
                                            for p in ['recovery/accepted.json','decomp/reference/native_ranges.json',f'decomp/experiments/{EXP}/proof.json']}
        owners=[{'kind':'retained_original_or_unassigned'},
                {'kind':'source_owned_data' if availability=='source_owned_data' else 'retained_original_or_unassigned','evidence':owner_evidence}]
        # file 0x000-0x400 headers (owner 0), 0x400-0x410 and 0x410-0x420 claimed bytes (owner 1), 0x420-0x500 rest.
        rows=[(0x000,0x400,'','headers','no_accepted_pascal',0),
              (0x400,0x410,'0x401000','CODE',availability,1),
              (0x410 if not gap else 0x411,0x420,'0x401010' if not gap else '0x401011','CODE',availability,1),
              (0x420,0x500,'0x401020','CODE','no_accepted_pascal',0)]
        with open(self.inventory/'physical-ranges.csv','w',encoding='utf-8',newline='')as handle:
            out=csv.writer(handle,lineterminator='\n')
            out.writerow(['file_start','file_end','bytes','va_start','section','physical_kind','build_origin','source_availability','system_hint','attribution_tier','owner_id'])
            for lo,hi,va,section,avail,owner in rows:out.writerow([hex(lo),hex(hi),hi-lo,va,section,'x','y',avail,'z',0,owner])
        (self.inventory/'owners.json').write_text(json.dumps(owners),encoding='utf-8')
        (self.inventory/'summary.json').write_text(json.dumps({'binary_sha256':binary,'file_bytes':0x500,'physical_ranges':4,'input_sha256':pins}),encoding='utf-8')
    def finish(self):
        return self.ra.change(self.claim_row['id'],'completed','published data batch',data_inventory=self.inventory)
    def refused(self,code):
        with self.assertRaises(Refusal) as caught:self.finish()
        self.assertEqual(caught.exception.code,code,str(caught.exception))
        self.assertEqual(self.ra.current(self.claim_row['id'])[0]['status'],'active')
        return str(caught.exception)

    def test_published_owned_bytes_complete_the_claim(self):
        row=self.finish()
        self.assertEqual(row['status'],'completed')
        self.assertEqual(row['data_finish']['experiment'],EXP)
        self.assertEqual(row['data_finish']['bytes'],0x20)
        self.assertEqual(row['data_finish']['main'],self.ra.fetch()[0])
    def test_without_inventory_the_ledger_rule_is_unchanged(self):
        with self.assertRaises(Refusal) as caught:self.ra.change(self.claim_row['id'],'completed','no evidence')
        self.assertEqual(caught.exception.code,'proof_missing')
    def test_inventory_is_finish_evidence_only(self):
        with self.assertRaises(Refusal) as caught:
            self.ra.change(self.claim_row['id'],'released','x',data_inventory=self.inventory)
        self.assertEqual(caught.exception.code,'invalid_request')
    def test_inventory_of_another_tree_is_refused(self):
        self.write_inventory(pins={'recovery/accepted.json':'0'*64})
        self.assertIn('recovery/accepted.json',self.refused('inventory_mismatch'))
    def test_pinned_input_absent_from_main_is_refused(self):
        self.write_inventory(pins={'decomp/experiments/unpublished-20261206/proof.json':'0'*64})
        self.refused('inventory_mismatch')
    def test_inventory_of_another_binary_is_refused(self):
        self.write_inventory(binary='2'*64)
        self.refused('inventory_mismatch')
    def test_ranges_must_tile_the_file(self):
        self.write_inventory(gap=True)
        self.refused('inventory_mismatch')
    def test_bytes_owned_by_another_experiment_are_refused(self):
        self.write_inventory(owner_evidence='decomp/experiments/other-batch-20261206/proof.json')
        self.assertIn('00401000',self.refused('data_proof_missing'))
    def test_prefix_of_another_experiment_name_is_not_ownership(self):
        self.write_inventory(owner_evidence=f'decomp/experiments/{EXP}-v2/proof.json')
        self.refused('data_proof_missing')
    def test_retained_original_bytes_are_refused(self):
        self.write_inventory(availability='no_accepted_pascal')
        self.refused('data_proof_missing')
    def test_partly_unowned_interval_is_refused(self):
        self.claim_row=self.rb.claim('b',f'Wider data batch ({EXP})',[{'va':0x402000,'ranges':[[0x401020,0x401030]]}])
        with self.assertRaises(Refusal) as caught:
            self.rb.change(self.claim_row['id'],'completed','x',data_inventory=self.inventory)
        self.assertEqual(caught.exception.code,'data_proof_missing')
    def test_unpublished_experiment_is_refused(self):
        self.claim_row=self.rb.claim('b','Unpublished batch (unpublished-20261206)',[{'va':0x403000,'ranges':[[0x403000,0x403004]]}])
        with self.assertRaises(Refusal) as caught:
            self.rb.change(self.claim_row['id'],'completed','x',data_inventory=self.inventory)
        self.assertEqual(caught.exception.code,'data_proof_missing')
    def test_resource_only_claim_still_needs_guarded_publish(self):
        row=self.rb.claim('b',f'Revision ({EXP})',[],['source-revision-fixture'])
        with self.assertRaises(Refusal) as caught:
            self.rb.change(row['id'],'completed','x',data_inventory=self.inventory)
        self.assertEqual(caught.exception.code,'validation_required')
    def test_task_must_name_one_experiment(self):
        self.claim_row=self.rb.claim('b','No experiment named',[{'va':0x403000,'ranges':[[0x403000,0x403004]]}])
        with self.assertRaises(Refusal) as caught:
            self.rb.change(self.claim_row['id'],'completed','x',data_inventory=self.inventory)
        self.assertEqual(caught.exception.code,'data_experiment_unknown')

if __name__=='__main__':unittest.main()
