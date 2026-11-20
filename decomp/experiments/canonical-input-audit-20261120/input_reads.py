"""Read current inputs on each visit and reuse only content-derived parsing."""
from collections import OrderedDict
from functools import lru_cache
from hashlib import sha256
from inspect import unwrap
import json
import os
from pathlib import Path
import re

IGNORED = {'build','__pycache__','.git','.local'}
SOURCE_TYPES = {'.pas','.dpr','.inc'}
DIRECTIVES = tuple(re.compile(p,re.I) for p in (
    r"\bin\s+'([^']+)'",
    r'\{\$\s*(?:I|INCLUDE|R|RESOURCE|L|LINK)\s+([^}]+)\}',
    r'\(\*\$\s*(?:I|INCLUDE|R|RESOURCE|L|LINK)\s+(.*?)\*\)',
))


class SourceReads:
    def __init__(self, inputs):
        self.inputs = inputs
        self.memo = OrderedDict()
        self.basename = lru_cache(maxsize=4096)(lambda name: Path(name).name.lower())

    def walk(self, folder):
        folder = folder.resolve()
        if not folder.is_dir():
            raise self.inputs.Unsupported('Missing input directory: '+str(folder))
        for base,dirs,files in os.walk(folder,followlinks=False):
            parent = Path(base)
            dirs[:] = sorted(d for d in dirs if d not in IGNORED)
            for name in dirs:
                path = parent/name
                if path.is_symlink() or path.resolve()!=path.absolute():
                    raise self.inputs.Unsupported('Linked input directory')
            for name in sorted(files):
                path = parent/name
                if path.is_symlink():
                    raise self.inputs.Unsupported('Symlink input: '+str(path))
                yield path.relative_to(folder),path.read_bytes()

    def directives(self, digest, raw):
        if digest in self.memo:
            self.memo.move_to_end(digest)
            return self.memo[digest]
        text = raw.decode('utf8',errors='replace').replace('\r\n','\n').replace('\r','\n')
        values = tuple(v for pattern in DIRECTIVES for v in pattern.findall(text))
        self.memo[digest] = values
        if len(self.memo)>2048:
            self.memo.popitem(last=False)
        return values

    def __call__(self, project, settings):
        resolve = self.inputs.resolve
        project = Path(project).resolve()
        src = resolve(project,settings.get('source_directory','pascal'))
        roots = {src}
        roots.update(resolve(project,x) for x in settings.get('unit_directories',[]))
        roots.update(resolve(project,x['path']).parent for x in settings.get('sources',[]))
        source,visited,referenced = {},set(),set()
        generated = {(src/settings.get('entry_point','Cossacks.dpr')).with_suffix('.drc')}
        while roots-visited:
            folder = min(roots-visited)
            visited.add(folder)
            if not folder.is_relative_to(project):
                raise self.inputs.Unsupported('External compiler source root')
            for rel,raw in self.walk(folder):
                path = folder/rel
                digest = self.inputs.SHA(raw)
                source[path.relative_to(project).as_posix()] = digest
                suffix = path.suffix.lower()
                if suffix=='.pas':
                    generated.add(path.with_suffix('.dcu'))
                elif suffix=='.dpr':
                    generated.add(path.with_suffix('.drc'))
                if suffix not in SOURCE_TYPES:
                    continue
                for value in self.directives(digest,raw):
                    value = value.strip().strip("'\"").replace('\\','/')
                    if value in ('+','-'):
                        continue
                    value = value.replace('*',path.stem)
                    candidates = [(path.parent/value).resolve(),*((root/value).resolve() for root in roots)]
                    existing = [p for p in candidates if p.is_relative_to(project) and p.is_file()]
                    if not existing:
                        raise self.inputs.Unsupported('Uninventoried include/resource '+value)
                    roots.update(p.parent for p in existing)
                    referenced.update(existing)
        names = {p.name.lower() for p in generated}
        pinned = [resolve(project,q['path']) for q in settings.get('sources',[])]
        pinned.extend(resolve(project,q['path']) for q in settings.get('libraries',[])+settings.get('compiler_support',[])
                      if self.basename(q['path']) in names)
        if any(p in generated for p in pinned) or referenced & generated:
            raise self.inputs.Unsupported('Declared input overlaps a compiler output')
        return {p:h for p,h in source.items() if project/p not in generated},generated


class ManifestReads:
    """Single parsed value for the two read-only consumers in one backend build."""
    def __init__(self):
        self.entry = None
        self.reads = 0
        self.parses = 0

    def loads(self, raw):
        self.reads += 1
        key = sha256(raw).digest()
        if self.entry is None or self.entry[0]!=key:
            self.entry = key,json.loads(raw)
            self.parses += 1
        return self.entry[1]


class ProjectAudit:
    """Bind the unmodified backend audit to the current manifest reader."""
    def __init__(self, backend, parser):
        self.run = backend.clone(unwrap(backend.project_inputs),dict(vars(backend),json=parser))

    def __call__(self, project, nasm, context):
        return self.run(project,nasm,context)


def scoped_builder(backend, build):
    def run(*args,**kwargs):
        parser = ManifestReads()
        inputs = ProjectAudit(backend,parser)
        scoped = backend.clone(build,dict(vars(backend),json=parser,project_inputs=inputs))
        return scoped(*args,**kwargs)
    return run
