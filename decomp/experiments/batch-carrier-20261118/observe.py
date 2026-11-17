"""Delphi 7 layout observations before assertions; never grants source credit."""
from contextlib import contextmanager
import hashlib
import json
import time


def require(ok, message):
    if not ok:
        raise ValueError(message)


def inspect_image(pe, selections, vmts, image_bytes):
    def raw(at, size):
        value = image_bytes(pe, at, size)
        require(len(value) == size, 'Truncated metadata')
        return value
    def number(at, size=4, signed=False):
        return int.from_bytes(raw(at, size), 'little', signed=signed)
    def short(at):
        size = number(at, 1)
        return raw(at+1, size).decode('ascii'), at+1+size
    result = []
    for selection in selections:
        name = selection['class']
        candidates = vmts(pe, name)
        require(len(candidates) == 1, 'Ambiguous or missing VMT: ' + name)
        vmt = candidates[0]
        require(number(vmt-76) == vmt, 'VMT self-pointer differs')
        observed_name, _ = short(number(vmt-44))
        require(observed_name == name, 'Class name metadata differs')
        row = dict(class_name=name, vmt=vmt, instance_size=number(vmt-40),
                   properties=[], dynamic_methods=[], virtual_slots=[])
        table = number(vmt-48)
        if table:
            count = number(table, 2)
            require(count <= 4096, 'Unbounded dynamic method table')
            for i in range(count):
                row['dynamic_methods'].append(dict(index=number(table+2+2*i,2,True),
                    target=number(table+2+2*count+4*i)))
        for offset in selection.get('virtual_offsets', []):
            require(isinstance(offset, int) and 0 <= offset <= 4096 and offset % 4 == 0,
                    'Invalid virtual-slot offset')
            row['virtual_slots'].append(dict(offset=offset, target=number(vmt+offset)))
        if selection.get('properties'):
            ti = number(vmt-60)
            require(ti and number(ti,1) == 7, 'Missing tkClass property metadata')
            _, at = short(ti+1)
            require(number(at) == vmt, 'Property metadata belongs to another class')
            _, at = short(at+10)
            count = number(at,2);at += 2
            require(count <= 4096, 'Unbounded property table')
            for _ in range(count):
                prop, end = short(at+26)
                typ = number(number(at))
                kind = number(typ,1)
                typename, _ = short(typ+1)
                getter = number(at+4)
                field = getter & 0xFFFFFF if getter & 0xFF000000 == 0xFF000000 else None
                row['properties'].append(dict(name=prop,type_name=typename,kind=kind,
                    getter=getter,field_offset=field,
                    method_pointer_width=8 if kind == 8 else None))
                at = end
        result.append(row)
    return result


class CompileObserver:
    """One fresh call, same object, inspection before proof, no cached carrier."""
    def __init__(self, compiler, inspect, fingerprint):
        self.compiler, self.inspect, self.fingerprint = compiler, inspect, fingerprint
        self.calls = 0
        self.compile_seconds = None

    def __call__(self, project, settings):
        require(self.calls == 0, 'Second compiler invocation refused')
        self.calls += 1
        before = self.fingerprint()
        copied = lambda: {p.relative_to(project).as_posix():hashlib.sha256(p.read_bytes()).hexdigest()
                          for p in project.rglob('*') if p.is_file() and p.suffix.lower() in ('.pas','.dpr')}
        source_before = copied()
        settings_before = json.dumps(settings, sort_keys=True)
        start = time.perf_counter()
        carrier = self.compiler(project, settings)
        self.compile_seconds = time.perf_counter()-start
        identity = hashlib.sha256(bytes(carrier.__data__)).hexdigest()
        require(self.fingerprint() == before, 'Inputs changed during compilation')
        require(copied() == source_before, 'Copied sources changed during compilation')
        require(json.dumps(settings, sort_keys=True) == settings_before, 'Compiler settings changed')
        self.inspect(carrier, project, settings)
        require(hashlib.sha256(bytes(carrier.__data__)).hexdigest() == identity,
                'Inspection modified carrier bytes')
        require(self.fingerprint() == before, 'Inputs changed during inspection')
        require(copied() == source_before, 'Copied sources changed during inspection')
        return carrier


@contextmanager
def observe(owner, inspect, fingerprint):
    original = owner.compile_carrier
    observer = CompileObserver(original, inspect, fingerprint)
    owner.compile_carrier = observer
    try:
        yield observer
        require(observer.calls == 1, 'No fresh compiler invocation')
    finally:
        owner.compile_carrier = original
