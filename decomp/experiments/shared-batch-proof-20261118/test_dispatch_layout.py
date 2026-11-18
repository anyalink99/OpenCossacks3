"""Exercise the archived retry boundary, including a real fixture-layout mismatch."""
import argparse
from pathlib import Path
import shutil
import sys
from tempfile import TemporaryDirectory
import unittest

import dispatch_layout as study


class DispatchRetry(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.validator, cls.pins = study.frozen_verifier()
        cls.probes = study.read_archives(cls.archives)

    def test_only_second_archive_needed(self):
        row, data = self.probes[2]
        with TemporaryDirectory(dir=study.ROOT/'.local') as folder:
            root = Path(folder)
            for name in data:
                dest = root/row['archive']/name
                dest.parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(self.archives/row['archive']/name, dest)
            probes = study.read_archives(root, history=False)
            result = study.replay(self.validator, self.pins, probes)
            self.assertEqual((result['bodies'], result['bytes']), (2, 52))
            self.assertEqual(result['full_proof_sha256'], study.sha(self.probes[3][1]['proof.json']))
            self.assertNotIn('avoidable_compiler_runs', result)
            for name in (study.DPR, study.PAS, study.MAP, study.DLL):
                with self.subTest(name=name):
                    file = root/row['archive']/name
                    wrong = self.probes[3][1][name] if name in (study.MAP, study.DLL) else data[name]+b' '
                    file.write_bytes(wrong)
                    with self.assertRaisesRegex(ValueError, 'SHA256 mismatch'):
                        study.read_archives(root, history=False)
                    file.write_bytes(data[name])

    def test_profile_change_refused(self):
        v = self.validator.v
        with self.assertRaisesRegex(ValueError, 'Historical compiler settings differ'):
            study.check_context(v, {'pascal':{'unit_directories':['unexpected']}})

    def test_fixture_change_fails_strict_layout(self):
        v = self.validator.v
        _, data = self.probes[2]
        image = bytearray(data[study.DLL])
        pe = v.b.base.p.load_pe(bytes(image))
        native, _, _, _ = v.b.base.p.inputs()
        fixture, = v.b.base.meta.vmts(pe, 'TActionLayout')
        offset = pe.get_offset_from_rva(fixture-40-pe.OPTIONAL_HEADER.ImageBase)
        image[offset:offset+4] = (84).to_bytes(4, 'little')
        altered = v.b.base.p.load_pe(bytes(image))
        text = data[study.MAP].decode('cp1252')
        report = study.observations(v, altered, native, text)
        self.assertEqual(report['compiled_fixture_bytes'], 84)
        names = {e['symbol']:e['address'] for e in v.b.base.b.b.b.map_entries(text, altered)}
        with self.assertRaises(AssertionError):
            v.layout(altered, native, names)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path, default=study.ROOT/'.local/action-dispatch-20261117')
    DispatchRetry.archives = parser.parse_args().archives
    def guard(event, _):
        if event in ('subprocess.Popen', 'os.system', 'os.spawn', 'os.posix_spawn'):
            raise RuntimeError('Child process forbidden in tests')
    sys.addaudithook(guard)
    unittest.main(argv=[sys.argv[0]])
