"""Prove the new dispatch leaves every older builder path byte/AST pinned."""
import ast,hashlib
from pathlib import Path
import fixed_image_case_finally as previous
import fixed_image_save_closure as current

def verify():
 current.legacy_pin()
 old=ast.parse(Path(previous.__file__).read_text());new=ast.parse(Path(current.__file__).read_text())
 definition=lambda tree,name:next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name==name)
 dump=lambda x:ast.dump(x,include_attributes=False)
 compile_dispatch=definition(new,'compile_pascal')
 prefix=ast.parse("profile=settings.get('compiler_profile')\nif profile is None:return legacy.compile_pascal(project,settings)").body
 assert [dump(x)for x in compile_dispatch.body[:2]]==[dump(x)for x in prefix]
 for name in ['build_project','main']:assert dump(definition(old,name))==dump(definition(new,name))
 branch=ast.parse("row['link_proof'].get('cfg_profile') in ('d7-single-empty-except-save-tail-v1','d7-player-managed-constructor-finally-bounds-v1')",mode='eval').body
 class PriorView(ast.NodeTransformer):
  count=0
  def visit_If(self,node):
   node=self.generic_visit(node)
   if dump(node.test)==dump(branch):
    self.count+=1;assert len(node.orelse)==1 and isinstance(node.orelse[0],ast.If)
    return node.orelse[0]
   return node
 view=PriorView();restored=view.visit(definition(new,'apply_pascal'))
 assert view.count==1 and dump(restored)==dump(definition(old,'apply_pascal'))
 d=Path(__file__).resolve().parents[2];cli=(d/'decomp.py').read_bytes()
 replacement=b'from fixed_image_save_closure import main as mixed'
 assert cli.count(replacement)==1
 restored=cli.replace(replacement,b'from fixed_image_case_finally import main as mixed')
 assert hashlib.sha256(restored).hexdigest()=='a64a18923cf7af1a5b4686772e9b52b6aefc68fcbaea38215ce97ad6994a871a'
 return {'previous_backend_sha256':current.PRIOR_SHA256,'legacy_compile_dispatch_unchanged':True,'legacy_build_and_main_AST_unchanged':True,'legacy_apply_pascal_AST_unchanged':True,'new_dispatch_branches':1,'profiles':2,'prior_cli_sha256':hashlib.sha256(restored).hexdigest(),'current_cli_sha256':hashlib.sha256(cli).hexdigest()}
