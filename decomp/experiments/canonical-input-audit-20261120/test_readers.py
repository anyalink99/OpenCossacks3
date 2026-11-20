import json
import os
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest

from input_reads import ManifestReads, SourceReads

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
from fixed_image_cached import backend


class ReaderTests(unittest.TestCase):
    def test_directive_and_hash_come_from_current_bytes(self):
        with TemporaryDirectory(dir=ROOT/'.local') as directory:
            project = Path(directory)
            src = project/'pas'
            src.mkdir()
            (src/'Main.dpr').write_bytes(b"program Main; uses UnitA in 'UnitA.pas';\r\nbegin end.")
            (src/'UnitA.pas').write_bytes(b"unit UnitA;\r\n{$R *.res}{$I flags.inc}\r\n")
            (src/'UnitA.res').write_bytes(b'resource')
            (src/'UnitA.dcu').write_bytes(b'paired output')
            inc = src/'flags.inc'
            inc.write_bytes(b'{$Q-}')
            settings = dict(source_directory='pas',entry_point='Main.dpr')
            indexed = SourceReads(backend.inputs)
            first = indexed(project,settings)
            self.assertEqual(first,backend.inputs.source_inventory(project,settings))
            self.assertNotIn('pas/UnitA.dcu',first[0])
            stat = inc.stat()
            inc.write_bytes(b'{$Q+}')
            os.utime(inc,ns=(stat.st_atime_ns,stat.st_mtime_ns))
            second = indexed(project,settings)
            self.assertEqual(second,backend.inputs.source_inventory(project,settings))
            self.assertNotEqual(first[0]['pas/flags.inc'],second[0]['pas/flags.inc'])
            inc.unlink()
            for reader in (backend.inputs.source_inventory,indexed):
                with self.assertRaisesRegex(backend.inputs.Unsupported,'Uninventoried include/resource'):
                    reader(project,settings)
            inc.write_bytes(b'{$Q+}')
            settings['compiler_support'] = [{'path':'pas/UnitA.dcu'}]
            for reader in (backend.inputs.source_inventory,indexed):
                with self.assertRaisesRegex(backend.inputs.Unsupported,'overlaps a compiler output'):
                    reader(project,settings)

    def test_manifest_edits_invalidate_even_at_same_length(self):
        parse = ManifestReads()
        raw = b'{"pascal_layers": [1,2], "verifier": "A"}'
        first = parse.loads(raw)
        self.assertIs(parse.loads(bytes(bytearray(raw))),first)
        second = raw.replace(b'[1,2]',b'[2,1]')
        self.assertEqual(parse.loads(second),json.loads(second))
        third = second.replace(b'"A"',b'"B"')
        self.assertEqual(parse.loads(third),json.loads(third))
        self.assertEqual((parse.reads,parse.parses),(4,3))


if __name__ == '__main__':
    unittest.main()
