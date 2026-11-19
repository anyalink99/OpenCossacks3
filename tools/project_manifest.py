"""Lossless, hash-checked storage for the recovered project's legacy manifest.

The bundle is authoritative in Git. project.json is a generated compatibility
file for immutable historical builders. Never overwrite an edited compatibility
file implicitly: pack it explicitly or move it aside first.
"""
import argparse
import copy
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import subprocess
import tempfile

INDEX = 'project-manifest.json'
DIRECTORY = 'project-manifest'
LEGACY = 'project.json'
FORMAT = 'cossacks-project-manifest-v1'
LIMIT = 10 * 1024 * 1024
SHARED = ('libraries', 'compiler_support')


def require(condition, message):
    if not condition:
        raise ValueError(message)


def encode(value):
    return (json.dumps(value, ensure_ascii=True, sort_keys=True, indent=2,
                       allow_nan=False) + '\n').encode('utf-8')


def canonical(value):
    return json.dumps(value, ensure_ascii=True, sort_keys=True,
                      separators=(',', ':'), allow_nan=False).encode('utf-8')


def sha(data):
    return hashlib.sha256(data).hexdigest()


def parse(data):
    def pairs(items):
        result = {}
        for key, value in items:
            require(key not in result, 'Duplicate JSON key: ' + key)
            result[key] = value
        return result
    def constant(value):
        raise ValueError('Non-finite JSON value: ' + value)
    return json.loads(data, object_pairs_hook=pairs, parse_constant=constant)


def safe_path(project, name):
    rel = PurePosixPath(name)
    require(isinstance(name, str) and '\\' not in name and ':' not in name
            and not rel.is_absolute() and '..' not in rel.parts
            and rel.as_posix() == name, 'Unsafe manifest path: ' + str(name))
    path = project / name
    for part in [project, *[project.joinpath(*rel.parts[:n]) for n in range(1, len(rel.parts) + 1)]]:
        if part.exists() or part.is_symlink():
            require(not part.is_symlink() and not (getattr(part.lstat(), 'st_file_attributes', 0) & 0x400),
                    'Linked manifest path: ' + str(part))
    return path


def unpack(read):
    """Resolve only explicitly declared references; all proof objects stay opaque."""
    return _unpack(read, only_pascal=False)


def pascal_parts(project):
    """Read the compiler layer and its shared lists; the caller attests it against the monolith."""
    return _unpack(lambda name: safe_path(project, name).read_bytes(), only_pascal=True)


def _unpack(read, only_pascal):
    index_bytes = read(INDEX)
    require(len(index_bytes) <= LIMIT, 'Manifest index exceeds size budget')
    index = parse(index_bytes)
    require(set(index) == {'format', 'base', 'pascal', 'pascal_layers', 'expanded_sha256'},
            'Unexpected manifest index fields')
    require(index['format'] == FORMAT, 'Unsupported manifest bundle')
    used = {INDEX: index_bytes}

    def resolve(ref):
        require(isinstance(ref, dict) and set(ref) == {'path', 'sha256'}, 'Invalid manifest reference')
        name = ref['path']
        require(isinstance(name, str) and re.fullmatch(r'project-manifest/(?:layers|shared)/[a-zA-Z0-9_.-]+\.json|project-manifest/base\.json', name),
                'Unsafe manifest reference: ' + str(name))
        require(isinstance(ref['sha256'], str) and re.fullmatch('[0-9a-f]{64}', ref['sha256']),
                'Invalid manifest reference hash')
        data = used[name] if name in used else read(name)
        require(len(data) <= LIMIT, 'Manifest part exceeds size budget: ' + name)
        require(sha(data) == ref['sha256'], 'Manifest part hash mismatch: ' + name)
        used[name] = data
        return parse(data)

    def layer(ref):
        value = resolve(ref)
        require(isinstance(value, dict), 'Invalid Pascal layer')
        for field in SHARED:
            if field in value:
                value[field] = resolve(value[field])
                require(isinstance(value[field], list), 'Invalid shared ' + field)
        return value

    if only_pascal:
        require(isinstance(index['expanded_sha256'], str) and re.fullmatch('[0-9a-f]{64}', index['expanded_sha256']),
                'Invalid expanded manifest hash')
        return layer(index['pascal']), index['expanded_sha256']

    result = resolve(index['base'])
    require(isinstance(result, dict) and not {'pascal', 'pascal_layers'} & result.keys(), 'Invalid manifest base')
    require(isinstance(index['pascal_layers'], list), 'Invalid layer list')
    result['pascal'] = layer(index['pascal'])
    result['pascal_layers'] = [layer(ref) for ref in index['pascal_layers']]
    require(sha(canonical(result)) == index['expanded_sha256'], 'Expanded manifest digest mismatch')
    return result, used


def load(project):
    project = Path(project)
    return unpack(lambda name: safe_path(project, name).read_bytes())[0]


