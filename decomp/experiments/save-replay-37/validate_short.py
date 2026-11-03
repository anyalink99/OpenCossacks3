"""Same guarded validation, shorter owned checkout name for D7's source path limit.

All original state, claim, ledger, clean-tree, command, freshness and receipt
checks remain byte-for-byte AST-equivalent. Only the temporary directory name
changes from validation-UUID to v-UUIDhex. The original driver is immutable.
"""
import ast,hashlib,importlib.util,inspect,sys,textwrap
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
import recovery_coordination as protocol
SOURCE_SHA256='459b44bf4ea3ff06965d1ecf3034fb5f72c977599e034fb6f276eeb123a998ba'

def short_repository(source=None):
 source=textwrap.dedent(inspect.getsource(protocol.Repository.validate))if source is None else source
 if hashlib.sha256(source.encode()).hexdigest()!=SOURCE_SHA256:raise ValueError('Original guarded protocol changed; audit the adapter')
 tree=ast.parse(source);baseline=ast.dump(tree,include_attributes=False)
 assignments=[q for q in ast.walk(tree)if isinstance(q,ast.Assign)and len(q.targets)==1 and isinstance(q.targets[0],ast.Name)and q.targets[0].id=='work']
 assert len(assignments)==1
 row=assignments[0];old=row.value
 expected=ast.parse("self.local/('validation-'+str(uuid.uuid4()))",mode='eval').body
 assert ast.dump(old,include_attributes=False)==ast.dump(expected,include_attributes=False)
 row.value=ast.parse("self.local/('v-'+uuid.uuid4().hex)",mode='eval').body
 changed=ast.dump(tree,include_attributes=False)
 row.value=old;assert ast.dump(tree,include_attributes=False)==baseline
 row.value=ast.parse("self.local/('v-'+uuid.uuid4().hex)",mode='eval').body
 assert ast.dump(tree,include_attributes=False)==changed
 namespace=dict(vars(protocol));exec(compile(ast.fix_missing_locations(tree),__file__,'exec'),namespace)
 return type('ShortRepository',(protocol.Repository,),{'validate':namespace['validate']})

def main():
 # Negative check: even a one-character change outside the sole naming edit is refused.
 try:short_repository(textwrap.dedent(inspect.getsource(protocol.Repository.validate))+'\n')
 except ValueError:pass
 else:raise AssertionError('Changed guarded protocol accepted')
 repository=short_repository()
 spec=importlib.util.spec_from_file_location('_unchanged_owned_short_driver',ROOT/'decomp/experiments/object-graph-03/validate_short.py')
 old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old);old.Repository=repository
 old.main()
if __name__=='__main__':main()
