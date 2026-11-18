"""Plan native dependencies, check carrier retention, and run the default acceptance entry point."""
import argparse
from collections import defaultdict
from graphlib import CycleError, TopologicalSorter
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/'decomp/toolchain/c3'))
sys.path.insert(0, str(ROOT/'tools'))
from address_link import decode, image_bytes, load_pe
from capstone import CS_GRP_CALL, CS_GRP_JUMP
from capstone.x86_const import X86_OP_IMM
from library_batch import map_entries
from recovery_task import local_path

PREPARE = HERE.parent/'batch-preparation-20261118/prepare.py'
TRANSPORT = HERE.parent/'validation-catalog-122/compiler_paths.py'


def read(path):
    return json.loads(path.read_bytes())


def proof_order(sizes, callers):
    graph = TopologicalSorter()
    for va in sizes:
        graph.add(va, *(target for target, sites in callers.items() if target in sizes and va in sites))
    try:
        graph.prepare()
    except CycleError:
        pass  # Independent ready nodes remain available even with a cycle.
    waves = []
    done = set()
    while graph.is_active():
        ready = sorted(graph.get_ready())
        if not ready:
            break
        waves.append(ready)
        done.update(ready)
        graph.done(*ready)
    return waves, sorted(set(sizes)-done)


def plan(args):
    selected = read(args.targets)['functions']
    sizes = {r['va']: r['size'] for r in selected}
    end = 0
    for va, size in sorted(sizes.items()):
        if size <= 0 or va < end or len(sizes) != len(selected):
            raise ValueError('Supply unique, non-overlapping native bodies with positive sizes')
        end = va + size
    if not sizes:
        raise ValueError('Empty target set')
    ledger = read(ROOT/'recovery/accepted.json')
    raw = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    if hashlib.sha256(raw).hexdigest() != ledger['binary_sha256']:
        raise ValueError('Native image differs from ledger')
    native = load_pe(raw)
    callers = defaultdict(set)
    indirect = []
    for va, size in sizes.items():
        for ins in decode(image_bytes(native, va, size), va):
            if not (ins.group(CS_GRP_CALL) or ins.group(CS_GRP_JUMP)):
                continue
            if len(ins.operands) != 1 or ins.operands[0].type != X86_OP_IMM:
                indirect.append(dict(caller=va, at=ins.address, instruction=ins.mnemonic))
                continue
            target = ins.operands[0].imm & 0xffffffff
            if not va <= target < va+size:
                callers[target].add(va)
    manifest = read(ROOT/'decomp/recovered/project.json')
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    names = defaultdict(set)
    owners = defaultdict(set)
    for layer in layers:
        for row in layer.get('functions', []):
            if row.get('map_symbol'):
                owners[row['map_symbol']].add(row['va'])
                if row['va'] in callers:
                    names[row['va']].add(row['map_symbol'])
    helpers = read(args.helpers) if args.helpers else {}
    for name, item in helpers.items():
        names[item['va']].add(name)
        owners[name].add(item['va'])
    publics = defaultdict(set)
    if args.map or args.image:
        if not (args.map and args.image):
            raise ValueError('Supply both MAP and corresponding carrier image')
        for row in map_entries(args.map.read_text(encoding='latin1'), load_pe(args.image.read_bytes())):
            if row['segment'] == 1:
                publics[row['symbol']].add(row['address'])
    required = set(helpers)
    for target in callers:
        required.update(names[target])
    accepted = {r['va'] for r in ledger['functions']}
    at_native = defaultdict(set)
    for name, addresses in publics.items():
        for address in addresses:
            at_native[address].update(owners.get(name, ()))
    candidates = []
    for target in sorted(callers):
        for name in sorted(names[target]):
            if owners[name] == {target} and len(publics[name]) == 1:
                address = next(iter(publics[name]))
                if at_native[address] == {target}:
                    candidates.append(dict(symbol=name, native=target, compiled=address))
    waves, blocked = proof_order(sizes, callers)
    edges = [dict(target=q, names=sorted(names[q]), callers=sorted(sites), in_batch=q in sizes,
                  accepted=q in accepted) for q, sites in sorted(callers.items())]
    return dict(selected=len(sizes), direct_targets=edges, indirect_sites=indirect,
                missing_map_symbols=sorted(k for k in required if not publics[k]) if args.map else None,
                ambiguous_map_symbols={k:sorted(publics[k]) for k in sorted(required) if len(publics[k])>1},
                binding_candidates=candidates, proof_waves=waves, blocked_by_cycles=blocked,
                compiler_invocations=0, source_credit=0)