def load_git(root, ref):
    """Read the exact selected Git tree, including pre-migration monoliths."""
    def read(name):
        return subprocess.run(['git', 'show', ref + ':decomp/recovered/' + name],
                              cwd=root, check=True, capture_output=True).stdout
    exists = subprocess.run(['git', 'cat-file', '-e', ref + ':decomp/recovered/' + INDEX],
                            cwd=root, capture_output=True).returncode == 0
    if not exists:
        return parse(read(LEGACY))
    require('\n' not in ref and '\r' not in ref, 'Invalid Git revision')
    process = subprocess.Popen(['git', 'cat-file', '--batch'], cwd=root,
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    def batch(name):
        process.stdin.write((ref + ':decomp/recovered/' + name + '\n').encode())
        process.stdin.flush()
        header = process.stdout.readline().split()
        require(len(header) == 3 and header[1] == b'blob', 'Missing Git manifest part: ' + name)
        size = int(header[2])
        require(size <= LIMIT, 'Git manifest part exceeds size budget: ' + name)
        data = process.stdout.read(size)
        require(len(data) == size and process.stdout.read(1) == b'\n', 'Truncated Git manifest part')
        return data
    try:
        return unpack(batch)[0]
    finally:
        process.stdin.close()
        process.stdout.close()
        process.stderr.close()
        process.wait()


def atomic_write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, temporary = tempfile.mkstemp(prefix=path.name + '.', suffix='.tmp', dir=path.parent)
    try:
        with os.fdopen(fd, 'wb') as stream:
            stream.write(data)
        os.replace(temporary, path)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


def pack(project):
    project = Path(project).resolve()
    value = parse(safe_path(project, LEGACY).read_bytes())
    require(isinstance(value, dict) and isinstance(value.get('pascal'), dict)
            and isinstance(value.get('pascal_layers'), list), 'Not a recovered project manifest')
    files = {}

    def add(name, item):
        data = encode(item)
        require(len(data) <= LIMIT, 'Manifest part exceeds 10 MiB; split the oversized layer: ' + name)
        require(name not in files or files[name] == data, 'Manifest filename collision: ' + name)
        files[name] = data
        return {'path': name, 'sha256': sha(data)}

    def layer(item, name):
        result = copy.deepcopy(item)
        for field in SHARED:
            if field in result:
                data = encode(result[field])
                result[field] = add(DIRECTORY + '/shared/' + field + '-' + sha(data) + '.json', result[field])
        return add(DIRECTORY + '/layers/' + name + '.json', result)

    base = {k: v for k, v in value.items() if k not in {'pascal', 'pascal_layers'}}
    refs = []
    for n, item in enumerate(value['pascal_layers']):
        name = re.sub('[^a-zA-Z0-9_.-]', '_', item.get('source_directory', 'layer'))
        refs.append(layer(item, f'{n:04d}-{name}'))
    index = dict(format=FORMAT, base=add(DIRECTORY + '/base.json', base),
                 pascal=layer(value['pascal'], 'base-pascal'), pascal_layers=refs,
                 expanded_sha256=sha(canonical(value)))
    files[INDEX] = encode(index)
    require(len(files[INDEX]) <= LIMIT, 'Manifest index exceeds size budget')
    expanded, _ = unpack(files.__getitem__)
    require(canonical(expanded) == canonical(value), 'Lossless packing failed')
    # Index is committed last; interrupted writes fail closed on hash mismatch.
    previous = set()
    if (project / INDEX).exists():
        _, old_files = unpack(lambda name: safe_path(project, name).read_bytes())
        previous = set(old_files)
    for name, data in files.items():
        target = safe_path(project, name)
        if not target.exists() or target.read_bytes() != data:
            atomic_write(target, data)
    # Only obsolete parts explicitly owned by the previous checked bundle.
    for name in previous - files.keys():
        safe_path(project, name).unlink()
    ensure(project)
    return {'parts': len(files), 'total_bytes': sum(map(len, files.values())),
            'largest_bytes': max(map(len, files.values())),
            'expanded_sha256': index['expanded_sha256']}


def ensure(project):
    """Materialize a fresh checkout, or refresh an unedited generated manifest."""
    project = Path(project).resolve()
    if not (project / INDEX).exists():
        return  # Historical monolithic checkout / standalone experiment.
    value, files = unpack(lambda name: safe_path(project, name).read_bytes())
    # unpack already verified the expanded canonical digest against these exact bytes.
    expected = parse(files[INDEX])['expanded_sha256']
    target = safe_path(project, LEGACY)
    receipt = safe_path(project, '.local/project-manifest-generated.json')
    if target.exists():
        current = target.read_bytes()
        if sha(canonical(parse(current))) == expected:
            # Preserve equivalent formatting; most guarded runs take this path.
            atomic_write(receipt, encode({'sha256': sha(current)}))
            return
        previous = parse(receipt.read_bytes()) if receipt.exists() else {}
        require(sha(current) == previous.get('sha256'),
                'project.json contains local edits; run tools/project_manifest.py pack or preserve it before refresh')
    data = encode(value)
    atomic_write(target, data)
    atomic_write(receipt, encode({'sha256': sha(data)}))


def check(project):
    project = Path(project).resolve()
    value, files = unpack(lambda name: safe_path(project, name).read_bytes())
    require(canonical(parse(safe_path(project, LEGACY).read_bytes())) == canonical(value),
            'Generated project.json differs; pack local edits before validation')
    actual = {p.relative_to(project).as_posix() for p in (project / DIRECTORY).rglob('*') if p.is_file()}
    require(actual == set(files) - {INDEX}, 'Unreferenced/missing manifest parts')
    return {'passed': True, 'parts': len(files), 'largest_bytes': max(map(len, files.values())),
            'expanded_sha256': sha(canonical(value))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['pack', 'materialize', 'check'])
    parser.add_argument('--project', type=Path, default=Path(__file__).resolve().parents[1] / 'decomp/recovered')
    args = parser.parse_args()
    if args.action == 'pack':
        result = pack(args.project)
    else:
        if args.action == 'materialize':
            ensure(args.project)
        result = check(args.project)
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
