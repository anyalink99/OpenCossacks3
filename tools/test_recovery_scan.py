"""Regression checks for byte accounting, refusal reuse and duplicate signatures."""
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from recovery_scan import atomic_json, discover_for_scan, rank, read_cache, run_trials
from recovery_scan_engine import SignatureSearch, load_image, unique_bindings
from recovery_scan_inputs import Intervals, fingerprint, source_cores
from recovery_scan_imports import UniqueThunks, checker, witness


def candidate(va, size, status, carrier='p', missing=()):
    return dict(va=va, size=size, status=status, symbol='Unit.Fn', compiled=8, carrier=carrier,
                missing=list(missing))


class RecoveryScanTests(unittest.TestCase):
    def test_short_named_bodies_in_both_modes(self):
        short=('app.begin',100,104,500,True)
        ambiguous=('app.overload',200,204,600,False)
        padded=('app.padded',300,364,700,True)
        anonymous=('rtl.other',400,470,800,False)
        def discover(item,names,blocked,search,minimum,include_anonymous):
            candidates=[short,ambiguous,padded]+([anonymous] if include_anonymous else [])
            return [r for r in candidates if r[2]-r[1]>=minimum],{}
        with patch('recovery_scan_engine.discover',side_effect=discover):
            def select(minimum,named_only):
                return discover_for_scan({}, {}, None, None, minimum,named_only)[0]
            self.assertCountEqual(select(None,False),[short,padded,anonymous])
            self.assertCountEqual(select(None,True),[short,padded])
            self.assertCountEqual(select(48,False),[padded,anonymous])
            self.assertCountEqual(select(1,True),[short,ambiguous,padded])
        with patch('recovery_scan_engine.run_carrier',return_value=[]) as run:
            run_trials({},[short,padded,anonymous],None)
            self.assertEqual([c.args[1:] for c in run.call_args_list],
                             [([short,padded],1),([anonymous],64)])

    def test_named_scan_rejects_cdecl_constant_after_successful_replay(self):
        item={'units':{'jpeg':'jpeg.pas'},'source_hashes':{'jpeg.pas':'hash'}}
        record=dict(symbol='jpeg._fflush',size=7,status='ready',code='558bec33c05dc3',
                    native='558bec33c05dc3',proof={},declaration={'first_line':759})
        declaration=dict(first_line=759,body='cdecl; begin Result := 0; end;')
        with patch('recovery_scan_engine.run_carrier',return_value=[record]), \
             patch('recovery_scan_engine.source',return_value=(None,{'_fflush':[declaration]})):
            row,=run_trials(item,[('jpeg._fflush',100,108,500,True)],1)
        self.assertEqual(row['status'],'deferred')
        self.assertNotIn('proof',row)

    def test_native_c_cores_leave_pascal_finalization_available(self):
        cores=source_cores(load_image())
        occupied=Intervals((r['start'],r['end']) for r in cores)
        self.assertTrue(occupied.overlaps(0x497D28,0x497D29))  # ZLib.deflateInit_
        self.assertFalse(occupied.overlaps(0x4A0630,0x4A0631))  # ZLib.Finalization
        jpeg_text=next(r for r in cores if r['library']=='jpeg' and r['section']=='_TEXT')
        self.assertTrue(occupied.overlaps(jpeg_text['end']-1,jpeg_text['end']))
        self.assertFalse(occupied.overlaps(jpeg_text['end'],jpeg_text['end']+1))

    def test_last_dependency_excludes_ready_bytes_and_other_blockers(self):
        dep = (1,2,'relative_branch')
        rows = [candidate(10,10,'ready'), candidate(10,10,'ready','q'),
                candidate(18,10,'blocked',missing=[dep]), candidate(27,6,'blocked',missing=[dep]),
                candidate(33,5,'blocked',missing=[dep, (2,3,'image_memory')])]
        result = rank(rows)
        self.assertEqual(result,rank(rows[::-1]))
        self.assertEqual(result['ready_unique_bytes'],10)
        group, = result['last_dependency']
        self.assertEqual((group['consumers'],group['unique_bytes']),([18,27],13))

    def test_half_open_intervals_and_local_cache_scope(self):
        occupied = Intervals([(2,9),(9,11),(20,35)])
        self.assertFalse(occupied.overlaps(11,20))
        self.assertTrue(occupied.overlaps(10,12))
        self.assertEqual(occupied.intersections(7,24),[(7,11),(20,24)])
        self.assertEqual(occupied.intersections(11,20),[])
        with_extra = Intervals([(2,11),(20,35),(90,101)])
        self.assertEqual(occupied.intersections(1,38),with_extra.intersections(1,38))

    def test_alternative_carriers_do_not_repeat_a_byte_opportunity(self):
        rows=[candidate(100,20,'blocked','alpha',[(1,30,'relative_branch')]),
              candidate(100,20,'blocked','beta',[(2,30,'relative_branch')])]
        group,=rank(rows)['last_dependency']
        self.assertEqual(group['unique_bytes'],20)
        self.assertEqual(group['alternatives'],[dict(carrier='beta',compiled=2)])

    def test_import_identity_requires_one_named_executable_thunk_per_image(self):
        symbol=(b'user32.dll',b'SetTimer')
        def image(raw,base):
            section=SimpleNamespace(VirtualAddress=0,Misc_VirtualSize=len(raw),Characteristics=0x20000000,
                                    get_data=lambda:raw)
            return SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=base),sections=[section])
        with patch.object(checker,'import_thunks',return_value=lambda at:symbol):
            left=UniqueThunks(image(bytes.fromhex('ff2500000000'),10))
            right=UniqueThunks(image(bytes.fromhex('ff2508000000'),30))
            ambiguous=UniqueThunks(image(bytes.fromhex('ff2500000000ff2500000000'),50))
            self.assertEqual(witness(left,right,10,30,'relative_branch')['symbol'],'SetTimer')
            self.assertIsNone(witness(left,ambiguous,10,50,'relative_branch'))
            self.assertIsNone(witness(left,right,10,31,'relative_branch'))
            self.assertIsNone(witness(left,right,10,30,'image_memory'))

    def test_only_unique_symbol_and_targets_bind(self):
        rows = [dict(segment=1,symbol=n,address=p) for n,p in (
            ('A',1),('B',2),('B',3),('C',4),('D',4),('E',5))]
        self.assertEqual(unique_bindings(rows,dict(a={11},b={22},c={33},d={44},e={55,66})),{1:11})

    def test_shared_signature_still_checks_each_mask(self):
        raw = b'1abcdefghx2abcdefghy'
        section = SimpleNamespace(VirtualAddress=0,Misc_VirtualSize=len(raw),
                                  Characteristics=0x20000000,get_data=lambda:raw)
        image = SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=100),sections=[section])
        search = SignatureSearch(image)
        self.assertEqual(list(search.find((1,b'abcdefgh',[(0,ord('1')),(9,ord('x'))]))),[100])
        self.assertEqual(list(search.find((1,b'abcdefgh',[(0,ord('2')),(9,ord('y'))]))),[110])
        self.assertEqual(len(search.hits),1)

    def test_refusal_cache_content_digest(self):
        with TemporaryDirectory() as work:
            path=Path(work)/'refusals.json'
            atomic_json(path,dict(key='one',results={'rows':[]},digest=fingerprint({'rows':[]})))
            self.assertEqual(read_cache(path,'one'),{'rows':[]})
            with self.assertRaises(ValueError):
                read_cache(path,'two')
            atomic_json(path,dict(key='one',results={'rows':[1]},digest=fingerprint({'rows':[]})))
            with self.assertRaises(ValueError):
                read_cache(path,'one')


if __name__ == '__main__':
    unittest.main()
