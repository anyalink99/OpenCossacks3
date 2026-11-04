"""Audit the exact composition of two existing strict proof mechanisms."""
import ast,copy,hashlib,inspect,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import fixed_image_save_closure as previous,fixed_image_3ds_payload as current
import d7_case_copy_link as checker
CASE_SHA='9ac5cfdfde868ee70fc2dfaaf7aada953cfb3b77607bc3ce5714b3e41975f7e2'
CLI_SHA='3ac285493c654baeb34203bd6b07b4b968f9cd9fd226a00528cc4ece2c779726'
dump=lambda x:ast.dump(x,include_attributes=False)
def definition(tree,name):return next(x for x in tree.body if isinstance(x,ast.FunctionDef)and x.name==name)
def statement(text):return ast.parse(text).body[0]

def case_profile(source=None):
 old_path=D/'experiments/save-replay-19/case_finally.py'
 assert hashlib.sha256(old_path.read_bytes()).hexdigest()==CASE_SHA==checker.PRIOR_SHA256
 old=ast.parse(old_path.read_text());new=ast.parse(Path(checker.__file__).read_text()if source is None else source)
 expected_profile=statement("PROFILE='d7-guarded-dense-case-copy-v1'")
 assert sum(dump(n)==dump(expected_profile)for n in new.body)==1
 assert dump(definition(old,'prove'))==dump(definition(new,'prove'))
 replay=copy.deepcopy(definition(new,'replay'))
 needle=statement("actual={p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in [Path(__file__),_envelope]}")
 rows=[(i,n)for i,n in enumerate(replay.body)if dump(n)==dump(needle)]
 assert len(rows)==1
 replay.body[rows[0][0]]=statement("actual={p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in [Path(__file__),Path(__file__).with_name('case_finally_envelope.py')]}")
 assert dump(replay)==dump(definition(old,'replay'))
 removes=[
  "string_copy=(i.mnemonic,bytes(i.bytes))in(('movsd',b'\\xa5'),('rep movsd',b'\\xf3\\xa5'))",
  "if i.mnemonic in ('movsd','rep movsd')and not string_copy:raise a.LinkFailure('case_copy_encoding')",
  "copies=[{'offset':i.address-start,'hex':bytes(i.bytes).hex()}for i in ins if i.mnemonic in ('movsd','rep movsd')]",
  "if not copies:raise a.LinkFailure('case_copy_required')",
  "shape['string_copies']=copies",
  "shape['envelope_bytes']=_envelope_contract(raw,start,seh,fields)"]
 edits=[("i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS and not string_copy","i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS"),
        ("not string_copy and(not seh or at not in seh['fs_instructions'])","not seh or at not in seh['fs_instructions']")]
 remove_dumps={dump(statement(s)):i for i,s in enumerate(removes)}
 edit_dumps={dump(ast.parse(a,mode='eval').body):(i,ast.parse(b,mode='eval').body)for i,(a,b)in enumerate(edits)}
 class Restore(ast.NodeTransformer):
  counts=[0]*8
  def visit_Assign(self,node):
   key=dump(node)
   if key in remove_dumps:self.counts[remove_dumps[key]]+=1;return None
   return self.generic_visit(node)
  def visit_If(self,node):
   key=dump(node)
   if key in remove_dumps:self.counts[remove_dumps[key]]+=1;return None
   key=dump(node.test)
   if key in edit_dumps:
    i,test=edit_dumps[key];self.counts[6+i]+=1;node.test=copy.deepcopy(test)
   return self.generic_visit(node)
 restore=Restore();restored=restore.visit(copy.deepcopy(definition(new,'bounded')))
 assert restore.counts==[1]*8,restore.counts
 assert dump(restored)==dump(definition(old,'bounded'))
 return {'prior_checker_sha256':CASE_SHA,'unchanged_prove_AST':True,'replay_AST_unchanged_except_exact_pinned_envelope_path':True,'bounded_AST_unchanged_except_eight_explicit_copy_nodes':True,'new_encodings':['a5','f3a5'],'SEH_envelope_unchanged':True,'frame_and_cleanup_non_address_bytes_pinned_during_edits':True}

def backend(source=None,cli=None):
 current.legacy_pin();assert current.compile_pascal is previous.compile_pascal
 old=ast.parse(Path(previous.__file__).read_text());new=ast.parse(Path(current.__file__).read_text()if source is None else source)
 for name in ['build_project','main']:assert dump(definition(old,name))==dump(definition(new,name))
 branch=ast.parse("row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-copy-v1'",mode='eval').body
 expected=statement("if row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-copy-v1':\n from d7_case_copy_link import replay as replay_copy_case\n code = replay_copy_case(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)")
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
 needle=b'from fixed_image_3ds_payload import main as mixed';assert data.count(needle)==1
 restored=data.replace(needle,b'from fixed_image_save_closure import main as mixed')
 assert hashlib.sha256(restored).hexdigest()==CLI_SHA
 return {'prior_backend_sha256':current.PRIOR_SHA256,'compile_function_identical':True,'legacy_apply_build_main_AST_preserved':True,'new_dispatches':1,'prior_cli_sha256':CLI_SHA}

def negatives():
 result=[]
 def reject(label,fn):
  try:fn()
  except(AssertionError,ValueError,StopIteration):result.append(label)
  else:raise AssertionError('Changed compatibility contract accepted: '+label)
 src=Path(checker.__file__).read_text()
 assert src.count("count<=256")==1
 reject('case_table_bound_weakened',lambda:case_profile(src.replace('count<=256','count<=512')))
 reject('case_guard_weakened',lambda:case_profile(src.replace("prev[0].mnemonic!='ja'","prev[0].mnemonic!='jne'")))
 reject('case_copy_profile_renamed',lambda:case_profile(src.replace("PROFILE='d7-guarded-dense-case-copy-v1'","PROFILE='changed'")))
 src=Path(current.__file__).read_text()
 reject('legacy_build_changed',lambda:backend(src.replace("output.write_bytes(rebuilt)","output.write_bytes(rebuilt)\n    raise ValueError('changed')")))
 reject('old_CLI_changed',lambda:backend(cli=(D/'decomp.py').read_bytes()+b'\n'))
 return result

def verify():return {'case_profile':case_profile(),'backend':backend(),'negative_checks':negatives()}
