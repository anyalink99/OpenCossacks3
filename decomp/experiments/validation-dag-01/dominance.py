"""Fail-closed audit of unchanged verifier CLI checks dominated by a fresh call.

No checker function is replaced, patched or cached. Only redundant standalone
processes are omitted: the original verifier36 runs its complete original chain.
"""
import ast,copy,hashlib,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent
ROOT=EXP.parents[2]
SCRIPT=lambda stage:'decomp/experiments/save-replay-%02d/verify.py'%stage
dump=lambda node:ast.dump(node,include_attributes=False)
sha=lambda data:hashlib.sha256(data).hexdigest()

def function(tree,name):
 rows=[n for n in tree.body if isinstance(n,ast.FunctionDef)and n.name==name]
 if len(rows)!=1:raise ValueError('Expected unique function '+name)
 return rows[0]

class Normalize(ast.NodeTransformer):
 def visit_Attribute(self,node):
  node=self.generic_visit(node)
  if isinstance(node.value,ast.Name)and node.value.id=='previous':return ast.Name(id=node.attr,ctx=ast.Load())
  return node
 def visit_Assert(self,node):
  node=self.generic_visit(node);node.msg=None;return node
 def visit_Name(self,node):
  if node.id=='a':node.id='args'
  return node

def normalized(nodes):
 return [dump(Normalize().visit(copy.deepcopy(n)))for n in nodes]

def main_core(tree):
 body=function(tree,'main').body
 prefix=ast.parse("ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()").body
 if normalized(body[:3])!=normalized(prefix):raise ValueError('Unknown CLI/default flags')
 tail=body[-1]
 if not(isinstance(tail,ast.Expr)and isinstance(tail.value,ast.Call)and isinstance(tail.value.func,ast.Name)and tail.value.func.id=='print'):raise ValueError('Unknown CLI tail')
 lists=[n for n in ast.walk(tail)if isinstance(n,ast.List)]
 if len(lists)!=1 or not all(isinstance(n,ast.Constant)and isinstance(n.value,str)for n in lists[0].elts):raise ValueError('Unknown CLI summary fields')
 keys=[n.value for n in lists[0].elts]
 if not set(keys)<={'accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes','new_indexed_bytes'}:raise ValueError('Unproved summary access')
 expected=ast.parse('print(json.dumps({k:r[k]for k in '+repr(keys)+'},indent=2))').body[0]
 if normalized([tail])!=normalized([expected]):raise ValueError('CLI tail has additional work')
 result=[]
 for node in body[3:-1]:
  if isinstance(node,ast.If):
   test=ast.unparse(Normalize().visit(copy.deepcopy(node.test)))
   if test=='not args.freeze'and not node.orelse:result+=node.body
   elif test=='args.freeze'and node.orelse:result+=node.orelse
   else:raise ValueError('Unproved CLI branch '+test)
  else:result.append(node)
 return normalized(result)

def preserved_core(tree,stage):
 body=function(tree,'preserved_stage').body
 if not isinstance(body[-1],ast.Return):raise ValueError('Missing prerequisite receipt')
 body=body[:-1]
 if stage==36:
  # The original module-context repair is retained in the executing checker.
  # Audit its whole shape; compare the try's unconditional verification body.
  expected=ast.parse("""saved_factory=sys.modules.get('factory_contract')
sys.modules['factory_contract']=module('_api_preserved_factory35',previous.EXP/'factory_contract.py')
try:r,n=previous.produce();r['production_installation']=previous.installed(r,n)
finally:
 if saved_factory is None:sys.modules.pop('factory_contract',None)
 else:sys.modules['factory_contract']=saved_factory
""").body
  if normalized(body[1:4])!=normalized(expected):raise ValueError('Factory context wrapper changed')
  body=body[:1]+body[3].body+body[4:]
 return normalized(body)

def encoded_shape(tree,stage,trees):
 if stage>20:
  assignments={target.id:n.value for n in tree.body if isinstance(n,ast.Assign)for target in n.targets if isinstance(target,ast.Name)}
  expected='previous.encoded'if stage==21 else'core.encoded'
  if ast.unparse(assignments['encoded'])!=expected:raise ValueError('Unknown encoder alias')
  if stage>=22 and ast.unparse(assignments['core'])!=('previous.previous'if stage==22 else'previous.core'):raise ValueError('Unknown core alias')
  return encoded_shape(trees[20],20,trees)
 f=copy.deepcopy(function(tree,'encoded'))
 if len(f.args.args)!=1:raise ValueError('Unknown encoder signature')
 old=f.args.args[0].arg
 class Rename(ast.NodeTransformer):
  def visit_Name(self,node):
   if node.id==old:node.id='value'
   return node
 f=Rename().visit(f);f.args.args[0].arg='value';return dump(f)

