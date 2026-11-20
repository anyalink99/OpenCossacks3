"""Bind Unicode mode and named tab/window class identities for TNT."""
from pathlib import Path
import re

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
FILE_PATH = BASE / 'tnt-file-primitives-20261119/file_primitives.py'
SOURCE = v.D / 'recovered/pascal-fast-tnt-112/TntComCtrls.pas'
REF = v.D / 'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
REG = v.load('_tnt_page_extent', REG_PATH)
FILE = v.load('_tnt_page_unicode_flag', FILE_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,FILE_PATH,SOURCE,REF,*FILE.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native TNT message entry differs: '+symbol)
        yield ca, na, dict(kind='Paired Delphi MAP and native TNT window method',symbol=symbol)
    yield next(FILE.scalar_bindings(compiled,native,mapped))
    for cls, va in (('TTntTabSheet',0x8E72B4),('TTabSheet',0x44C720),('TWinControl',0x487898)):
        vmts = v.s.class_identity(compiled,native,cls)
        require(vmts[1]-76==va and all(relocation_types(pe).get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm
                    for pe,vm in zip(images,vmts)), 'TNT page message class differs: '+cls)
        yield vmts[0]-76, va, dict(kind='Named tab or window class VMT self pointer',cls=cls,vmts=vmts)
    c_table, = mapped[2,'tntcomctrls.rtl']
    table = c_table, 0x8FB9B4
    require('RTL: array[Boolean] of Cardinal = (0, TCIF_RTLREADING);' in SOURCE.read_text(encoding='latin1') and
            re.search(r'\bTCIF_RTLREADING\s*=\s*\$0004;',REF.read_text(encoding='latin1')) and
            all(v.image_bytes(pe,at,8)==bytes.fromhex('0000000004000000') for pe,at in zip(images,table)),
            'Typed TNT Unicode tab reading direction table differs')
    yield *table, dict(kind='Boolean Win32 TCIF_RTLREADING style table',values=[0,4])
