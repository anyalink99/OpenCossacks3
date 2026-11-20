"""Witness Delphi registry owner symbols and destructor VMT."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
REG_PATH = v.D / 'experiments/tnt-unicode-registration-20261119/registration.py'
REG = v.load('_registry_key_extent',REG_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()]=={na},'Native registry entry differs: '+symbol)
        if symbol.endswith('.Destroy'):
            vmts = v.s.class_identity(compiled,native,'TRegistry')
            require(all(relocation_types(pe).get(vm-4)==3 and v.s.ptr(pe,vm-4)==at
                        for pe,vm,at in zip((compiled,native),vmts,(ca,na))), 'Registry destructor VMT differs')
        yield ca,na,dict(kind='Paired Delphi MAP and native registry owner',symbol=symbol)
