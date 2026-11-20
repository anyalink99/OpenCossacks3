"""Bind WinHelp viewer operands from named lifecycle and typed Delphi data."""
from pathlib import Path
import re

from address_link import readonly_literal, relocation_types, resource_string_identity
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
ABI_PATH = BASE / 'ds-array-support-20261117/runtime_abi.py'
NORMALIZED = BASE / 'save-replay-01/runtime_identity.py'
LIFE_PATH = BASE / 'vcl-scroll-help-lifecycle-20261119/lifecycles.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/WinHelpViewer.pas'
REG = v.load('_winhelp_extent', REG_PATH)
LIFE = v.load('_winhelp_interface_cell', LIFE_PATH)
ABI = v.load('_winhelp_integer_abi', ABI_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, LIFE_PATH, SOURCE, ABI_PATH, NORMALIZED)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from LIFE.help_tester_cell(compiled, native, mapped, idr, map_text)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1, symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'WinHelp native method differs: ' + symbol)
        yield ca, na, dict(kind='Paired WinHelp Delphi and native symbols', symbol=symbol)
    for cls in ('TStringList', 'EHelpSystemException'):
        vmts = v.s.class_identity(compiled, native, cls)
        cells = tuple(vmt-76 for vmt in vmts)
        require(all(relocation_types(pe).get(cell) == 3 and v.s.ptr(pe, cell) == vmt
                    for pe, cell, vmt in zip((compiled,native),cells,vmts)), 'WinHelp class VMT cell differs')
        yield *cells, dict(kind='Named Delphi class VMT self pointer', cls=cls, vmts=vmts)
    source = SOURCE.read_text(encoding='latin1')
    require("WinHelp(0, PChar(''), HELP_QUIT, 0);" in source and
            'EHelpSystemException.CreateRes(@hNoKeyword)' in source, 'WinHelp typed operands differ')
    empty = 0x488A1C, 0x46E94C
    require(all(readonly_literal(pe, at, 4) == bytes(4) for pe, at in zip((compiled,native),empty)),
            'WinHelp empty PChar literal differs')
    yield *empty, dict(kind='Empty PChar for WinHelp HELP_QUIT')
    c_module, = mapped[2,'sysinit.hinstance']
    n_module = 0x8FD668
    hno = 0x488458, 0x46E388
    message, = re.findall(r"\bhNoKeyword\s*=\s*'([^']+)';", source)
    require(all(resource_string_identity(pe, at) == (module, {0: message})
                for pe, at, module in zip((compiled,native),hno,(c_module,n_module))),
            'WinHelp keyword resource differs')
    yield *hno, dict(kind='Complete WinHelp hNoKeyword resource', text=message)

    candidates = v.code_symbols(map_text, compiled, 'SysUtils', allow_methods=True)
    overloads = []
    for address in mapped[1,'sysutils.inttostr']:
        upper = candidates[address]['upper_bound']
        if upper - address == 32:
            code, _ = v.s.managed.bounded(compiled, address, upper, 0)
            if len(code) == 29:
                overloads.append((address, ABI.unique(code, address, compiled, native, 0x40C758)))
    (address, report), = overloads
    require(0x40C758 in idr['sysutils.inttostr'], 'Integer overload native symbol differs')
    yield address, 0x40C758, dict(kind='Unique complete MAP span for SysUtils.IntToStr(Integer)', **report)
