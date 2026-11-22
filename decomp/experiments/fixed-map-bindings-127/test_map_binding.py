"""Cover exact aliases, overloads, and the unchanged fixed-slot checks."""
import inspect
import os
from pathlib import Path
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from install import apply_pascal, legacy, FallbackIndex, validate_ranges
from library_batch import map_entries as scalar_entries
from map_binding import MapBindings, MapCache
from map_entries_indexed import map_entries as indexed_entries


class MapBindingTests(unittest.TestCase):
    def test_synedit_finalizer_retries_layout_and_requires_exact_body(self):
        from d7_unit_lifecycle import PROFILE
        from mixed import synedit_artifact
        directory='pascal-synedit79'
        proof=dict(cfg_profile=PROFILE,compiled_sha256=legacy.digest(b'F'),compiled_va=32,
                   compiled_initializer=16,compiled_finalizer=32,compiled_unit_index=0,unit_role='finalization')
        settings=dict(module='delphi-unit-lifecycle-fixture',source_directory=directory,entry_point='SynLocaleProbe.dpr',
                      functions=[dict(va=100,size=1,map_symbol='SynEdit.SynEdit',link_proof=proof)])
        with tempfile.TemporaryDirectory() as temp:
            root=Path(temp)
            folder=root/directory/'build'
            folder.mkdir(parents=True)
            (folder/'SynLocaleProbe.map').write_text('fixture')
            def image(raw):
                return SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=0),
                                       get_data=lambda at,size: raw if at==32 and size==1 else b'')
            from unittest.mock import Mock
            compile=Mock(side_effect=[image(b'F'),image(b'?'),image(b'F')])
            tables=[(0,[(16,33)]),(0,[(16,32)]),(0,[(16,32)])]
            with patch('mixed.MapBindings') as bindings, patch('d7_unit_lifecycle.select_table',side_effect=tables):
                bindings.return_value.resolve.return_value=16
                self.assertEqual(synedit_artifact(compile)(root,settings).get_data(32,1),b'F')
            self.assertEqual(compile.call_count,3)

    def setUp(self):
        rows = [
            ('Windows._CreateWindowEx', 0x100, 1),
            ('Windows.CreateWindowEx', 0x108, 1),
            ('Themes.GetElementDetails', 0x200, 1),
            ('Themes.GetElementDetails', 0x210, 1),
            ('Windows.GetObject', 0x300, 1),
            ('Unit.Value', 0x400, 2),
        ]
        with patch('map_binding.map_entries', return_value=[
            dict(symbol=name, address=va, segment=segment) for name, va, segment in rows
        ]):
            self.mapping = MapBindings('', None)

    def resolve(self, name, va):
        return self.mapping.resolve(dict(map_symbol=name, link_proof=dict(compiled_va=va)))

    def test_exact_alias_and_proved_overload(self):
        self.assertEqual(self.resolve('windows.CreateWindowEx', 0x108), 0x108)
        self.assertEqual(self.resolve('Windows._CreateWindowEx', 0x100), 0x100)
        for va in (0x200, 0x210):
            self.assertEqual(self.resolve('Themes.GetElementDetails', va), va)

    def test_does_not_move_or_guess_proved_body(self):
        for name, va in (
            ('Windows.CreateWindowEx', 0x100),
            ('Windows.__CreateWindowEx', 0x100),
            ('Themes.GetElementDetails', 0x220),
            ('Unit.Value', 0x400),
        ):
            with self.subTest(name=name, va=va), self.assertRaises(ValueError):
                self.resolve(name, va)

    def test_legacy_alias_and_ambiguous_unproved_name(self):
        self.assertEqual(self.resolve('Windows._GetObject', 0x300), 0x300)
        self.assertEqual(self.mapping.resolve(dict(map_symbol='Windows._GetObject')), 0x300)
        with self.assertRaises(ValueError):
            self.mapping.resolve(dict(map_symbol='Windows.CreateWindowEx'))

    def test_installation_checks_match_pinned_builder(self):
        expected = inspect.getsource(legacy.apply_pascal)
        expected = expected.replace(
            '            from library_batch import map_entries, unique_names\n'
            '            from rtl_catalog import canonical\n', '')
        expected = expected.replace(
            "unique_names(map_entries(map_path.read_text(encoding='utf-8'), compiled))",
            "maps.load(map_path, compiled)")
        expected = expected.replace(
            "                target = mapped.get(canonical(row['map_symbol']))\n"
            "                if target is None:\n"
            "                    raise ValueError('Linked library symbol no longer unique: ' + row['name'])\n",
            '                target = mapped.resolve(row)\n')
        expected = expected.replace('    owned = []\n',
            "    validate_ranges(settings_list, len(rebuilt))\n"
            "    fallbacks = FallbackIndex(manifest['chunks'])\n    maps = MapCache()\n")
        expected = expected.replace(
            "            if offset < 0 or end > len(rebuilt) or end <= offset:\n"
            "                raise ValueError('Invalid Pascal output range')\n"
            "            if any(offset < b and end > a for a, b in owned):\n"
            "                raise ValueError('Pascal layers have overlapping output ranges')\n", '')
        expected = expected.replace('            owned.append((offset, end))\n','')
        expected = expected.replace(
            "            for chunk in manifest['chunks']:\n"
            "                for fallback in chunk['fallbacks']:\n"
            "                    if row['va'] <= fallback['va'] < row['va'] + row['size']:\n"
            "                        opaque_bytes += fallback['size']\n"
            "                        opaque_instructions += 1\n",
            "            fallback_bytes, fallback_count = fallbacks.totals(row)\n"
            "            opaque_bytes += fallback_bytes\n            opaque_instructions += fallback_count\n")
        self.assertEqual(inspect.getsource(apply_pascal), expected)

    def test_ranges_across_layers(self):
        def check(*spans):
            validate_ranges([dict(functions=[dict(file_offset=a, size=b-a)]) for a,b in spans], 16)
        check()
        check((8,16), (0,8))
        for spans in [((3,7),(3,7)), ((5,6),(3,7)), ((3,7),(6,8))]:
            with self.subTest(spans=spans), self.assertRaisesRegex(ValueError,'overlapping'):
                check(*spans)
        for span in [(-1,1), (2,2), (4,3), (9,17)]:
            with self.subTest(span=span), self.assertRaisesRegex(ValueError,'Invalid'):
                check(span)

    def test_fallbacks_count_every_start_in_half_open_range(self):
        chunks = [dict(fallbacks=[dict(va=15,size=9),dict(va=10,size=3)]),
                  dict(fallbacks=[dict(va=10,size=2),dict(va=7,size=6)])]
        index = FallbackIndex(chunks)
        for lo in range(19):
            for end in range(lo,20):
                rows = [r for c in chunks for r in c['fallbacks'] if lo <= r['va'] < end]
                self.assertEqual(index.totals(dict(va=lo,size=end-lo)),(sum(r['size'] for r in rows),len(rows)))

    def test_indexed_owners_preserve_half_open_and_ambiguous_ranges(self):
        image = SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=0x400000),sections=[
            SimpleNamespace(Name=b'.text',Characteristics=0x20,VirtualAddress=0x1000),
            SimpleNamespace(Name=b'.data',Characteristics=0x40,VirtualAddress=0x2000)])
        text = """
 0001:00000020 00000010 M=Beta
 0001:00000010 00000010 M=Alpha
 0001:00000014 00000004 M=Alpha
 0001:00000014 00000004 M=Alpha
 0001:00000019 00000002 M=ALPHA
 0001:00000021 00000000 M=Ignored
 0002:00000010 00000010 M=DataUnit
 0002:00000010 DataValue
 0001:0000000F Outside
 0001:00000010 Beginning
 0001:00000014 SharedOwner
 0001:00000014 SharedOwner
 0001:00000015 .Anonymous
 0001:00000019 Ambiguous
 0001:0000001B UnambiguousAgain
 0001:00000020 bETA.Boundary
 0001:00000021 EmptyContribution
 0001:00000030 OutsideEnd
"""
        found = indexed_entries(text,image)
        self.assertEqual(found,scalar_entries(text,image))
        self.assertEqual([row['symbol'] for row in found],
                         ['Alpha.Beginning','Alpha.SharedOwner','Alpha.UnambiguousAgain',
                          'bETA.Boundary','Beta.EmptyContribution','DataUnit.DataValue'])
        for parser in (scalar_entries,indexed_entries):
            with self.assertRaises(ValueError):
                parser(text+' 0001:00000020 xyz M=Malformed\n',image)

    def test_map_content_layout_and_ambiguity(self):
        def image(base=4096, code=256, data=512):
            return SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=base),sections=[
                SimpleNamespace(Name=b'.text',Characteristics=0x20,VirtualAddress=code),
                SimpleNamespace(Name=b'.data',Characteristics=0x40,VirtualAddress=data)])
        symbols = ('0001:00000000 00000040 M=Unit\n0002:00000000 00000040 M=Unit\n'
                   '0001:00000001 Foo\n0002:00000002 Bar\n')
        cache = MapCache()
        with tempfile.TemporaryDirectory() as temp:
            p = Path(temp)/'symbols.map'
            p.write_bytes(symbols.encode())
            index = cache.load(p,image())
            copy = p.with_name('copy.map')
            copy.write_bytes(p.read_bytes())
            self.assertIs(cache.load(copy,image()),index)
            self.assertEqual(index.resolve(dict(map_symbol='Unit.Foo')),4353)
            for pe, name, va in [(image(base=8192),'Unit.Foo',8449), (image(code=512),'Unit.Foo',4609),
                                 (image(data=768),'Unit.Bar',4866)]:
                changed = cache.load(p,pe)
                self.assertIsNot(changed,index)
                self.assertEqual(changed.resolve(dict(map_symbol=name)),va)
            st = p.stat()
            p.write_bytes(symbols.replace('Foo','Baz').encode())
            os.utime(p,ns=(st.st_atime_ns,st.st_mtime_ns))
            with self.assertRaises(ValueError):
                cache.load(p,image()).resolve(dict(map_symbol='Unit.Foo'))
            p.write_bytes((symbols+'0001:00000005 Foo\n').encode())
            overloaded = cache.load(p,image())
            with self.assertRaises(ValueError):
                overloaded.resolve(dict(map_symbol='Unit.Foo'))
            self.assertEqual(overloaded.resolve(dict(map_symbol='Unit.Foo',link_proof=dict(compiled_va=4357))),4357)
            for base in range(10):
                cache.load(copy,image(base=base))
            self.assertLessEqual(len(cache.entries),8)
            self.assertIsNot(cache.load(copy,image()),index)


if __name__ == '__main__':
    unittest.main()
