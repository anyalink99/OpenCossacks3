"""Read-only preparation checks for explicit-unit Delphi library carriers.

This checks preparation, not ABI, ownership, proof acceptance or the full EXE.
Verifier imports run in an isolated process with external process launch denied.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path, PureWindowsPath
import re
import subprocess
import sys
import time
import types

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
ROUTES = {
    'process123': 'decomp/experiments/validation-process-123/runner.py',
    'tooling124': 'decomp/experiments/validation-tooling-124/runner.py',
}
PROFILE = 'd7-save-closure-no-carrier-assert-literals-v1'


class Refusal(ValueError):
    def __init__(self, code, detail):
        self.code, self.detail = code, detail
        super().__init__(code + ': ' + detail)


def require(ok, code, detail):
    if not ok:
        raise Refusal(code, detail)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    def pairs(items):
        result = {}
        for key, value in items:
            require(key not in result, 'duplicate_key', key)
            result[key] = value
        return result
    return json.loads(path.read_bytes(), object_pairs_hook=pairs)


def safe(root, name):
    require(isinstance(name, str) and name and '\\' not in name and
            ':' not in name and not PureWindowsPath(name).root and
            not PureWindowsPath(name).drive and not Path(name).is_absolute() and
            '..' not in Path(name).parts, 'unsafe_path', str(name))
    target = root / name
    for path in [target, *target.parents]:
        if path == root.parent:
            break
        require(path.exists(), 'missing_input', name)
        require(not path.is_symlink() and not (getattr(path.stat(), 'st_file_attributes', 0) & 0x400),
                'linked_input', name)
    require(target.is_file(), 'not_file', name)
    return target


def load(path, name):
    sys.path.insert(0, str(path.parent))
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def helper_inventory(root, module):
    """Follow real code globals, including unregistered modules/from-imports."""
    pending, seen, paths = [module], set(), set()

    def owned(name):
        if not name or str(name).startswith('<'):
            return None
        path = Path(name).resolve()
        if path.is_relative_to(root / 'decomp') or path.is_relative_to(root / 'tools'):
            return path.relative_to(root).as_posix()
        return None

    while pending:
        value = pending.pop()
        if id(value) in seen:
            continue
        seen.add(id(value))
        if isinstance(value, types.ModuleType):
            name = owned(getattr(value, '__file__', None))
            if name:
                paths.add(name)
                pending.extend(vars(value).values())
        elif isinstance(value, types.FunctionType):
            name = owned(value.__code__.co_filename)
            if name:
                paths.add(name)
                pending.extend(value.__globals__.values())
                pending.extend(value.__defaults__ or ())
                pending.extend((value.__kwdefaults__ or {}).values())
                for cell in value.__closure__ or ():
                    try:
                        pending.append(cell.cell_contents)
                    except ValueError:
                        pass
        elif isinstance(value, (classmethod, staticmethod)):
            pending.append(value.__func__)
        elif isinstance(value, property):
            pending.extend((value.fget, value.fset, value.fdel))
        elif isinstance(value, type):
            # Visiting a class does not instantiate it or evaluate properties.
            pending.extend(value.__bases__)
            pending.extend(v for v in vars(value).values()
                           if isinstance(v, (types.FunctionType, classmethod, staticmethod, property)))
    return {name: sha(safe(root, name)) for name in sorted(paths)}


def no_processes(event, args):
    if event in ('subprocess.Popen', 'os.system', 'os.spawn', 'os.posix_spawn'):
        raise Refusal('import_process_launch', 'Verifier import attempted to launch a process')


def isolated(root, action, verifier, route=None):
    command = [sys.executable, str(Path(__file__).resolve()), action,
               '--repo', str(root), '--verifier', verifier]
    if route:
        command.extend(['--route', route])
    result = subprocess.run(command, cwd=root, capture_output=True, timeout=30)
    try:
        value = json.loads(result.stdout)
    except ValueError as error:
        raise Refusal('isolated_check', action + ' did not return a structured result') from error
    require(result.returncode == 0 and value.get('passed') is True,
            value.get('code', 'isolated_check'), value.get('detail', action + ' failed'))
    return value


def checkpoint_contract(root, verifier, route):
    require(route in ROUTES, 'unsupported_checkpoint', str(route))
    tracked = set(subprocess.check_output(['git', 'ls-tree', '-r', '--name-only', '-z', 'HEAD'],
                                          cwd=root).decode().split('\0')) - {''}
    sys.addaudithook(no_processes)
    runner = load(safe(root, ROUTES[route]), '_preparation_checkpoint')
    try:
        return runner.root_pins(root, verifier, tracked, set()) if route == 'tooling124' else \
            runner.legacy.old.pins(root, verifier, tracked, set())
    except (ValueError, OSError) as error:
        raise Refusal('checkpoint_pin_contract', str(error)) from error


def source_paths(root, recipe, pins):
    carrier = recipe['carrier']
    require(isinstance(carrier, dict), 'recipe_schema', 'carrier must be an object')
    require(carrier['profile'] == PROFILE, 'unsupported_profile', str(carrier['profile']))
    entry = carrier['entry']
    require(entry.startswith('decomp/recovered/') and entry.endswith('.dpr'),
            'unsupported_carrier', entry)
    source = safe(root, entry).read_text(encoding='utf-8-sig')
    # Tokenize strings before comments so comment markers inside paths stay literal.
    tokens = re.findall(r"'(?:''|[^'])*'|//[^\r\n]*|\{[^}]*\}|\(\*.*?\*\)|[A-Za-z_]\w*|[^\s]",
                        source, re.S)
    clean = []
    for token in tokens:
        if token.startswith(('//', '{', '(*')):
            require(not token.startswith(('{$', '(*$')), 'unsupported_directive', entry)
        else:
            clean.append(token)
    require(clean and clean[0].lower() == 'library', 'unsupported_carrier', 'Expected library DPR')
    uses = [i for i, token in enumerate(clean) if token.lower() == 'uses']
    require(len(uses) == 1, 'unsupported_uses', 'Expected one explicit uses clause')
    i, resolved = uses[0] + 1, {entry}
    while True:
        require(i + 2 < len(clean) and re.fullmatch(r'[A-Za-z_]\w*', clean[i]) and
                clean[i+1].lower() == 'in' and clean[i+2].startswith("'"),
                'unsupported_uses', 'Declare each unit with an explicit in path')
        name = clean[i+2][1:-1].replace("''", "'")
        require('/' not in name, 'dcc_path_separator', 'Use backslashes in Delphi in paths')
        win = PureWindowsPath(name)
        require(not win.drive and not win.root, 'unsafe_unit_path', name)
        target = (root / entry).parent.joinpath(*win.parts)
        resolved_path = target.resolve()
        require(resolved_path.is_relative_to(root / 'decomp/recovered'), 'unsafe_unit_path', name)
        rel = resolved_path.relative_to(root).as_posix()
        # Check lexical parents too: resolving a junction must not hide it.
        cursor = (root / entry).parent
        for part in win.parts:
            if part == '..':
                cursor = cursor.parent
            elif part != '.':
                cursor /= part
                require(cursor.exists() and not cursor.is_symlink() and
                        not (getattr(cursor.stat(), 'st_file_attributes', 0) & 0x400),
                        'missing_or_linked_unit', name)
        safe(root, rel)
        resolved.add(rel)
        i += 3
        require(i < len(clean) and clean[i] in (',', ';'), 'unsupported_uses', entry)
        if clean[i] == ';':
            break
        i += 1
    declared = carrier['sources']
    require(isinstance(declared, list) and all(isinstance(name, str) for name in declared) and
            len(declared) == len(set(declared)) and
            set(declared) == resolved, 'source_inventory', 'Declared sources must match DPR plus explicit units')
    for name in sorted(resolved):
        require(name in pins and sha(safe(root, name)) == pins[name], 'source_pin', name)
    return sorted(resolved)


def check(root, recipe, inventory=None):
    require(isinstance(recipe, dict) and recipe.get('schema') == 1, 'recipe_schema', 'Expected schema 1')
    verifier = recipe['verifier']
    safe(root, verifier)
    pin_path = recipe['pins']['path']
    raw = read(safe(root, pin_path))
    require(isinstance(raw, dict) and raw, 'pin_inventory', 'Expected a nonempty hash mapping')
    base = recipe['pins']['base']
    require(base in ('repository', 'decomp'), 'pin_base', str(base))
    pins = {(('decomp/' if base == 'decomp' else '') + k): v for k, v in raw.items()}
    require(pins and verifier in pins, 'verifier_pin', verifier)
    for name, digest in pins.items():
        require(isinstance(digest, str) and re.fullmatch('[0-9a-f]{64}', digest), 'invalid_hash', name)
        require(sha(safe(root, name)) == digest, 'pin_mismatch', name)
    sources = source_paths(root, recipe, pins)
    discovered = inventory if inventory is not None else isolated(root, 'inventory', verifier)['files']
    missing = sorted(set(discovered) - set(pins))
    require(not missing, 'missing_helper_pins', ', '.join(missing))
    require(all(pins[name] == digest for name, digest in discovered.items()),
            'helper_pin_mismatch', 'Loaded helpers differ from pinned bytes')
    route = recipe['checkpoint']
    require(route in ROUTES, 'unsupported_checkpoint', str(route))
    accepted = isolated(root, 'pin-contract', verifier, route)['pin_manifest']
    require(accepted['manifest'] == pin_path and accepted['sha256'] == sha(root / pin_path),
            'checkpoint_pin_contract', 'Selected checkpoint uses another pin manifest')
    # Recheck every observed input after import and checkpoint loading.
    require(all(sha(safe(root, name)) == digest for name, digest in pins.items()),
            'inputs_changed', 'Pinned inputs changed during preflight')
    return dict(passed=True, sources=sources, pinned_inputs=len(pins), loaded_helpers=len(discovered),
                pin_manifest=accepted, checkpoint=route, compiler_invocations=0, source_credit=0,
                scope='Declared carrier paths, loaded helper pins and checkpoint pin contract only')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=('check', 'inventory', 'pin-contract'))
    parser.add_argument('--repo', type=Path, default=ROOT)
    parser.add_argument('--recipe')
    parser.add_argument('--verifier')
    parser.add_argument('--route', choices=sorted(ROUTES))
    parser.add_argument('--format', choices=('text', 'json'), default='text')
    args = parser.parse_args()
    started = time.perf_counter()
    try:
        root = args.repo.resolve()
        if args.action == 'inventory':
            require(bool(args.verifier), 'verifier_required', 'Supply --verifier')
            path = safe(root, args.verifier)
            sys.addaudithook(no_processes)
            module = load(path, '_preparation_verifier')
            result = dict(passed=True, files=helper_inventory(root, module), compiler_invocations=0)
        elif args.action == 'pin-contract':
            require(bool(args.verifier), 'verifier_required', 'Supply --verifier')
            result = dict(passed=True, pin_manifest=checkpoint_contract(root, args.verifier, args.route),
                          compiler_invocations=0)
        else:
            require(bool(args.recipe), 'recipe_required', 'Supply --recipe')
            result = check(root, read(safe(root, args.recipe)))
    except (ValueError, OSError, KeyError, TypeError, subprocess.TimeoutExpired) as error:
        result = dict(passed=False, code=getattr(error, 'code', 'invalid_preparation'),
                      detail=getattr(error, 'detail', str(error)), compiler_invocations=0, source_credit=0)
    result['seconds'] = time.perf_counter() - started
    if args.action != 'check' or args.format == 'json':
        print(json.dumps(result, indent=2))
    elif result['passed']:
        print(f"READY: {len(result['sources'])} sources, {result['loaded_helpers']} loaded helpers, "
              f"{result['pinned_inputs']} pins; {result['checkpoint']} pin contract; "
              f"0 compilations; {result['seconds']:.3f}s")
    else:
        detail = result['detail']
        if len(detail) > 240:
            detail = detail[:240] + '... (use --format json for details)'
        print('REFUSED [' + result['code'] + ']: ' + detail)
    return 0 if result['passed'] else 2


if __name__ == '__main__':
    raise SystemExit(main())
