"""The scalar PresetApply recipe preserves the complete managed source body."""
import importlib.util,json,shutil,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
from address_link import Field,LinkFailure,load_pe
import camera_edit as camera
from fixed_image import ROOT

ASSIGNMENT='A^.Camera^.TargetFocalLength:=Value^.FocalLength;'

class ManagedCameraTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        manifest=json.loads((ROOT/'recovered/project.json').read_text())
        cls.settings=next(s for s in manifest['pascal_layers']if s.get('camera_unit')=='CameraPresets')
        cls.row=next(r for r in cls.settings['functions']if r['name']=='PresetApply')
        cls.name=cls.settings['source_directory']+'/CameraPresets.pas'
        cls.source=(ROOT/'recovered'/cls.name).read_text()
    def contract(self,source,row=None):
        with tempfile.TemporaryDirectory()as folder:
            project=Path(folder);path=project/self.name;path.parent.mkdir();path.write_text(source)
            return camera.focal_weight_contract(project,self.settings,row or self.row)
    def weighted(self,weight='0.5'):
        return self.source.replace(ASSIGNMENT,ASSIGNMENT[:-1]+'*('+weight+');')
    def test_bounded_decimal_weight_only(self):
        for weight in ('0.125','0.5','1','8.0'):
            self.assertEqual(self.contract(self.weighted(weight))['weight'],weight)
        for weight in ('0','0.124','8.001','-1','1e300','NaN','1+2'):
            with self.subTest(weight=weight),self.assertRaises(LinkFailure):self.contract(self.weighted(weight))
    def test_added_removed_or_reordered_managed_operations_reject(self):
        weighted=self.weighted()
        copy='A^.Previous:=A^.Fallback;'
        assign='PresetAssign(A,Value,@A^.Fallback);'
        cases=[weighted.replace(copy,copy+copy),weighted.replace(copy,''),
               weighted.replace(copy,'REORDER_MARKER').replace(assign,copy).replace('REORDER_MARKER',assign),
               weighted.replace(copy,"A^.Previous.PropertyA:='new string';"+copy),
               weighted.replace(copy,'A^.Previous:=Value^;'),
               weighted.replace('Result:=True;','Result:=False;')]
        for source in cases:
            with self.subTest(source=source[-300:]),self.assertRaises(LinkFailure):self.contract(source)
    def test_other_managed_function_or_new_helper_reject(self):
        row={**self.row,'name':'PresetAssign'}
        with self.assertRaises(LinkFailure):self.contract(self.weighted(),row)
        with self.assertRaises(LinkFailure):self.contract(self.weighted().replace(ASSIGNMENT[:-1],'UnexpectedHelper;'+ASSIGNMENT[:-1]))
        # A function-looking comment cannot disguise the real implementation.
        implementation=self.weighted().split('\nimplementation\n',1)[1]
        begin=implementation.index('function PresetApply(')
        end=implementation.index('function CaptureCameraView(',begin)
        forged='{'+implementation[begin:end]+'function CaptureCameraView( }\n'
        with self.assertRaises(LinkFailure):self.contract(self.weighted().replace('\nimplementation\n','\nimplementation\n'+forged))
    def test_type_pointer_is_not_an_arbitrary_image_literal(self):
        pe=load_pe((ROOT/'game/cossacks.exe').read_bytes())
        slot=self.settings['camera_managed_record_proof']['native_slot']
        fields=[Field(1,4,'image_memory',slot,False,4,True)]
        with patch.object(camera,'bounded_body',return_value=(b'\xc3',fields)):
            # The exact proven slot may be explicitly supplied by apply_camera.
            self.assertEqual(camera.edited_body(pe,0x401000,0x401001,{slot:slot})[1],fields)
            with self.assertRaises(LinkFailure):camera.edited_body(pe,0x401000,0x401001,{slot+4:slot})
        for field in (Field(1,4,'image_immediate',0x405000),
                      Field(1,4,'image_memory',0x405000,False,4,False),
                      Field(1,4,'image_memory',0x405000,False,8,True)):
            with patch.object(camera,'bounded_body',return_value=(b'\xc3',[field])):
                with self.assertRaises(LinkFailure):camera.edited_body(pe,0x401000,0x401001,{0x405000:0x406000})
    def test_only_implicit_movsd_under_managed_recipe_is_admitted(self):
        pe=load_pe((ROOT/'game/cossacks.exe').read_bytes())
        with patch.object(camera,'bounded_body',return_value=(b'\xa5\xc3',[])):
            with self.assertRaises(LinkFailure):camera.edited_body(pe,0x401000,0x401002)
            self.assertEqual(camera.edited_body(pe,0x401000,0x401002,{1:2})[0],b'\xa5\xc3')
        for code in (b'\x26\xa5\xc3',b'\x64\xa1\0\0\0\0\xc3'):
            with patch.object(camera,'bounded_body',return_value=(code,[])):
                with self.assertRaises(LinkFailure):camera.edited_body(pe,0x401000,0x401010,{1:2})
    def test_frozen_archive_bytes_and_fixture_source_identity_are_checked(self):
        archive=ROOT/'experiments/camera-managed-20261025'
        spec=importlib.util.spec_from_file_location('camera_managed_verify',archive/'verify.py')
        verifier=importlib.util.module_from_spec(spec);spec.loader.exec_module(verifier)
        self.assertEqual(verifier.archive_integrity()['files'],5)
        with tempfile.TemporaryDirectory()as temporary:
            folder=Path(temporary)/'archive';shutil.copytree(archive,folder)
            source=folder/'evidence/CameraPresets.pas';source.write_bytes(source.read_bytes()+b' ')
            with self.assertRaisesRegex(ValueError,'archive hash changed'):verifier.archive_integrity(folder)
            hashes=folder/'evidence/sha256.json';values=json.loads(hashes.read_text())
            values['CameraPresets.pas']=camera.sha(source.read_bytes());hashes.write_text(json.dumps(values))
            with self.assertRaisesRegex(ValueError,'verified fixture source'):verifier.archive_integrity(folder)

if __name__=='__main__':unittest.main()
