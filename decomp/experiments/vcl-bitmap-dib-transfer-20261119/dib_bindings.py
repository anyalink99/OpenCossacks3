"""Verify scanline resource ownership and the resource stream's Delphi class."""
import re

from address_link import relocation_types, resource_string_identity
from trial import require, v


CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'


def bindings(compiled, native, mapped):
    module, = mapped[2, 'sysinit.hinstance']
    expected, = re.findall(r"^\s*SScanLine\s*=\s*'([^']+)';", CONSTS.read_text(encoding='latin1'), re.M)
    references = []
    for image, cell, instance in ((compiled, 0x416814, module), (native, 0x8FC91C, 0x8FD668)):
        require(relocation_types(image).get(cell) == 3, 'Scanline resource cell must relocate')
        descriptor = v.s.ptr(image, cell)
        owner, texts = resource_string_identity(image, descriptor)
        require(owner == instance and texts == {0: expected}, 'Graphics scanline resource differs')
        references.append(dict(cell=cell, descriptor=descriptor, owner=owner, texts=texts))
    yield 0x416814, 0x8FC91C, dict(kind='Exact SScanLine resource string descriptor', references=references)

    c_vmt, n_vmt = v.s.class_identity(compiled, native, 'TResourceStream')
    c_cell, n_cell = c_vmt - 76, n_vmt - 76
    evidence = v.scene.class_cell(compiled, c_cell, native, n_cell)
    require(evidence and evidence['compiled_class']['instance_size'] == evidence['native_class']['instance_size'],
            'Resource stream constructor class differs')
    yield c_cell, n_cell, dict(kind='TResourceStream class identity', evidence=evidence)
