"""Cache lifetime, exact content, and the ordinary cache-hit compiler path."""
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import Mock, patch

from pe_cache import LastParsedImage, compiler_for_build

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT/'decomp/toolchain/c3'))
from fixed_image_cached import backend


class LastImageTests(unittest.TestCase):
    def test_exact_content_eviction_and_failure(self):
        def parse(raw):
            if raw == b'!':
                raise ValueError('bad image')
            return object()
        parser = Mock(side_effect=parse)
        load = LastParsedImage(parser)
        a = load(b'a00')
        self.assertIs(load(bytes(bytearray(b'a00'))), a)
        self.assertIsNot(load(bytearray(b'a00')), a)
        self.assertIs(load(b'a00'), a)
        b = load(b'a01')
        self.assertIsNot(a,b)
        self.assertIs(load(b'a01'),b)
        with self.assertRaisesRegex(ValueError,'bad image'):
            load(b'!')
        self.assertIsNot(load(b'a01'),b)
        self.assertEqual(parser.call_count,5)

    def test_compiler_keeps_fresh_map_and_owns_its_loader(self):
        with TemporaryDirectory(dir=ROOT/'.local') as temp:
            project = Path(temp)
            (project/'pascal').mkdir()
            artifacts = [({}, {'image.bin':b'dll','symbols.map':b'first'}, True),
                         ({}, {'image.bin':b'dll','symbols.map':b'second'}, True),
                         ({}, {'image.bin':b'dll','symbols.map':b'third'}, True)]
            store = Mock()
            store.get.side_effect = artifacts
            resolve = Mock(return_value={'fingerprint': True})
            parse = Mock(side_effect=lambda raw: object())
            with (patch.object(backend,'store',return_value=store),
                  patch.object(backend.inputs,'compiler',resolve),
                  patch.object(backend._local,'context',{'test':True},create=True),
                  patch.object(backend.legacy,'load_pe',parse)):
                first_build = compiler_for_build(backend,backend.legacy.load_pe)
                self.assertIs(first_build.__code__,backend.compile_pascal.__code__)
                a = first_build(project,{})
                self.assertIs(first_build(project,{}),a)
                self.assertEqual((project/'pascal/build/Cossacks.map').read_bytes(),b'second')
                cached_compile = backend.compile_pascal
                def owned_compile(project, settings, compile_fn):
                    return compile_fn(project, settings)
                with patch.object(backend, 'compile_pascal', owned_compile):
                    scoped = compiler_for_build(backend, backend.legacy.load_pe, cached_compile)
                    self.assertIs(scoped.__code__, cached_compile.__code__)
                    second_build = owned_compile(project, {}, scoped)
                self.assertIsNot(second_build,a)
                self.assertEqual((project/'pascal/build/Cossacks.map').read_bytes(),b'third')
                self.assertIs(backend.legacy.load_pe,parse)
                self.assertEqual(resolve.call_count,6)
                self.assertEqual(parse.call_count,2)


if __name__ == '__main__':
    unittest.main()
