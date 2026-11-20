"""Bind the VCL help manager singleton and clipboard open error path."""
from pathlib import Path
import re
from uuid import UUID

from address_link import relocation_types, resource_string_identity
from trial import require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
DRAW_PATH = BASE / 'vcl-menu-drawing-dispatch-20261119/menu_drawing.py'
DRAW = v.load('_help_clipboard_globals', DRAW_PATH)
REG = DRAW.REG
CARRIER = v.D / 'recovered/pascal-fast-vcl-129'
INPUTS = (Path(__file__).resolve(), DRAW_PATH, CARRIER / 'HelpIntfs.pas',
          CARRIER / 'Clipbrd.pas', *DRAW.INPUTS)
prove_owner = REG.prove_owner


def relocated(pe, site, target):
    require(relocation_types(pe).get(site) == 3 and v.s.ptr(pe, site) == target,
            f'Expected relocated operand at {site:#x} for {target:#x}')


def help_system(compiled, native, mapped, idr):
    ca, = mapped[1, 'helpintfs.gethelpsystem']
    require(idr['helpintfs.gethelpsystem'] == {0x43B410}, 'Named native help entry changed')
    cvar, = mapped[2, 'helpintfs.helpmanager']
    cctor, = mapped[1, 'helpintfs.thelpmanager.create']
    cvmt, nvmt = v.s.class_identity(compiled, native, 'THelpManager')
    text = (CARRIER / 'HelpIntfs.pas').read_text(encoding='latin1')
    guid, = re.findall(r"IHelpSystem = interface\(IInterface\)\s*\['(\{[0-9A-Fa-f-]+\})'\]", text)
    iid = UUID(guid).bytes_le
    require('HelpManager := THelpManager.Create;' in text and 'System := HelpManager as IHelpSystem;' in text
            and idr['helpintfs.thelpmanager.create'] == {0x43B4A4}, 'Help-manager owner or interface changed')
    literals = []
    for pe, at, vm, var, ctor in (
        (compiled, ca, cvmt, cvar, cctor), (native, 0x43B410, nvmt, 0x8FFE00, 0x43B4A4),
    ):
        relocated(pe, vm-76, vm)
        relocated(pe, at+0x1A, vm-76)
        for offset in (0x10, 0x24, 0x2C):
            relocated(pe, at+offset, var)
        require(REG.direct_call(pe, at+0x1E) == ctor and v.image_bytes(pe, at+0x23, 1) == b'\xa3',
                'Help manager is not stored after its constructor')
        section = pe.get_section_by_rva(var-pe.OPTIONAL_HEADER.ImageBase)
        relative = var-pe.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
        require(section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
                and relative + 4 <= section.Misc_VirtualSize
                and (relative >= section.SizeOfRawData or v.image_bytes(pe,var,4) == bytes(4)),
                'Help manager pointer lacks zero-initialized writable storage')
        literal = v.s.ptr(pe, at+0x38)
        relocated(pe, at+0x38, literal)
        require(v.image_bytes(pe, literal, 16) == iid, 'Help interface IID differs')
        literals.append(literal)
    yield cvar, 0x8FFE00, dict(kind='Named lazy HelpManager singleton populated by its constructor', width=4)
    yield cvmt-76, nvmt-76, dict(kind='Named THelpManager VMT self pointer')
    yield *literals, dict(kind='Exact IHelpSystem IID from the Pascal interface', iid=guid)


def clipboard(compiled, native, mapped, idr, map_text, index):
    ca, = mapped[1, 'clipbrd.tclipboard.open']
    wnd, = mapped[1, 'clipbrd.tclipboard.mainwndproc']
    module, = mapped[2, 'sysinit.hinstance']
    require(idr['clipbrd.tclipboard.mainwndproc'] == {0x4467F4}, 'Clipboard window callback name differs')
    text = (CARRIER / 'Clipbrd.pas').read_text(encoding='latin1')
    message, = re.findall(r"\bSCannotOpenClipboard\s*=\s*'([^']+)';", DRAW.CONSTS.read_text(encoding='latin1'))
    require('Classes.AllocateHWnd(MainWndProc)' in text and 'Exception.CreateRes(@SCannotOpenClipboard)' in text,
            'Clipboard source error or window callback changed')
    cvmt, nvmt = v.s.class_identity(compiled, native, 'TClipboard')
    cexc, nexc = v.s.class_identity(compiled, native, 'Exception')
    for pe, at, win, vm, exc, cell, owner in (
        (compiled, ca, wnd, cvmt, cexc, 0x458EB0, module),
        (native, 0x446188, 0x4467F4, nvmt, nexc, 0x8FBC20, 0x8FD668),
    ):
        relocated(pe, vm+24, at)
        relocated(pe, at+0x1C, win)
        relocated(pe, at+0x3B, cell)
        relocated(pe, at+0x42, exc-76)
        relocated(pe, exc-76, exc)
        resource = v.s.ptr(pe, cell)
        relocated(pe, cell, resource)
        require(resource_string_identity(pe, resource) == (owner, {0: message}),
                'Clipboard exception resource identity differs')
    yield wnd, 0x4467F4, dict(kind='Named TClipboard.MainWndProc used to allocate its fallback window')
    yield cexc-76, nexc-76, dict(kind='Named Delphi Exception VMT self pointer')
    yield 0x458EB0, 0x8FBC20, dict(kind='Complete SCannotOpenClipboard resource', text=message)
    names = {row['symbol']:row['address'] for row in v.s.base.b.b.b.map_entries(map_text, compiled)}
    helper = v.load('_help_clipboard_application', DRAW.GLOBALS)
    cells, report = helper.pin(compiled, native, names, index, v.s)
    row, = (r for r in report if r['symbol'] == 'Forms.Application')
    require(cells.get(0x4590E0) == 0x8FC6AC, 'Clipboard Application.Handle uses a different object cell')
    yield 0x4590E0, 0x8FC6AC, dict(kind='Controls.InitControls creates Forms.Application', report=[row])


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from help_system(compiled, native, mapped, idr)
    yield from clipboard(compiled, native, mapped, idr, map_text, index)