def historical(paths):
 epoch='c5fcac9e9527137a302dcfd1b2a224147b8c7e4c'
 payload=''.join(epoch+':'+p+'\n'for p in paths).encode()
 raw=subprocess.run(['git','cat-file','--batch'],input=payload,capture_output=True,cwd=ROOT,check=True).stdout
 at=0;result={}
 for path in paths:
  end=raw.index(b'\n',at);parts=raw[at:end].split()
  if len(parts)!=3 or parts[1]!=b'blob':raise ValueError('Historical blob missing: '+path)
  count=int(parts[2]);at=end+1;result[path]=raw[at:at+count];at+=count
  if raw[at:at+1]!=b'\n':raise ValueError('Bad historical blob delimiter')
  at+=1
 if at!=len(raw):raise ValueError('Unexpected historical bytes')
 return result

def audit(root,scripts,overrides=None,certificate=None):
 root=Path(root);overrides=overrides or {};cert=json.loads((EXP/'contract.json').read_bytes())if certificate is None else certificate
 if cert['schema']!=1 or cert['historical_commit']!='c5fcac9e9527137a302dcfd1b2a224147b8c7e4c':raise ValueError('Unknown audit epoch')
 if set(cert['scripts'])!=set(SCRIPT(i)for i in range(20,37)):raise ValueError('Incomplete chain certificate')
 frozen=historical(list(cert['scripts'])+['recovery/accepted.json'])
 if cert['scripts']!={p:sha(frozen[p])for p in cert['scripts']}:raise ValueError('Certificate differs from immutable Git epoch')
 required=sorted(set(json.loads(frozen['recovery/accepted.json'])['experiment_verifiers'].values()))
 if cert['required_scripts']!=required:raise ValueError('Certificate inventory differs from immutable Git epoch')
 if sorted(scripts)!=cert['required_scripts']or len(set(scripts))!=48:raise ValueError('Required verifier inventory changed')
 trees={};rows=[]
 for i in range(20,37):
  path=SCRIPT(i);raw=overrides.get(path,(root/path).read_bytes())
  if sha(raw)!=cert['scripts'][path]:raise ValueError('Changed verifier '+path)
  trees[i]=ast.parse(raw)
 for parent in range(21,37):
  child=parent-1;a=trees[child];b=trees[parent]
  setup="assert json.loads((EXP/'inputs-sha256.json').read_bytes())=="+('input_hashes()'if child==20 else'inputs()')
  setup+='\nr=produce()\nn,*_=build.p.inputs()'if child==20 else'\nr,n=produce()'
  setup+="\nr['production_installation']=installed(r,n)\nassert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))"
  if main_core(a)!=normalized(ast.parse(setup).body):raise ValueError('Unknown default verification obligations')
  if main_core(a)!=preserved_core(b,parent):raise ValueError('Prerequisite does not dominate CLI '+str(child))
  if encoded_shape(a,child,trees)!=encoded_shape(b,parent,trees):raise ValueError('Frozen result encoder differs')
  source=(overrides.get(SCRIPT(parent),(root/SCRIPT(parent)).read_bytes())).decode()
  if "save-replay-%02d/verify.py"%child not in source:raise ValueError('Prerequisite import edge missing')
  prod=function(b,'produce').body
  simple=ast.parse('return current(preserved_stage())').body
  if parent>=34:
   if normalized(prod)!=normalized(simple):raise ValueError('Prerequisite not unconditional')
  elif normalized(prod[:1])!=normalized(ast.parse('gate=preserved_stage()').body):raise ValueError('Prerequisite not first')
  rows.append({'parent':SCRIPT(parent),'child':SCRIPT(child),'input_checks':True,'fresh_produce':True,'installation_checks':True,'frozen_result_equality':True,'unconditional':True})
 removed={SCRIPT(i)for i in range(20,36)}
 selected=[s for s in scripts if s not in removed]
 if len(selected)!=32 or SCRIPT(36)not in selected:raise ValueError('Incomplete selected roots')
 return {'schema':1,'edges':rows,'required_scripts':sorted(scripts),'selected_roots':selected,'dominated_scripts':sorted(removed),'fresh_required_count':48,'standalone_processes':32,'reused_previous_run_results':0}
