"""Order already audited obligations, preserving worker paths and proof contracts."""
import ast
from collections import defaultdict
import json
from pathlib import PurePosixPath
from time import perf_counter

PROJECT = 'decomp/recovered/'
SCOPE_FILE = 'decomp/experiments/fixed-map-bindings-127/carrier_sources.py'


def scoped_pairs(raw):
    """Read the literal scope declarations of both historical installer versions."""
    values = {}
    for node in ast.parse(raw).body:
        if not isinstance(node, ast.Assign) or not isinstance(node.targets[0], ast.Name):
            continue
        name = node.targets[0].id
        if name in ('SCOPED_CARRIERS', 'SOURCE_DIRECTORY', 'ENTRY'):
            values[name] = ast.literal_eval(node.value)
    if 'SCOPED_CARRIERS' in values:
        return set(values['SCOPED_CARRIERS'])
    if 'SOURCE_DIRECTORY' in values and 'ENTRY' in values:
        return {(values['SOURCE_DIRECTORY'], values['ENTRY'])}
    return set()


def plan(root, scripts, workers, ledger, tracked):
    if not 1 <= workers <= 4 or len(scripts) != len(set(scripts)):
        raise ValueError('Invalid proof worker request')
    selected = set(scripts)
    by_module = defaultdict(set)
    overloads = defaultdict(list)
    reasons = defaultdict(list)
    for path, script in ledger['experiment_verifiers'].items():
        if script not in selected:
            continue
        if path not in tracked:
            raise ValueError('Untracked proof report: ' + path)
        report = json.loads((root / path).read_bytes())
        if not isinstance(report, dict) or not isinstance(report.get('module'), str):
            continue
        module = report['module']
        by_module[module].add(script)
        abi = report.get('abi')
        edges = abi.get('boundaries') if isinstance(abi, dict) else None
        for edge in edges if isinstance(edges, list) else ():
            if isinstance(edge, dict) and edge.get('kind') == 'exact_retained_overload':
                overloads[edge.get('native_va')].append((script, module, edge.get('symbol')))

    project = json.loads((root / PROJECT / 'project.json').read_bytes())
    scoped = scoped_pairs((root / SCOPE_FILE).read_bytes()) if SCOPE_FILE in tracked else set()
    units = defaultdict(set)
    for path in tracked:
        if path.startswith(PROJECT) and path.lower().endswith(('.pas', '.dcu')):
            relative = path[len(PROJECT):]
            units[str(PurePosixPath(relative).parent).casefold()].add(relative)
    for layer in [project['pascal'], *project['pascal_layers']]:
        module = layer.get('module')
        if overloads and module:
            for row in layer.get('functions', []):
                for script, source, symbol in overloads.get(row['va'], ()):
                    if source != module:
                        reasons[script].append(dict(kind='accepted overload', symbol=symbol,
                                                    native_va=row['va'], owner=module))
        pair = (layer.get('source_directory'), layer.get('entry_point'))
        if module not in by_module or not all(pair) or pair in scoped:
            continue
        directories = [pair[0], *layer.get('unit_directories', [])]
        visible = set().union(*(units[d.casefold()] for d in directories))
        declared = {s['path'].casefold() for s in layer.get('sources', [])}
        extra = sorted(p for p in visible if p.casefold() not in declared)
        if extra:
            for script in by_module[module]:
                reasons[script].append(dict(kind='source search scope', module=module,
                                            carrier='/'.join(pair), extra_units=extra))

    def priority(script):
        hints = reasons.get(script, ())
        if any(r['kind'] == 'accepted overload' for r in hints):
            return 0
        return 1 if hints else 2

    # Workers.run assigns items round-robin. Sort inside each existing lane so
    # exact-input certificates still address the original worker checkout.
    order = list(scripts)
    for lane in range(workers):
        order[lane::workers] = sorted(scripts[lane::workers], key=priority)
    return dict(order=order, reasons=dict(reasons))


def run_proofs(pool, scripts, workers, nonce, logs, timings):
    started = perf_counter()
    with timings.span('proof_queue'):
        queue = plan(pool.root, scripts, workers, pool.ledger, pool.tracked)
        queue['workers'] = workers
        queue['planning_seconds'] = perf_counter() - started
        (logs / 'proof-queue.json').write_text(json.dumps(queue, indent=2), encoding='utf-8')
    rows = pool.run(queue['order'], workers, nonce)
    if [r['script'] for r in rows] != queue['order']:
        raise ValueError('Worker results differ from dispatched obligations')
    indexed = {r['script']: r for r in rows}
    return [indexed[script] for script in scripts]
