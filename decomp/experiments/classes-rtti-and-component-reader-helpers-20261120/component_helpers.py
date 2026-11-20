"""Verify the retained Delphi object-interface and component reader calls."""
from pathlib import Path

from property_owners import INPUTS as PROPERTY_INPUTS, SOURCE, pair_guids, property_bindings, source_guid
from string_filer import classes_bindings
from trial import read, require, v

HERE = Path(__file__).resolve().parent
CALLERS = v.D/'experiments/classes-property-and-reader-20261120/proof.json'
INPUTS = (HERE/'component_helpers.py', CALLERS, *PROPERTY_INPUTS)


def helper_bindings(compiled,native,mapped,idr,rows):
    owners = {}
    for checker in (classes_bindings, property_bindings):
        for ca,va,evidence in checker(compiled,native,mapped,idr,[]):
            require(owners.setdefault(ca,va)==va,'Conflicting paired Delphi helper owner')
            yield ca,va,evidence
    consumers = {(p['compiled_target'],p['native_target']) for meth in read(CALLERS)['functions']
                 for p in meth['patches'] if p['evidence']=='pinned_symbol_binding'}
    classes = SOURCE.read_text(encoding='latin1')
    for label,pair,guid in (('IUnknown',(0x40D854,0x412BD4),'00000000-0000-0000-C000-000000000046'),
                           ('IDesignerNotify',(0x41986C,0x42597C),source_guid(classes,'IDesignerNotify'))):
        pair_guids((compiled,native),pair,guid)
        yield *pair,dict(kind='Explicit Delphi interface GUID operand',symbol=label,guid=guid)
    for row in rows:
        ca,va = row['compiled_va'],row['va']
        require(owners.get(ca)==va and (ca,va) in consumers,'Missing independently proved component caller')
