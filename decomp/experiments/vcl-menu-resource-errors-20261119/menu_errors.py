"""Identify the Delphi resources used by menu index and ownership checks."""
import re
from pathlib import Path

from address_link import relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
INPUTS = Path(__file__).resolve(), CONSTS
NATIVE_HINSTANCE = 0x8FD668


def bindings(compiled, native, mapped, idr, map_text, pairs):
    images = compiled, native
    relocs = tuple(relocation_types(image) for image in images)
    hinstance, = mapped[2, 'sysinit.hinstance']
    consts = CONSTS.read_text(encoding='latin1')
    for row in read(HERE / 'forecast.json')['bodies']:
        name = row['resource']
        source = (v.D / 'recovered' / row['source_path']).read_text(encoding='latin1')
        declaration = row['declaration']
        require(source.count(declaration) == 1, 'Ambiguous menu declaration: ' + declaration)
        implementation = source.split(declaration, 1)[1].split('\nend;', 1)[0]
        require(f'Error(@{name})' in implementation, 'Wrong Pascal resource reference: ' + name)
        literal, = re.findall(r"^\s*" + name + r"\s*=\s*'((?:''|[^'])*)';", consts, re.M)
        expected = literal.replace("''", "'")
        ca, = mapped[1, row['symbol'].casefold()]
        evidence = []
        for image, at, owner, relocation in zip(images, (ca, row['va']), (hinstance, NATIVE_HINSTANCE), relocs):
            operand = at + row['resource_operand']
            require(v.image_bytes(image, operand - 1, 1) == b'\xA1' and
                    v.image_bytes(image, operand + 4, 1) == b'\xE8' and relocation.get(operand) == 3,
                    'Menu error operand is not a relocated MOV before the error call')
            cell = v.s.ptr(image, operand)
            require(relocation.get(cell) == 3, 'Menu resource cell lacks HIGHLOW relocation')
            descriptor = v.s.ptr(image, cell)
            actual_owner, texts = resource_string_identity(image, descriptor)
            require(actual_owner == owner and texts == {0: expected}, 'Menu error descriptor differs: ' + name)
            evidence.append(dict(cell=cell, descriptor=descriptor, owner=owner, text=expected))
        require(evidence[1]['cell'] == row['native_resource_cell'], 'Native menu resource reference moved')
        yield evidence[0]['cell'], evidence[1]['cell'], dict(
            kind='Complete Delphi menu resource string and module ownership', name=name, evidence=evidence)
