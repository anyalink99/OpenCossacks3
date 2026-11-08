"""Operational adapter: preserve every guard; put generated logs in .local."""
import ast, inspect, sys, textwrap
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/experiments/validation-flow-63-v2'))
import driver as v2
sys.path.insert(0, str(ROOT / 'decomp/experiments/save-replay-37'))
import validate_short


def repository(source=None):
    # The immutable existing adapter first checks the original source hash and
    # makes its audited short-path substitution. Do not change that function.
    original = validate_short.short_repository(source)
    source = textwrap.dedent(inspect.getsource(validate_short.protocol.Repository.validate)) if source is None else source
    tree = ast.parse(source)
    baseline = ast.dump(tree, include_attributes=False)
    expected = ast.parse("work/('validation-%d.log'%len(results))", mode='eval').body
    matches = [node for node in ast.walk(tree) if ast.dump(node, include_attributes=False) == ast.dump(expected, include_attributes=False)]
    assert len(matches) == 1
    target = matches[0]
    assert isinstance(target, ast.BinOp)
    target.left = ast.parse("work/'.local'", mode='eval').body
    # Restore the sole log-location edit and compare the entire original AST.
    changed = ast.dump(tree, include_attributes=False)
    target.left = ast.Name(id='work', ctx=ast.Load())
    assert ast.dump(tree, include_attributes=False) == baseline
    target.left = ast.parse("work/'.local'", mode='eval').body
    assert ast.dump(tree, include_attributes=False) == changed
    # Apply the same short-name edit as the unchanged audited adapter.
    nodes = [n for n in ast.walk(tree) if isinstance(n, ast.Assign) and len(n.targets) == 1 and isinstance(n.targets[0], ast.Name) and n.targets[0].id == 'work']
    assert len(nodes) == 1
    assert ast.dump(nodes[0].value, include_attributes=False) == ast.dump(ast.parse("self.local/('validation-'+str(uuid.uuid4()))", mode='eval').body, include_attributes=False)
    nodes[0].value = ast.parse("self.local/('v-'+uuid.uuid4().hex)", mode='eval').body
    namespace = dict(vars(validate_short.protocol))
    exec(compile(ast.fix_missing_locations(tree), __file__, 'exec'), namespace)
    return type('LocalLogRepository', (original,), {'validate': namespace['validate']})


def main():
    # A source change outside these two operational edits must still be refused.
    try:
        repository(textwrap.dedent(inspect.getsource(validate_short.protocol.Repository.validate)) + '\n')
    except ValueError:
        pass
    else:
        raise AssertionError('Changed guarded protocol accepted')
    adapter = repository()
    v2.validate_short = validate_short
    # v2 imports this module normally; redirect only its repository factory.
    validate_short.short_repository = lambda: adapter
    v2.main()


if __name__ == '__main__':
    main()
