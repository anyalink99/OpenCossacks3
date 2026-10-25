import copy,json,struct,sys,unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2];sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from address_link import LinkFailure
from fixed_image import compile_pascal
import shutil,tempfile
from test_address_link import FakePE
from recovery_seh import native_finally_handlers
from edx_finally import readstate_body
from metadata_boundaries import matrix_array_boundary,gl_loader,getproc_wrapper
from registry_boundary import registry_boundary,named_bss
class MemoryPE(FakePE):
 def get_data(self,rva,size):
  for at,raw in self.constants.items():
   if at<=rva+0x400000 and rva+0x400000+size<=at+len(raw):return raw[rva+0x400000-at:rva+0x400000-at+size]
  return b''
def array_pe(unit='GLScene',fields=(64,0,-1,0),name='.72'):
 raw=b'\x11'+bytes([len(name)])+name.encode()+struct.pack('<IIiI',*fields)+bytes([len(unit)])+unit.encode()
 return MemoryPE(constants={0x406000:struct.pack('<I',0x406100),0x406100:raw})
class BoundaryTests(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.native,_,manifest,_=p.inputs()
  cls.scratch=tempfile.TemporaryDirectory(prefix='registry-proof-',dir=ROOT/'.local');cls.addClassCleanup(cls.scratch.cleanup)
  scratch=Path(cls.scratch.name);cls.directory=scratch/'compiled';cls.directory.mkdir()
  import build
  group=next(g for g in build.SELECTION['groups']if g['label']=='svn-2003-12-31-GLScene')
  for item in group['inputs']:shutil.copyfile(ROOT/'recovered'/group['source_directory']/item['file'],cls.directory/item['file'])
  settings=p.settings_for(manifest,'compiled');settings.update(entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll');compile_pascal(scratch,settings)
 def test_matrix_descriptor_exact_behavior_fields(self):
  self.assertIsNotNone(matrix_array_boundary(array_pe(),0x406000,array_pe('OSWScene',name='.123'),0x406000))
  for fields in ((32,0,-1,0),(64,0x406000,-1,0),(64,0,0,0),(64,0,-1,0x406000)):
   with self.subTest(fields=fields):self.assertIsNone(matrix_array_boundary(array_pe(),0x406000,array_pe('OSWScene',fields),0x406000))
  self.assertIsNone(matrix_array_boundary(array_pe(),0x406000,array_pe('DifferentUnit'),0x406000))
 def test_edx_finally_has_full_owned_tail(self):
  code,shape=readstate_body(self.native,0x4cff40,0x4cffa4,native_finally_handlers(self.native))
  self.assertEqual(len(code),97);self.assertEqual(shape['end'],0x4cffa1)
 def test_edx_finally_rejects_mutated_frame_and_runtime(self):
  for at in (0x4cff5d,0x4cff60,0x4cff82,0x4cff96,0x4cff9b,0x4cffa0):
   data=bytearray(self.native.__data__);offset=self.native.get_offset_from_rva(at-0x400000);data[offset]^=1;mutated=p.load_pe(bytes(data))
   with self.subTest(at=hex(at)),self.assertRaises((LinkFailure,struct.error)):
    readstate_body(mutated,0x4cff40,0x4cffa4,native_finally_handlers(self.native))
  mutated=p.load_pe(self.native.__data__);mutated.DIRECTORY_ENTRY_BASERELOC=[]
  with self.assertRaises(LinkFailure):readstate_body(mutated,0x4cff40,0x4cffa4,native_finally_handlers(self.native))
 def test_opengl_loader_is_named_not_zero_slot(self):
  record=gl_loader(self.native,0x902170);self.assertIsNotNone(record)
  self.assertEqual(record['wrapper']['symbol'],'wglGetProcAddress')
  self.assertIsNone(gl_loader(self.native,0x902174))
  data=bytearray(self.native.__data__);off=self.native.get_offset_from_rva(record['name_literal']-0x400000);data[off]=ord('X')
  self.assertIsNone(gl_loader(p.load_pe(bytes(data)),0x902170))
 def test_wrong_import_identity_cannot_bind_gl_slot(self):
  pe=p.load_pe(self.native.__data__);record=gl_loader(pe,0x902170)
  for block in pe.DIRECTORY_ENTRY_IMPORT:
   for entry in block.imports:
    if entry.name==b'wglGetProcAddress':entry.name=b'wglMakeCurrent'
  self.assertIsNone(getproc_wrapper(pe,record['wrapper']['address']))
 def test_registry_requires_independent_writer_and_exact_slot(self):
  import build
  directory=self.directory/'build'
  pe=p.load_pe((directory/'GeometryCatalogProbe.dll').read_bytes());text=(directory/'GeometryCatalogProbe.map').read_text();_,index,_,_=p.inputs();cell=named_bss(text,pe,'GLTexture.vGLTextureImageClasses')
  good=registry_boundary(pe,cell,self.native,0x902ebc,text,index,ROOT,build.class_cell)
  self.assertIsNotNone(good);self.assertGreaterEqual(len(good['independent_named_image_registrations']),2)
  self.assertIsNone(registry_boundary(pe,cell+4,self.native,0x902ebc,text,index,ROOT,build.class_cell))
  self.assertIsNone(registry_boundary(pe,cell,self.native,0x902ec0,text,index,ROOT,build.class_cell))
if __name__=='__main__':unittest.main()
