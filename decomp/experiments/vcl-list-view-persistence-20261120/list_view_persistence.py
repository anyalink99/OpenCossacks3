"""Witness typed list-view persistence callbacks and RTL dependencies."""
from pathlib import Path

from address_link import ansi_literal, relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
ABI_PATH = BASE / 'ds-array-support-20261117/runtime_abi.py'
NORMALIZED = BASE / 'save-replay-01/runtime_identity.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/ComCtrls.pas'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
REG = v.load('_lv_persistence_extent', REG_PATH)
ABI = v.load('_lv_persistence_writer', ABI_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, ABI_PATH, NORMALIZED, SOURCE, CLASSES)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    relocs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, va = row['symbol'], row['va']
        ca, = mapped[1, symbol.casefold()]
        require(idr[symbol.casefold()] == {va}, 'Native list-view entry differs: '+symbol)
        yield ca, va, dict(kind='Paired VCL list-view Delphi MAP and native IDR', symbol=symbol)
    for name, nc in (('TListItems.ReadData', 0x4559A4), ('TListItems.WriteData', 0x455BB8)):
        symbol = 'comctrls.'+name.casefold()
        ca, = mapped[1,symbol]
        require(idr[symbol] == {nc}, 'Native list view data callback differs: '+symbol)
        yield ca, nc, dict(kind='Named Delphi list-view persistence callback', symbol=symbol)
    source = SOURCE.read_text(encoding='latin1')
    for ca, va, method, label in ((0x467160,0x45599C,'DefineBinaryProperty','Data'),
                                  (0x465B68,0x4543A4,'DefineProperty','WidthType')):
        payload = label.encode('ascii')
        expected = bytes.fromhex('ffffffff')+len(payload).to_bytes(4,'little')+payload+b'\0'
        require(f"{method}('{label}', ReadData, WriteData," in source and
                all(ansi_literal(pe,at) == expected for pe, at in zip(images,(ca,va))),
                'List-view persisted property literal differs: '+label)
        yield ca, va, dict(kind='Exact Delphi TReader/TWriter property name', literal=label)
    symbol = 'classes.tpersistent.destroy'
    ca, = mapped[1,symbol]
    va = 0x42566C
    vmts = v.s.class_identity(compiled, native, 'TPersistent')
    require(all(refs.get(vm-4)==3 and v.s.ptr(pe,vm-4)==at
                for pe,refs,vm,at in zip(images,relocs,vmts,(ca,va))), 'TPersistent VMT destructor differs')
    yield ca, va, dict(kind='TPersistent destructor VMT slot and named class', vmts=vmts)
    ca = 0x41FC50; va = 0x42C238
    symbol = 'classes.twriter.writeinteger'
    require(ca in mapped[1,symbol] and va in idr[symbol] and
            'procedure TWriter.WriteInteger(Value: Longint);' in CLASSES.read_text(encoding='latin1'),
            'TWriter.WriteInteger Longint overload unavailable')
    bounds = v.code_symbols(map_text, compiled, 'Classes', allow_methods=True)
    upper = bounds[ca]['upper_bound']
    code, _ = v.s.managed.bounded(compiled, ca, upper, 0)
    raw, _ = v.s.managed.bounded(native, va, va+upper-ca, 0)
    require(len(code) == len(raw), 'TWriter.WriteInteger complete native extent differs')
    yield ca, va, dict(kind='Unique complete TWriter.WriteInteger(Longint) span', **ABI.unique(code,ca,compiled,native,va))
