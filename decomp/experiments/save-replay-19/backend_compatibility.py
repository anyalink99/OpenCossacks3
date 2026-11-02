"""All legacy builder paths remain structurally identical before the new dispatch."""
import ast,hashlib
from pathlib import Path
import fixed_image_cases as previous
import fixed_image_case_finally as current

def verify():
 current.legacy_pin();a=ast.parse(Path(previous.__file__).read_text());b=ast.parse(Path(current.__file__).read_text())
 def definition(tree,name):return next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name==name)
 def dump(node):return ast.dump(node,include_attributes=False)
 assert dump(definition(a,'build_project'))==dump(definition(b,'build_project'))
 branch=ast.parse("row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-finally-v1'",mode='eval').body
 class PriorView(ast.NodeTransformer):
  count=0
  def visit_If(self,node):
   node=self.generic_visit(node)
   if dump(node.test)==dump(branch):
    self.count+=1;assert len(node.orelse)==1 and isinstance(node.orelse[0],ast.If)
    return node.orelse[0]
   return node
 view=PriorView();new=view.visit(definition(b,'apply_pascal'));assert view.count==1 and dump(new)==dump(definition(a,'apply_pascal'))
 root=Path(__file__).resolve().parents[2];cli=(root/'decomp.py').read_bytes();assert cli.count(b'from fixed_image_case_finally import main as mixed')==1
 restored=cli.replace(b'from fixed_image_case_finally import main as mixed',b'from fixed_image_cases import main as mixed')
 # The former CLI hash is pinned by the untouched batch16 input archive.
 old=json_input(root/'experiments/save-replay-16/inputs-sha256.json')['../../decomp.py']
 assert hashlib.sha256(restored).hexdigest()==old,'CLI has changes beyond its versioned backend import'
 return {'previous_backend_sha256':current.CASE_BACKEND_SHA256,'legacy_build_project_ast_unchanged':True,'legacy_apply_pascal_paths_ast_unchanged':True,'new_dispatches':1,'cli_previous_sha256':old,'cli_current_sha256':hashlib.sha256(cli).hexdigest(),'profile':'d7-guarded-dense-case-finally-v1'}

def json_input(path):
 import json
 return json.loads(path.read_bytes())
