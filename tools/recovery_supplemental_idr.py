"""Content-verified supplemental IDR maps shared by witnesses on one carrier."""
from collections import ChainMap
import hashlib
import io
import locale
import re
import subprocess


SYMBOL = re.compile(r'^\s*0001:[\da-f]+\s+(\S+)_([\da-f]{8})\s*$', re.I | re.M)


class GitMapReader:
    """Read blobs through one read-only Git subprocess per queue."""
    def __init__(self,root,resources,revision='HEAD'):
        if revision != 'HEAD' and not re.fullmatch(r'[0-9a-f]{40}', revision):
            raise ValueError('Expected an immutable Git revision')
        self.root,self.resources = root,resources
        self.revision = revision
        self.process = None

    def __call__(self,path):
        if self.process is None:
            self.process = self.resources.enter_context(subprocess.Popen(
                ['git','cat-file','--batch'],cwd=self.root,stdin=subprocess.PIPE,stdout=subprocess.PIPE))
        p = self.process
        rel = path.relative_to(self.root).as_posix()
        if '\n' in rel or '\r' in rel:
            raise ValueError('Invalid Git blob path')
        p.stdin.write((self.revision+':'+rel+'\n').encode('utf-8'))
        p.stdin.flush()
        header = p.stdout.readline().split()
        if len(header)!=3:
            raise ValueError('Unavailable Git map '+rel)
        size = int(header[2])
        raw = p.stdout.read(size)
        if len(raw)!=size or p.stdout.read(1)!=b'\n':
            raise ValueError('Truncated Git map '+rel)
        if header[1]!=b'blob':
            raise ValueError('Unavailable Git map '+rel)
        return raw


class IDRView(ChainMap):
    def __init__(self,changes,base,empty_missing):
        super().__init__(changes,base)
        self.empty_missing = empty_missing

    def __getitem__(self,key):
        changes,base = self.maps
        if key in changes:
            return changes[key]
        if key in base:
            return base[key]
        if self.empty_missing:
            return changes.setdefault(key,set())
        raise KeyError(key)


def parse_map(raw, encoding):
    if encoding == 'menu':
        with io.TextIOWrapper(io.BytesIO(raw), encoding=locale.getpreferredencoding(False)) as stream:
            text = stream.read()
    else:
        text = raw.decode('latin1')
    return tuple((m[1].casefold(), int(m[2],16)) for m in SYMBOL.finditer(text))


class SupplementalMaps:
    def __init__(self, base):
        self.base = base
        self.parsed = {}
        self.last_key = None
        self.last_view = None

    def lookup(self, experiments, files, *, git_fallback=False, read_git=None):
        keys = []
        for name,pin in files:
            path = experiments/name
            raw = path.read_bytes()
            if hashlib.sha256(raw).hexdigest()!=pin:
                if not git_fallback:
                    raise ValueError('Supplemental IDR changed')
                root = experiments.parents[1]
                raw = (read_git(path) if read_git else
                       subprocess.check_output(['git','show','HEAD:'+path.relative_to(root).as_posix()],cwd=root))
                if hashlib.sha256(raw).hexdigest()!=pin:
                    raise ValueError('Unverified IDR '+name)
            # Locale text and Latin-1 have identical symbol matches on these ASCII maps
            # with LF/CRLF. Preserve the original text/newline rules for other bytes.
            encoding = 'latin1'
            if not git_fallback and (not raw.isascii() or b'\r' in raw.replace(b'\r\n',b'')):
                encoding = 'menu'
            key = pin,encoding
            if key not in self.parsed:
                self.parsed[key] = parse_map(raw,encoding)
            if key not in keys:
                keys.append(key)
        signature = tuple(keys),git_fallback
        if signature != self.last_key:
            changed = {}
            for key in keys:
                for name,at in self.parsed[key]:
                    if name in changed:
                        changed[name].add(at)
                    elif at not in self.base.get(name,()):
                        changed[name] = set(self.base.get(name,()))
                        changed[name].add(at)
            # Archived providers read sets. Keep missing queue names local to this
            # lookup, and retain KeyError for a missing strict menu dependency.
            self.last_view = IDRView(changed,self.base,git_fallback)
            self.last_key = signature
        return self.last_view


def maps_for(carrier):
    if not hasattr(carrier,'supplemental_maps'):
        carrier.supplemental_maps = SupplementalMaps(carrier.idr)
    return carrier.supplemental_maps
