"""Prove the legacy builder paths are unchanged in the versioned case builder."""
import ast,hashlib
from pathlib import Path
import fixed_image as legacy
import fixed_image_cases as current

def verify():
 current.legacy_pin();a=ast.parse(Path(legacy.__file__).read_text());b=ast.parse(Path(current.__file__).read_text())
 def definition(tree,name):return next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name==name)
 def dump(node):return ast.dump(node,include_attributes=False)
 old_build=definition(a,'build_project');new_build=definition(b,'build_project');assert dump(old_build)==dump(new_build)
 case_test=ast.parse("row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-v1'",mode='eval').body
 class LegacyView(ast.NodeTransformer):
  count=0
  def visit_If(self,node):
   node=self.generic_visit(node)
   if dump(node.test)==dump(case_test):
    self.count+=1;assert len(node.orelse)==1 and isinstance(node.orelse[0],ast.If)
    assert [x.name for x in node.body if isinstance(x,ast.ImportFrom)for x in x.names]==['replay']
    return node.orelse[0]
   return node
 view=LegacyView();old_apply=definition(a,'apply_pascal');new_apply=view.visit(definition(b,'apply_pascal'));assert view.count==1 and dump(old_apply)==dump(new_apply)
 return{'legacy_backend_sha256':current.LEGACY_SHA256,'old_build_project_ast_unchanged':True,'old_apply_pascal_paths_ast_unchanged':True,'new_dispatches':1,'profile':'d7-guarded-dense-case-v1'}
