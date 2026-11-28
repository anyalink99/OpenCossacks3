"""Version 2 exchange of installed stock-DCU slots for proved sources: recovery_dcu_retirement (v1, SHA-pinned by the
frozen DCU experiments) with System's compiler helpers matched by routine.

System.pas declares its compiler helpers as `_Name` (`_LStrClr`, `_ValLong`); the MAP names the same routines
`System.@Name`. A verbatim source replacement compiled in its own unit is `Unit._Name`, so v1's routine comparison
refuses it although address, size, file offset, native hash and link proof are identical. This module loads the v1
source (SHA-256 checked) and changes only that comparison: a leading `@` of the routine part is read as `_`. Every
other condition of the exchange and of `normalize_previous` is the v1 code.
"""
import hashlib
from pathlib import Path
import types

V1 = Path(__file__).resolve().with_name('recovery_dcu_retirement.py')
V1_SHA256 = '7f77ab48b71f6b9c516d116c87822a00684f7e938eab10dedc5cc171bb2bc8a4'
VERSION = 2
_OLD = "    return symbol.split('.', 1)[1].casefold()\n"
_NEW = ("    name = symbol.split('.', 1)[1].casefold()\n"
        "    # System's compiler helpers are `_Name` in System.pas and `@Name` in the MAP: one routine\n"
        "    return '_' + name[1:] if name.startswith('@') else name\n")


def _load():
    raw = V1.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == V1_SHA256, 'recovery_dcu_retirement (v1) changed'
    text = raw.decode('utf-8')
    assert text.count(_OLD) == 1
    module = types.ModuleType('recovery_dcu_retirement_v2_impl')
    module.__file__ = str(V1)
    exec(compile(text.replace(_OLD, _NEW).replace('VERSION = 1', 'VERSION = 2'), str(V1) + ' [v2]', 'exec'),
         module.__dict__)
    return module


_impl = _load()
routine, exchange, normalize_previous = _impl.routine, _impl.exchange, _impl.normalize_previous
