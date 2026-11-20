"""Bind named code entries with complete extents from paired Delphi/native maps."""
from pathlib import Path

from trial import read, require, v

HERE = Path(__file__).resolve().parent
REG_PATH = v.D / 'experiments/tnt-unicode-registration-20261119/registration.py'
REG = v.load('_vcl_control_named_extent',REG_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()]=={na}, 'Independent native name missing: '+symbol)
        yield ca,na,dict(kind='Independently named native code and single Delphi MAP entry',symbol=symbol)
