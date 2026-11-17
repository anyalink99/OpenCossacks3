"""Bounded candidate packet contracts; synthetic fixtures never grant credit."""
import contextlib
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest import mock

import candidate_evidence as c
import native_index
import recovery


class CandidateEvidenceTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name).resolve()
        self.binary = c.digest(b'native')
        self.old_index = c.digest(b'old-index')
        self.write('decomp/game/cossacks.exe', b'native')
        self.write('decomp/reference/native_ranges.json', b'old-index')
        self.ledger = dict(binary_sha256=self.binary, index_sha256=self.old_index, functions=[
            dict(va=0x1000, ranges=[[0x1000, 0x1010]], proof_sources=['recovered/project.json:layer']),
            dict(va=0x3000, ranges=[[0x3000, 0x3004]], proof_sources=['experiment/proof.json'])])
        self.write(c.LEDGER, self.ledger)
        self.write('decomp/reference/native_index_v2.json', dict(schema=2, input_sha256={
            'decomp/game/cossacks.exe':self.binary, 'decomp/reference/native_ranges.json':self.old_index},
            rows=[dict(va=0x1000, names=['Shared'], ownership_status='accepted_owner', ranges=[dict(start=0x1000,end=0x1010)], candidate_ranges=[]),
                  dict(va=0x2000, names=['Shared'], ownership_status='proposed', ranges=[], candidate_ranges=[[0x2000,0x2010]])]))
        self.metadata = dict(input_sha256=self.binary, image_base=0, compiler=None, entrypoints=[
            dict(address=0x2000, name='TBase.Click', unit='UnitA', kind='published'),
            dict(address=0x2000, name='TOther.Click', unit='UnitB', kind='published'),
            dict(address=0x4000, name='OutsideIndex', unit='UnitA', kind='published')],
            classes=[dict(vmt=0x5000, name='TBase', parent=None, methods=[dict(name='Click',address=0x2000)]),
                     dict(vmt=0x5100, name='TDerived', parent=0x5000, methods=[])],
            forms=[dict(resource='TFORM', tree=dict(name='Form', **{'class':'TDerived'},
                       properties=[dict(name='OnClick',value_debug='String([67, 108, 105, 99, 107])')], children=[]))])
        self.write(c.META, self.metadata)
        self.write(c.FINGERPRINTS, dict(input_sha256=self.binary, versions=[dict(version=7,
            database_sha256='kb', matches=[dict(symbol='UnitA.Click',size=16,addresses=[0x2000])])]))
        self.write(c.LIBRARIES, dict(input_sha256=self.binary,matches=[]))
        self.snapshots = {c.LEDGER: ('main-revision', json.dumps(self.ledger).encode()),
            'claims.json': ('claims-revision', json.dumps(dict(claims=[dict(id='claim',status='active',
                actor='not exported',owner_token_sha256='not exported',binary_sha256=self.binary,
                targets=[dict(va=0x2008,ranges=[[0x2008,0x2018]])])])).encode())}
        self.patcher = mock.patch.object(c, 'git_blob', side_effect=lambda root, ref, path: self.snapshots.get(path))
        self.patcher.start()
        self.addCleanup(self.patcher.stop)

    def write(self, name, data):
        p = self.root / name
        p.parent.mkdir(parents=True,exist_ok=True)
        p.write_bytes(data if isinstance(data, bytes) else json.dumps(data).encode())

    def packet(self):
        p = c.Packet(self.root)
        p.pascal_paths = []
        return p

    def test_candidate_ranges_never_become_ownership_and_claims_overlap(self):
        r = self.packet().query(va=0x2000)['records'][0]
        self.assertEqual(r['native']['ranges'], [])
        self.assertEqual(r['claims']['entries'][0]['id'], 'claim')
        self.assertEqual(r['claims']['entries'][0]['overlap_basis'], 'candidate or entry only')
        self.assertTrue(any('Establish complete' in f for f in r['next_facts']))
        self.assertNotIn('not exported',json.dumps(r))

    def test_ambiguous_names_return_every_address_and_alias(self):
        p = self.packet()
        result = p.query(name='Shared')
        self.assertTrue(result['query']['ambiguous'])
        self.assertEqual(result['query']['matched'], 2)
        r = result['records'][1]
        self.assertEqual(r['metadata']['candidate_units'], ['UnitA','UnitB'])
        self.assertEqual(len(r['metadata']['facts']), 2)
        self.assertFalse(r['name_preview']['applied'])

    def test_metadata_entry_outside_index_is_retained(self):
        r = self.packet().query(name='OutsideIndex')['records'][0]
        self.assertEqual(r['identity']['va'], 0x4000)
        self.assertIsNone(r['native'])

    def test_idr_symbol_query_is_candidate_evidence_not_acceptance(self):
        r = self.packet().query(name='UnitA.Click')['records'][0]
        self.assertEqual(r['identity']['va'],0x2000)
        self.assertEqual(r['library_evidence']['source_credit'],0)
        self.assertEqual(r['local_acceptance']['entries'],[])

    def test_accepted_uninstalled_and_interior_overlap_are_distinct(self):
        p = self.packet()
        self.assertTrue(p.query(va=0x1000)['records'][0]['remote_acceptance']['entries'][0]['exact_entry'])
        r = p.query(va=0x3000)['records'][0]
        self.assertFalse(r['local_acceptance']['entries'][0]['installed'])
        r = p.query(va=0x1005)['records'][0]
        self.assertFalse(r['remote_acceptance']['entries'][0]['exact_entry'])
        self.assertTrue(r['remote_acceptance']['entries'][0]['installed'])

    def test_wrong_binary_optional_input_excluded_and_absent_remote_unknown(self):
        self.metadata['input_sha256'] = 'different'
        self.write(c.META,self.metadata)
        self.snapshots.clear()
        p = self.packet()
        r = p.query(va=0x2000)
        self.assertEqual(r['records'][0]['metadata']['facts'], [])
        self.assertEqual(r['records'][0]['claims']['status'], 'unavailable')
        self.assertEqual(r['records'][0]['remote_acceptance']['status'], 'unavailable')
        self.assertTrue(any(x.get('status')=='identity_mismatch' for x in r['inputs']))

    def test_stale_catalog_refused(self):
        self.write('decomp/game/cossacks.exe', b'changed')
        with self.assertRaisesRegex(ValueError,'Stale native index'):
            self.packet()

    def test_missing_optional_source_produces_partial_packet(self):
        (self.root/c.FINGERPRINTS).unlink()
        r = self.packet().query(va=0x2000)
        self.assertTrue(any(g['source']==c.FINGERPRINTS for g in r['gaps']))
        self.assertEqual(r['source_credit'],0)

    def test_inherited_form_binding_is_candidate_and_override_shadows(self):
        r = self.packet().query(va=0x2000)['records'][0]
        self.assertTrue(r['forms'][0]['inherited'])
        self.metadata['classes'][1]['methods'] = [dict(name='Click',address=0x4000)]
        self.write(c.META,self.metadata)
        self.assertEqual(self.packet().query(va=0x2000)['records'][0]['forms'], [])

    def test_historical_attempt_and_changed_journal_do_not_authorize_retry(self):
        self.write('attempt.json',dict(pins=dict(binary_sha256=self.binary),deferred=dict(deferred=[
            dict(va=0x2000,reason='Mismatch',needed='Independent ABI')]),sources={'UnitA.pas':'oldhash'}))
        self.write('artifact.txt',b'new evidence')
        self.write('journal.jsonl',(json.dumps(dict(va='00002000',reason='Mismatch',needed='Caller ABI',
            evidence={'artifact.txt':c.digest(b'old evidence')}))+'\n').encode())
        p = self.packet(); p.add_attempts(['attempt.json'],['journal.jsonl'])
        r = p.query(va=0x2000)['records'][0]
        self.assertEqual(r['previous_attempts'][0]['declared_source_hashes'], {'UnitA.pas':'oldhash'})
        self.assertEqual(r['previous_attempts'][1]['evidence'][0]['status'],'changed')
        self.assertIn('not automatic',r['previous_attempts'][1]['note'])
        self.assertFalse(r['previous_attempts'][0]['producer_inputs_revalidated'])

    def test_foreign_or_unidentified_attempt_excluded(self):
        self.write('attempt.json',dict(deferred=[dict(va=0x2000,error='wrong target')]))
        p = self.packet(); p.add_attempts(['attempt.json'])
        r = p.query(va=0x2000)
        self.assertEqual(r['records'][0]['previous_attempts'],[])
        self.assertTrue(any('attempt target' in g['reason'] for g in r['gaps']))

    def test_source_candidates_are_hashed_and_not_native_matches(self):
        self.write('decomp/reference/delphi7/UnitA.pas',b'unit UnitA;')
        p = self.packet();p.pascal_paths=['decomp/reference/delphi7/UnitA.pas']
        r = p.query(va=0x2000)['records'][0]['source_candidates']
        self.assertEqual(r['rows'][0]['sha256'],c.digest(b'unit UnitA;'))
        self.assertIn('candidate only',r['rows'][0]['relation'])

    def test_paths_cannot_escape_and_report_does_not_write(self):
        p = self.packet()
        before = {f.relative_to(self.root).as_posix():c.digest(f.read_bytes()) for f in self.root.rglob('*') if f.is_file()}
        with self.assertRaises(ValueError):
            p.add_attempts(['../outside.json'])
        p.query(va=0x2000)
        after = {f.relative_to(self.root).as_posix():c.digest(f.read_bytes()) for f in self.root.rglob('*') if f.is_file()}
        self.assertEqual(before,after)

    def test_cli_routes_to_packet_without_setup(self):
        with mock.patch.object(c,'Packet',return_value=self.packet()), contextlib.redirect_stdout(io.StringIO()) as out:
            self.assertEqual(recovery.main(['--repo',str(self.root),'catalog','--evidence','--va','0x2000','--format','json']),0)
        self.assertEqual(json.loads(out.getvalue())['records'][0]['identity']['va'],0x2000)
        with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
            native_index.main(['--attempt-report','attempt.json'],root=self.root)

    def test_summary_retains_unknowns_ambiguity_and_exact_vs_overlap(self):
        packet=self.packet()
        report=packet.query(va=0x2000)
        text=c.summary_text(report,'.local/full.json')
        self.assertIn('units=2, ambiguous=True',text)
        self.assertIn('established intervals=0',text)
        self.assertIn('overlaps=1',text)
        self.assertIn('.local/full.json#/records/0',text)
        self.assertIn('source credit: 0',text)
        packet.upstream=None;packet.claims=None
        self.assertIn('remote: unavailable',c.summary_text(packet.query(va=0x2000)))

    def test_cli_defaults_to_summary_and_saves_complete_packet_without_overwrite(self):
        with mock.patch.object(c,'Packet',return_value=self.packet()),contextlib.redirect_stdout(io.StringIO()) as out:
            native_index.main(['--evidence','--va','0x2000','--save-evidence','.local/full.json'],root=self.root)
        self.assertIn('Candidates:',out.getvalue())
        saved=json.loads((self.root/'.local/full.json').read_bytes())
        self.assertEqual(saved['records'][0]['metadata']['candidate_units'],['UnitA','UnitB'])
        with mock.patch.object(c,'Packet',return_value=self.packet()),self.assertRaises(FileExistsError):
            native_index.main(['--evidence','--va','0x2000','--save-evidence','.local/full.json'],root=self.root)

    def test_summary_bounds_large_alias_and_attempt_lists_without_claiming_completeness(self):
        report=self.packet().query(va=0x2000);row=report['records'][0]
        row['names']=['alias'+str(i) for i in range(500)]
        row['previous_attempts']=[dict(source='report.json',error='x'*1000) for _ in range(50)]
        report['gaps']=[dict(source='fixture',reason='unknown') for _ in range(10)]
        text=c.summary_text(report)
        self.assertLess(len(text),2200)
        self.assertIn('names=500',text)
        self.assertIn('Previous attempts: 50',text)
        self.assertIn('Evidence input gaps: 10',text)
        self.assertIn('summary is incomplete',text)

    def test_summary_exposes_conditional_extent_reason_and_source_without_promoting_it(self):
        report=self.packet().query(va=0x2000);row=report['records'][0]
        row['names']=['TBase.vmt[2]','UnitA.TBase.Click','TBase.vmt[8]']
        reason='Calls must return; incoming references remain unresolved.'
        row['native']['evidence']={'boundary':{'reason':reason}}
        row['source_candidates']={'matched':1,'rows':[{'path':'decomp/recovered/UnitA.pas'}]}
        text=c.summary_text(report)
        self.assertIn('0x00002000 UnitA.TBase.Click',text)
        self.assertIn('Established: none; bytes=0',text)
        self.assertIn('Proposed (not owned): [0x00002000,0x00002010); bytes=16',text)
        self.assertIn(reason,text)
        self.assertIn('Source candidate (not a native match): decomp/recovered/UnitA.pas',text)
        self.assertIn('not a count of unresolved proof obligations',text)

    def test_summary_proof_locators_preserve_exact_overlap_and_installation_distinction(self):
        packet=self.packet()
        text=c.summary_text(packet.query(va=0x1000))
        self.assertIn('Proof (local+remote, exact 0x00001000, installed=True)',text)
        self.assertIn('recovered/project.json:layer',text)
        text=c.summary_text(packet.query(va=0x1005))
        self.assertIn('overlapping owner 0x00001000',text)
        self.assertIn('exact=0',text)
        text=c.summary_text(packet.query(va=0x3000))
        self.assertIn('installed=False',text)
        self.assertIn('experiment/proof.json',text)

    def test_summary_ranges_and_sources_remain_bounded_with_explicit_omissions(self):
        report=self.packet().query(va=0x2000);row=report['records'][0]
        row['native']['candidate_ranges']=[[0x2000,0x2010],[0x2008,0x2018],[0x2020,0x2030],[0x2040,0x2050]]
        row['source_candidates']={'matched':3,'rows':[{'path':f'unit{i}.pas'} for i in range(3)]}
        text=c.summary_text(report)
        self.assertIn('bytes=56; 1 more in detail',text)
        self.assertIn('unit0.pas',text)
        self.assertNotIn('unit2.pas',text)
        self.assertIn('no candidate selected',text)

    def test_captured_failure_join_checks_identity_freshness_and_hashes(self):
        import recovery_attempt as a
        self.write('capture.json',dict(schema=1,inputs=[dict(role='native_image',path='decomp/game/cossacks.exe')],
            outputs=[dict(role='report',path='.local/failed.json')]))
        def producer(*args):
            self.write('.local/failed.json',dict(pins=dict(binary_sha256=self.binary),
                deferred=[dict(va=0x2000,error='body_size_differs')]))
            return 7,'exited'
        _,path=a.capture(self.root,'capture.json',['fixture'],runner=producer)
        packet=self.packet();packet.add_archives([path])
        row=packet.query(va=0x2000)['records'][0]
        self.assertEqual(row['previous_attempts'][0]['error'],'body_size_differs')
        self.assertFalse(row['previous_attempts'][0]['producer_inputs_revalidated'])
        _,stale=a.capture(self.root,'capture.json',['fixture'],runner=lambda *args:(7,'exited'))
        packet=self.packet();packet.add_archives([stale])
        self.assertFalse(packet.query(va=0x2000)['records'][0]['previous_attempts'])


if __name__ == '__main__':
    unittest.main()
