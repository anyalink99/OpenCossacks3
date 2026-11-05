"""Exact old backend/CLI preservation across the one new profile dispatch."""
import ast,copy,hashlib,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import fixed_image_3ds_payload as previous,fixed_image_3ds_material as current
dump=lambda x:ast.dump(x,include_attributes=False)
def definition(tree,name):return next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name==name)
def backend(source=None,cli=None):
 current.legacy_pin();assert current.compile_pascal is previous.compile_pascal
 old=ast.parse(Path(previous.__file__).read_text());new=ast.parse(Path(current.__file__).read_text()if source is None else source)
 for name in ['build_project','main']:assert dump(definition(old,name))==dump(definition(new,name))
 branch=ast.parse("row['link_proof'].get('cfg_profile') == 'd7-3ds-material-typed-except-finally-v1'",mode='eval').body
 expected=ast.parse("if row['link_proof'].get('cfg_profile') == 'd7-3ds-material-typed-except-finally-v1':\n from d7_material_typed_link import replay as replay_material\n code = replay_material(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)").body[0]
 class Restore(ast.NodeTransformer):
  count=0
  def visit_If(self,node):
   if dump(node.test)==dump(branch):
    self.count+=1;assert dump(ast.If(test=node.test,body=node.body,orelse=[]))==dump(expected)
    assert len(node.orelse)==1 and isinstance(node.orelse[0],ast.If)
    return self.generic_visit(node.orelse[0])
   return self.generic_visit(node)
 restore=Restore();restored=restore.visit(copy.deepcopy(definition(new,'apply_pascal')))
 assert restore.count==1 and dump(restored)==dump(definition(old,'apply_pascal'))
 data=(D/'decomp.py').read_bytes()if cli is None else cli
 needle=b'from fixed_image_3ds_material import main as mixed';assert data.count(needle)==1
 restored=data.replace(needle,b'from fixed_image_3ds_payload import main as mixed')
 import subprocess
 original=subprocess.check_output(['git','show','9801a1871c217aa8911692bebc4d21bba9403c65:decomp/decomp.py'],cwd=D.parent)
 assert restored==original
 return {'prior_backend_sha256':current.PRIOR_SHA256,'compile_function_identical':True,'old_apply_build_main_AST_preserved':True,'new_dispatches':1,'old_CLI_bytes_preserved_except_import':True}
def verify():
 result=backend();neg=[]
 def reject(label,fn):
  try:fn()
  except(AssertionError,ValueError,StopIteration):neg.append(label)
  else:raise AssertionError('Compatibility weakening accepted '+label)
 src=Path(current.__file__).read_text()
 reject('old_build_changed',lambda:backend(src.replace('output.write_bytes(rebuilt)',"output.write_bytes(rebuilt)\n    raise ValueError('changed')")))
 reject('new_dispatch_weakened',lambda:backend(src.replace("'d7-3ds-material-typed-except-finally-v1'","'any'")))
 reject('CLI_changed',lambda:backend(cli=(D/'decomp.py').read_bytes()+b'\n'))
 return {'backend':result,'negative_checks':neg}
if __name__=='__main__':print(verify())
