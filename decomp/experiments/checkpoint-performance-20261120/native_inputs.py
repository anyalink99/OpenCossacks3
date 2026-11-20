"""Memoize NASM directive parsing while hashing current input bytes on every pass."""

from pathlib import Path
import os
import re


DIRECTIVE = re.compile(r'\bincbin\b|%include', re.I)
INCLUDE = re.compile(r'(?:\bincbin|%include)\s+[\"\x27]([^\"\x27]+)[\"\x27]', re.I)


class AssemblyReads:
    def __init__(self, inputs):
        self.inputs = inputs
        self.parsed = {}

    def includes(self, data):
        text = data.decode('utf8')
        if '%!' in text:
            raise self.inputs.Unsupported('Environment-dependent NASM preprocessing')
        paths = []
        for line in text.splitlines():
            if DIRECTIVE.search(line):
                match = INCLUDE.search(line)
                if not match:
                    raise self.inputs.Unsupported('Dynamic assembler include')
                paths.append(match[1])
        return tuple(paths)

    def __call__(self, nasm, source):
        if os.environ.get('NASMENV', '').strip():
            raise self.inputs.Unsupported('Unmodelled NASM environment options')
        nasm, source = Path(nasm).resolve(), Path(source).resolve()
        files = {}
        pending = [source]
        while pending:
            path = pending.pop()
            if str(path) in files:
                continue
            if path.is_symlink():
                raise self.inputs.Unsupported('Symlink assembler input')
            data = path.read_bytes()
            digest = files[str(path)] = self.inputs.SHA(data)
            if path.suffix.lower() in ('.asm', '.inc'):
                # Includes are relative to the top-level source directory in NASM.
                if digest not in self.parsed:
                    self.parsed[digest] = self.includes(data)
                pending.extend((source.parent / name).resolve() for name in self.parsed[digest])
        return dict(nasm_sha256=self.inputs.SHA(nasm.read_bytes()), nasm=str(nasm),
                    source=str(source), inputs=files)