REF = re.compile(r'(?im)^\s*Refs\[(\d+)\]\s*:=\s*(\w+)\s*;[ \t]*$')
ARRAY = re.compile(r'(?i)(\bRefs\s*:\s*array\s*\[\s*0\s*\.\.\s*)(\d+)(\s*\]\s*of\s*TClass\b)')


def retention(draft, seed):
    def refs(text):
        matches = list(REF.finditer(text))
        arrays = list(ARRAY.finditer(text))
        if (len(arrays)!=1 or not matches or [int(m[1]) for m in matches]!=list(range(len(matches)))
                or int(arrays[0][2])+1!=len(matches)):
            raise ValueError('Unsupported or incomplete Refs array')
        return [m[2] for m in matches]
    old = refs(draft)
    existing = {c.lower() for c in old}
    added = [c for c in refs(seed) if c.lower() not in existing]
    output = ARRAY.sub(lambda m:m[1]+str(len(old)+len(added)-1)+m[3], draft)
    pos = list(REF.finditer(output))[-1].end()
    statements = ''.join('\n  Refs['+str(i)+']:='+c+';' for i,c in enumerate(added,len(old)))
    return output[:pos]+statements+output[pos:], added


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='action', required=True)
    planning = commands.add_parser('plan')
    planning.add_argument('--targets', type=Path, required=True, help='JSON functions with integer va and size')
    planning.add_argument('--helpers', type=Path, help='Required name -> {va, ...} helper contract')
    planning.add_argument('--map', type=Path)
    planning.add_argument('--image', type=Path)
    carrier = commands.add_parser('retain')
    carrier.add_argument('--draft', type=Path, required=True)
    carrier.add_argument('--seed', type=Path, required=True, help='Installed, source-pinned Delphi carrier')
    carrier.add_argument('--output', type=Path, required=True, help='New .local draft path')
    accept = commands.add_parser('accept')
    accept.add_argument('--recipe', type=Path, required=True)
    args = parser.parse_args()
    start = time.perf_counter()
    if args.action == 'plan':
        result = plan(args)
    elif args.action == 'retain':
        project = ROOT/'decomp/recovered'
        manifest = read(project/'project.json')
        name = args.seed.resolve().relative_to(project).as_posix()
        digest = hashlib.sha256(args.seed.read_bytes()).hexdigest()
        if not any(s['path']==name and s['sha256']==digest for layer in
                   [manifest['pascal'], *manifest['pascal_layers']] for s in layer.get('sources', [])):
            raise ValueError('Seed carrier is not a pinned installed source')
        result_text, added = retention(args.draft.read_text(encoding='latin1'), args.seed.read_text(encoding='latin1'))
        path = local_path(args.output)
        with path.open('x', encoding='latin1', newline='') as f:
            f.write(result_text)
        result = dict(added_classes=added, output=str(path), seed_sha256=digest, source_credit=0)
    else:
        recipe = args.recipe.resolve().relative_to(ROOT)
        data = read(ROOT/recipe)
        commands = [('pin_contract', [str(PREPARE), 'check', '--recipe', recipe.as_posix()]),
                    ('default_verifier', [str(TRANSPORT), data['verifier']])]
        for phase, command in commands:
            before = time.perf_counter()
            rc = subprocess.run([sys.executable, *command], cwd=ROOT).returncode
            print(json.dumps(dict(phase=phase, seconds=time.perf_counter()-before, exit_code=rc,
                                  elapsed_seconds=time.perf_counter()-start)), flush=True)
            if rc:
                return rc
        return 0
    result['seconds'] = time.perf_counter()-start
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
