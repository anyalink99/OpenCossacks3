"""Bind the TNT Window and Control ATOM registration chain."""
from pathlib import Path

from address_link import relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REGISTRATION = BASE / 'tnt-unicode-registration-20261119'
REG = v.load('_atom_registration', REGISTRATION / 'registration.py')
RTL = BASE / 'rtl-core-20261116/proof.json'
TNT = BASE / 'unicode-ui-20261116b/proof.json'
SYSUTILS = v.D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas'
INPUTS = (Path(__file__).resolve(), RTL, TNT, SYSUTILS, REGISTRATION / 'registration.py',
          REGISTRATION / 'proof.json', *REG.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = REG.SOURCE.read_text(encoding='latin1')
    require(all(text in source for text in (
        'Format{TNT-ALLOW Format}(\'Delphi%.8X\',[GetCurrentProcessID])',
        'Format{TNT-ALLOW Format}(\'ControlOfs%.8X%.8X\', [Controls_HInstance, GetCurrentThreadID])',
        'Controls_HInstance := FindClassHInstance(TWinControl);',
        'WindowAtom := WinCheckH(GlobalAddAtom(PAnsiChar(WindowAtomString)));',
        'ControlAtom := WinCheckH(GlobalAddAtom(PAnsiChar(ControlAtomString)));',
    )), 'TNT atom producer source changed')

    init, = mapped[1, 'tntcontrols.initcontrols']
    wrapper, = mapped[1, 'tntcontrols.initatomstrings']
    worker, = mapped[1, 'tntcontrols.initatomstrings_d6_d7_d9']
    for image, root, small, large in ((compiled, init, wrapper, worker),
                                      (native, 0x8E43CC, 0x8E43C4, 0x8E42DC)):
        require(REG.direct_call(image, root) == small and REG.direct_call(image, small) == large,
                'ATOM initialization calls a different Delphi conditional')
    yield wrapper, 0x8E43C4, dict(kind='Direct typed initializer call from InitControls')
    yield worker, 0x8E42DC, dict(kind='Delphi 7 InitAtomStrings wrapper calls its conditional implementation')

    cv, nv = v.s.class_identity(compiled, native, 'TWinControl')
    clazz = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(clazz and nv - 76 == 0x487898, 'ATOM module lookup uses a different window class')
    yield cv - 76, nv - 76, clazz

    for name, va, producer, consumer, atom_va, atom_offset in (
        ('Window', 0x905CCC, 0x4C, 0x06, 0x905CC6, 0x1F),
        ('Control', 0x905CD0, 0x82, 0x24, 0x905CC8, 0x3D),
    ):
        atom, = mapped[2, 'tntcontrols.' + name.casefold() + 'atom']
        var, = mapped[2, 'tntcontrols.' + name.casefold() + 'atomstring']
        evidence = []
        for image, word, start, cell, atom_cell in ((compiled, worker, init, var, atom),
                                                     (native, 0x8E42DC, 0x8E43CC, va, atom_va)):
            relocations = relocation_types(image)
            require(all(relocations.get(site) == 3 for site in (word + producer, start + consumer, start + atom_offset)),
                    'ATOM storage lacks relocation evidence')
            require(v.s.ptr(image, word + producer) == v.s.ptr(image, start + consumer) == cell and
                    v.s.ptr(image, start + atom_offset) == atom_cell and
                    v.image_bytes(image, start + atom_offset - 2, 2) == b'\x66\xA3' and
                    import_thunks(image)(REG.direct_call(image, start + atom_offset - 15)) ==
                    (b'kernel32.dll', b'GlobalAddAtomA'), 'ATOM name and registration storage are not paired')
            evidence.append(dict(producer=word + producer, consumer=start + consumer, atom=start + atom_offset))
        yield var, va, dict(kind='Declared TNT writable AnsiString produced and consumed by atom registration',
                            name=name + 'AtomString', evidence=evidence)
        yield atom, atom_va, dict(kind='16-bit ATOM result of GlobalAddAtomA', name=name + 'Atom', evidence=evidence)

    fmt = 0x409728
    overloads = mapped[1, 'sysutils.format']
    known, = [row for row in read(RTL)['functions'] if row['va'] == 0x40DDF8]
    left, cf = REG.code_fields(compiled, fmt, 19)
    right, nf = REG.code_fields(native, 0x40DDF8, 19)
    require(overloads == {fmt} and mapped[1, 'sysutils.fmtstr'] == {cf[0xB].target} and
            nf[0xB].target == known['patches'][0]['native_target'] and known['size'] == 19 and
            left == right and v.sha(right) == known['native_sha256'] and
            'function Format(const Format: string; const Args: array of const): string;' in
            SYSUTILS.read_text(encoding='latin1'), 'Two-argument SysUtils.Format wrapper changed')
    patches = v.prove_body(left, fmt, compiled, right, 0x40DDF8, native, {cf[0xB].target: nf[0xB].target})
    yield fmt, 0x40DDF8, dict(kind='Prior accepted two-argument SysUtils.Format wrapper', patches=patches,
                            sha256=known['native_sha256'])

    check, = mapped[1, 'tntsysutils.wincheckh']
    known, = [row for row in read(TNT)['functions'] if row['va'] == 0x8E5674]
    left, cf = REG.code_fields(compiled, check, 16)
    right, nf = REG.code_fields(native, 0x8E5674, 16)
    require(known['size'] == 16 and v.sha(right) == known['native_sha256'] and
            cf[8].target in mapped[1, 'sysutils.raiselastoserror'] and
            nf[8].target in idr['sysutils.raiselastoserror'], 'Accepted WinCheckH exception path changed')
    patches = v.prove_body(left, check, compiled, right, 0x8E5674, native, {cf[8].target: nf[8].target})
    yield check, 0x8E5674, dict(kind='Prior accepted WinCheckH null handle guard', patches=patches,
                              sha256=known['native_sha256'])
