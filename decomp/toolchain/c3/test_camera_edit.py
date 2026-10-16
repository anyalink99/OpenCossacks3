"""Narrow camera editing backend: loader-fixup and rejection controls."""
import copy,json,sys,tempfile,unittest
from pathlib import Path
import camera_edit as c
from address_link import LinkFailure,image_bytes,load_pe,relocation_types
from graph_link import bounded_body
from fixed_image import ROOT

class CameraEditTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data=(ROOT/'game/cossacks.exe').read_bytes();cls.native=load_pe(cls.data)
        cls.index=json.loads((ROOT/'reference/native_ranges.json').read_text(encoding='utf-8'))
        cls.manifest=json.loads((ROOT/'recovered/project.json').read_text(encoding='utf-8'))
        cls.settings=next(s for s in cls.manifest['pascal_layers']if s.get('camera_unit')=='CameraMotion')
        cls.row=next(r for r in cls.settings['functions']if r['name']=='UpdateCameraMovement')
        cls.pe=load_pe((ROOT/'experiments/camera-motion-20261016/pass05/build/Pilot.dll').read_bytes())
        cls.va=cls.row['link_proof']['compiled_va']
        cls.code,cls.fields=c.edited_body(cls.pe,cls.va,cls.va+cls.row['size']+64)
        frozen=json.loads((ROOT/'experiments/camera-motion-20261016/pass05/report.json').read_text(encoding='utf-8'))
        cls.bindings={int(k):v for k,v in frozen['bindings'].items()}
    def body(self):return {'row':self.row,'va':self.va,'code':self.code,'fields':self.fields,'bindings':dict(self.bindings),'pe':self.pe}
    def test_places_x87_scalars_and_complete_loader_fixups(self):
        result,report=c.place(self.data,self.index,[self.body()]);pe=load_pe(result);relocs=relocation_types(pe)
        self.assertGreater(len(report['new_highlow_relocations']),0)
        for rva in report['new_highlow_relocations']:self.assertEqual(relocs[pe.OPTIONAL_HEADER.ImageBase+rva],3)
        for va,kind in relocation_types(self.native).items():self.assertEqual(relocs[va],kind)
        placement=report['placements'][0];self.assertEqual(image_bytes(pe,self.row['va']+5,self.row['size']-5),image_bytes(self.native,self.row['va']+5,self.row['size']-5))
        # Emulate the loader's HIGHLOW addition at a different image base.
        delta=0x1200000
        for patch in placement['patches']:
            if not patch['relative']:
                at=placement['placed_va']+patch['offset'];value=int.from_bytes(image_bytes(pe,at,4),'little')
                self.assertEqual(value+delta,patch['placed_target']+delta)
                self.assertEqual(relocs[at],3)
        self.assertTrue(all(r['size']in (2,4,8,10)for r in report['literal_pool']))
        evidence={'status':'edited_camera_image_built','sha256':c.sha(result),**report}
        self.assertEqual(c.verify_image(result,evidence,self.data)['kind'],'camera_source_edit')
        changed=bytearray(result);changed[0x3a]^=1;evidence['sha256']=c.sha(changed)
        with self.assertRaises(LinkFailure):c.verify_image(bytes(changed),evidence,self.data)
    def test_unbound_callee_rejected(self):
        body=self.body();body['bindings']={}
        with self.assertRaises(LinkFailure):c.place(self.data,self.index,[body])
    def test_known_interior_entry_rejected(self):
        with self.assertRaises(LinkFailure):c.check_camera_entry(self.native,self.index,self.row,{'pointers':[(self.row['va']+6,0x1234)],'branches':[],'span_count':1})
    def test_public_abi_change_rejected(self):
        with tempfile.TemporaryDirectory()as folder:
            project=Path(folder);directory=project/self.settings['source_directory'];directory.mkdir()
            for source in self.settings['sources']:
                target=project/source['path'];target.write_bytes((ROOT/'recovered'/source['path']).read_bytes())
            c.check_interface(project,self.settings)
            path=directory/'CameraMotion.pas';text=path.read_text(encoding='utf-8').replace('var DeltaTime:Double','var DeltaTime:Single');path.write_text(text,encoding='utf-8')
            with self.assertRaises(LinkFailure):c.check_interface(project,self.settings)
    def test_new_writable_absolute_store_rejected(self):
        data=bytearray((ROOT/'experiments/camera-motion-20261016/pass05/build/Pilot.dll').read_bytes())
        # Replace a known relocation-bearing FLD memory operand by a memory store.
        field=next(f for f in self.fields if not f.relative);offset=self.pe.get_offset_from_rva(self.va-self.pe.OPTIONAL_HEADER.ImageBase)
        import struct
        code=b'\xa3'+struct.pack('<I',field.target)+b'\xc3';data[offset:offset+len(code)]=code
        with self.assertRaises(LinkFailure):c.edited_body(load_pe(bytes(data)),self.va,self.va+len(code))
    def test_duplicate_loader_fixup_rejected(self):
        with self.assertRaises(LinkFailure):c.make_relocations([0x1234,0x1234])
    def test_return_stack_abi_observed(self):
        self.assertEqual(c.return_abi(self.code,self.va),[0]);self.assertEqual(c.return_abi(b'\xc2\x04\x00',0x1000),[4])
if __name__=='__main__':unittest.main()
