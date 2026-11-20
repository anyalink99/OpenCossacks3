import hashlib
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import admit
import baseline
import batch
import measure
from timing import summary


class IterationTests(unittest.TestCase):
    def test_snapshot_manifest_cache_rechecks_physical_parts_and_generated_file(self):
        from runner import process
        from common import working_snapshot
        from timing import Timings
        manifest = process.legacy.manifest
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            project = root/'decomp/recovered'
            project.mkdir(parents=True)
            generated = project/manifest.LEGACY
            raw = manifest.encode({'schema': 1, 'pascal': {}, 'pascal_layers': []})
            generated.write_bytes(raw)
            manifest.pack(project)
            git = lambda *args: process.p.git(*args, root=root)
            git('init')
            git('-c', 'core.autocrlf=false', 'add', 'decomp/recovered/'+manifest.INDEX,
                'decomp/recovered/'+manifest.DIRECTORY)
            git('-c', 'user.email=fixture@example.invalid', '-c', 'user.name=Fixture', 'commit', '-m', 'fixture')
            head = git('rev-parse', 'HEAD').decode().strip()
            tracked = process.p.tree(head, root)
            verified = {}
            def snapshot():
                return working_snapshot(root, head, tracked, Timings(), 'test', verified)
            digest = snapshot()
            with patch.object(manifest, 'load_git', side_effect=AssertionError('duplicate Git read')):
                self.assertEqual(snapshot(), digest)
            generated.write_bytes(raw.replace(b'"schema": 1', b'"schema": 2'))
            with self.assertRaisesRegex(ValueError, 'Generated worker manifest differs'):
                snapshot()
            generated.write_bytes(raw)
            (project/manifest.DIRECTORY/'base.json').write_bytes(b'{}')
            with self.assertRaisesRegex(ValueError, 'differs from committed snapshot'):
                snapshot()

    def test_historical_audit_reuses_only_verified_blob_contents(self):
        from runner import growth
        tooling = growth.tooling
        body = b'{"experiments/a.py": "digest"}'
        length = str(len(body)).encode()
        oid = hashlib.sha1(b'blob '+length+b'\0'+body).hexdigest()
        frame = oid.encode()+b' blob '+length+b'\n'+body+b'\n'
        lookup = tooling.historical_pin_paths
        self.addCleanup(lookup.cache_clear)
        with patch.object(tooling.subprocess, 'run') as read:
            for invalid in (frame[:-1], frame+b'x', frame.replace(b'digest', b'tamper')):
                read.return_value.stdout = invalid
                with self.assertRaises(ValueError):
                    lookup(baseline.ROOT, (oid,))
            read.return_value.stdout = frame
            paths = lookup(baseline.ROOT, (oid,))
            self.assertEqual(paths[oid], {'experiments/a.py', 'decomp/experiments/a.py'})
            read.reset_mock()
            self.assertEqual(lookup(baseline.ROOT, (oid,)), paths)
            read.assert_not_called()

    def test_tracing_and_catalog_are_scoped_only_for_leaf_keys(self):
        def key(env, catalog='v1', source='a', other='kept', claimed=None):
            full = {k:v for k,v in env.items() if k != 'CODEX_TOOL_CALL_ID'}
            digest = hashlib.sha256(admit.ENC(full)).hexdigest()
            inputs = dict(compiler=source, context=dict(environment=dict(
                excluded_transport_metadata=['CODEX_TOOL_CALL_ID'], environment=claimed or digest),
                reference_inputs={baseline.CATALOG:catalog, 'native_ranges.json':other}))
            native = baseline.tool_environment(env, r'C:\Tool\DCC32.EXE')
            return baseline.leaf_key(inputs, 'compiler', env, native, admit.ENC)
        env = dict(CODEX_SESSION_ID='1', CODEX_THREAD_ID='2', INCLUDE='stock')
        self.assertEqual(key(env), key({**env,'CODEX_SESSION_ID':'b','CODEX_THREAD_ID':'c'}, 'v2'))
        self.assertEqual(key(env), key({**env, 'CODEX_TOOL_CALL_ID':'run', 'PATH':r'C:\fixture',
                                      'GIT_CONFIG_COUNT':'1','GIT_CONFIG_KEY_0':'core.autocrlf',
                                      'GIT_CONFIG_VALUE_0':'false','LESS':'color',
                                      'BROWSER_USE_ACCESS_EXECUTOR_ID':'test'}))
        self.assertNotEqual(key(env), key({**env,'INCLUDE':'changed'}))
        self.assertNotEqual(key(env), key(env, source='changed'))
        self.assertNotEqual(key(env), key(env, other='changed'))
        with self.assertRaises(ValueError):
            key(env, claimed='invalid')
        native = baseline.tool_environment({**env, 'CODEX_TOOL_CALL_ID':'t'}, r'C:\Tool\DCC32.EXE')
        self.assertEqual(set(native), {'INCLUDE','PATH'})
        self.assertEqual(native['INCLUDE'], 'stock')

    def test_map_normalization_never_changes_a_symbol(self):
        a = b'C:\\Temp\\dtf2FA.tmp\r\n 0001:00000000 Foo\r\n'
        self.assertEqual(admit.normalized_map(a), admit.normalized_map(a.replace(b'2FA',b'AB')))
        self.assertNotEqual(admit.normalized_map(a), admit.normalized_map(a.replace(b'Foo',b'Bar')))
        inventory = json.loads((baseline.HERE/'admitted-tasks.json').read_bytes())
        self.assertEqual((len(set(inventory['compile'])), len(set(inventory['assembly']))), (278,83))

    def test_overlap_and_time_to_first_failure(self):
        rows = [dict(phase='a', start_seconds=2, seconds=6, passed=True),
                dict(phase='b', start_seconds=4, seconds=2, passed=False)]
        data = summary(rows, 10)
        self.assertEqual((data['observed_wall_seconds'],data['uninstrumented_seconds'],
                          data['seconds_to_first_failure']), (6,4,6))

    def test_carrier_retention_is_additive_and_repeatable(self):
        initial = 'var Refs: array[0..0] of TClass;\nbegin\n Refs[0]:=TA;\nend;'
        seed = initial.replace('0..0','0..1').replace('end;', ' Refs[1]:=TB;\nend;')
        updated, added = batch.retention(initial, seed)
        self.assertEqual(added, ['TB'])
        self.assertEqual(batch.retention(updated, seed), (updated, []))
        with self.assertRaises(ValueError):
            batch.retention(initial.replace('Refs[0]', 'Refs[5]'), seed)

    def test_cyclic_and_independent_proof_groups(self):
        self.assertEqual(batch.proof_order([1,2,3,4,5], {1:{2},2:{1},3:{4}}),
                         ([[3,5],[4]], [1,2]))

    def test_old_candidate_registrations_do_not_invent_a_probe_result(self):
        raw = dict(candidates={'A':{}}, attempts={'A':[dict(outcome='match')]},
                   wall_seconds=4, stage_seconds={'proof':4}, unobserved_seconds=0,
                   ended='2026-01-01T00:00:04+00:00')
        rows = [dict(event=event, utc=f'2026-01-01T00:00:0{i}+00:00', id='a',
                     kind='probe', exit_code=0) for i,event in enumerate(('start','run-start','run-end'))]
        with patch.object(measure,'original_report',return_value=raw):
            metrics = measure.report(rows,None,None)['bottlenecks']
            self.assertIsNone(metrics['probes']['first_probe_match_fraction'])
            self.assertEqual(metrics['probes']['missing_outcomes'],1)
            rows.append(dict(event='probe-result', utc=raw['ended'],id='a',selected=15,matched=11))
            probes = measure.report(rows,None,None)['bottlenecks']['probes']
            self.assertEqual(probes['first_probe_match_fraction'],11/15)
            self.assertIsNone(probes['first_observed_full_match_at'])


if __name__=='__main__':
    unittest.main()
