"""Verify the virtual SynEdit entries and previously proved callees."""
from pathlib import Path

from dispatch_tables import TABLE_INPUTS, verify_dispatch
from helper_owners import INPUTS as HELPER_INPUTS, helper_bindings

HERE = Path(__file__).resolve().parent
INPUTS = (HERE/'dispatch_owners.py', *TABLE_INPUTS, *HELPER_INPUTS)


def dispatch_bindings(compiled,native,mapped,idr,rows):
    yield from helper_bindings(compiled,native,mapped,idr,[])
    yield from verify_dispatch(compiled,native,mapped,rows)
