import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import recovery_knowledge as k


class KnowledgeTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.write(k.BANK, dict(schema=1, binary_sha256='target', reports=[], refusals=[], drafts=[], lessons=[]))
        self.write(k.LEDGER, dict(binary_sha256='target', functions=[]))
        self.bank = k.Knowledge(self.root)

    def write(self, path, data):
        file = self.root / path
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(json.dumps(data), encoding='utf-8')

    def report(self, path, source, patches=()):
        row = dict(va=16, compiled_va=32, native='90', code='90', graph=dict(fields=[]), patches=list(patches))
        self.write(path, dict(deferred=[row], pins=dict(binary_sha256='target'), sources={'P.pas': source}))
        self.bank.add_report(path)
        return row

    def test_distinct_source_hash_and_same_bindings_required(self):
        self.report('first', 'a')
        self.report('duplicate', 'a')
        self.report('other-binding', 'b', [dict(native_target=64)])
        self.assertFalse(self.bank.equivalents())
        row = self.report('equivalent', 'b')
        self.assertEqual(len(self.bank.equivalents()), 1)
        missing = copy.copy(row)
        del missing['patches']
        self.assertNotEqual(k.fingerprint(row), k.fingerprint(missing))

    def test_foreign_report_is_rejected(self):
        self.write('foreign', dict(pins=dict(binary_sha256='other')))
        with self.assertRaisesRegex(ValueError, 'binary identity'):
            self.bank.add_report('foreign')

    def test_bsim_archive_returns_only_scoped_and_hash_checked_hints(self):
        report = 'bsim.json'
        self.write(report, dict(schema='bsim-archive-v1', archive_images=['ref', 'query'],
                                archive_maps=['ref-map', 'query-map'], pairs=[
                                    dict(label='Unit.Run', query_dll_va='0x10', matches=[{'dll_va': '0x20'}])]))
        self.write(k.BANK, dict(bsim_archives=[dict(path=report, sha256=k.digest((self.root/report).read_bytes()))]))
        result = k.archived_similarities(self.root, 'unit.run', 1)
        self.assertEqual(result['source_credit'], 0)
        self.assertEqual(result['rows'][0]['query_sha256'], 'query')
        self.assertEqual(result['rows'][0]['reference_map_sha256'], 'ref-map')
        self.assertEqual(k.archived_similarities(self.root, 'other', 1)['total'], 0)
        self.write(report, {})
        with self.assertRaisesRegex(ValueError, 'Evidence hash mismatch'):
            k.archived_similarities(self.root, 'Unit.Run', 1)

    def test_consumer_count_uses_native_target_and_distinct_va(self):
        r = dict(symbol='A.T.Run', error='unresolved_address_identity: 00405000 -> 00407000 (image_memory)')
        self.bank.add_refusal(r, 32, 'first', [dict(target=0x407000)])
        self.bank.add_refusal(r, 32, 'second')
        self.bank.add_refusal(r, 33, 'wrong target', [dict(target=0x405000)])
        self.bank.accepted[34] = {}
        self.bank.add_refusal(r, 34, 'historical')
        self.assertEqual(self.bank.ranking()[0]['open_consumers'], 1)
        self.assertEqual(len(self.bank.consumers(0x407000)), 2)
        self.assertFalse(self.bank.consumers(0x405000))

    def test_archive_va_prefers_unique_signature_and_scopes_fallback_to_image(self):
        images = dict(archive_images=['ref', 'query'], archive_maps=['ref-map', 'query-map'])
        one = dict(label='Unit.Run', query_dll_va='0x10', matches=[{'dll_va': '0x20'}])
        ambiguous = dict(label='Unit.Other', query_dll_va='0x11', matches=[{'dll_va':'0x30'}, {'dll_va':'0x40'}])
        self.write('exact.json', dict(schema='exact-signature-archive-v1', pairs=[one, ambiguous], **images))
        self.write('bsim.json', dict(schema='bsim-archive-v1', pairs=[one, ambiguous], **images))
        self.write(k.BANK, {kind: [dict(path=path, sha256=k.digest((self.root/path).read_bytes()))]
                            for kind, path in (('exact_signature_archives', 'exact.json'), ('bsim_archives', 'bsim.json'))})
        self.assertEqual(k.archived_analogs(self.root, 0x10, 'query', 5)['method'], 'exact_signature')
        self.assertEqual(k.archived_analogs(self.root, 0x11, 'query', 5)['method'], 'bsim')
        wrong = k.archived_analogs(self.root, 0x10, 'ref', 5)
        self.assertEqual((wrong['method'], wrong['rows'], wrong['source_credit']), ('unobserved', [], 0))

    def test_bundle_detects_unavailable_source(self):
        self.write('draft.json', dict(schema='pascal-draft-v1', pins=dict(binary_sha256='target'),
                                     producer=k.BANK, producer_sha256=k.digest((self.root/k.BANK).read_bytes()),
                                     sources={'unit.pas': 'wrong'}, deferred=[dict(va=32)], needed='ABI'))
        self.write('sources/unit.pas', 'replaced')
        with self.assertRaisesRegex(ValueError, 'Draft input hash mismatch'):
            k.Knowledge(self.root, drafts=['draft.json'])

    def test_no_verifier_route_cannot_pass(self):
        with patch('recovery_knowledge.subprocess.run') as run:
            with self.assertRaisesRegex(ValueError, 'verifier mapping'):
                self.bank.verify_impact('untested.pas', [dict(verifiers=[], missing_verifier=[32])])
            run.assert_not_called()

    def test_existing_export_is_preserved(self):
        self.write('failure', dict(pins={'binary_sha256':'target'}, deferred=[dict(va=16)]))
        (self.root/'.local/existing').mkdir(parents=True)
        with self.assertRaisesRegex(ValueError, 'new destination'):
            k.pack_draft(self.root, 'failure', 16, '.', 'unused', 'inspect slot', '.local/existing', 'target')


if __name__ == '__main__':
    unittest.main()
