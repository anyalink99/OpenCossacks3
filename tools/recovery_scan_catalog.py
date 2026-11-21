"""Single MAP pass for selection, independent of the current claims and ledger."""
from collections import Counter
from pathlib import Path
from time import monotonic

import recovery_scan_engine as engine
from recovery_scan_inputs import fingerprint,read

BANDS=('1-7','8-15','16-47','48+')

def band(size):
    return BANDS[0 if size<8 else 1 if size<16 else 2 if size<48 else 3]

def prepare(item,names,minimum,named_only):
    pe,text,entries=engine.read_carrier(item)
    bounds=engine.MapBounds(text,pe,entries)
    decoder=engine.capstone.Cs(engine.capstone.CS_ARCH_X86,engine.capstone.CS_MODE_32)
    decoder.detail=True
    methods=[]
    notes={}
    rel=engine.relocation_types(pe)
    for unit in sorted(item['units']):
        try:
            unit_methods=bounds.for_unit(unit)
        except engine.LinkFailure as exc:
            notes[unit]=str(exc)
            continue
        counts=Counter(m['name'].casefold() for m in unit_methods.values())
        for ca,m in unit_methods.items():
            name=unit+'.'+m['name'].casefold()
            top=m['upper_bound']
            unique=counts[m['name'].casefold()]==1
            sig=None
            if not named_only and name not in names and top-ca >= (64 if minimum is None else minimum):
                sig=engine.prefix(pe,rel,decoder,ca,top)
                if sig:
                    off,needle,fixed=sig
                    sig=[off,needle.hex(),fixed]
            methods.append([name,ca,top,unique,sig])
    return dict(methods=methods,notes=notes)

def discover(item,names,blocked,search,minimum,named_only,context,cache):
    from recovery_scan import atomic_json
    start=monotonic()
    key=fingerprint((context,item['key'],sorted(item['units']),minimum,named_only))
    path=Path(cache)/'catalog'/(key+'.json')
    hit=path.is_file()
    if hit:
        saved=read(path)
        catalog=saved['catalog']
        if saved['digest']!=fingerprint((key,catalog)):
            raise ValueError('Invalid compiler catalog: '+str(path))
    else:
        catalog=prepare(item,names,minimum,named_only)
        atomic_json(path,dict(catalog=catalog,digest=fingerprint((key,catalog))))
    counters=Counter()
    bands=Counter()
    rows=[]
    for name,ca,top,unique,sig in catalog['methods']:
        extent=top-ca
        named=names.get(name,())
        exact=len(named)==1 and unique
        floor=minimum if minimum is not None else (1 if exact else 64)
        if extent<floor:
            counters['below_floor']+=1
            continue
        if named:
            targets=[va for va in named if not blocked.overlaps(va,va+1)]
            if not targets:
                counters['all_targets_occupied']+=1
                continue
        elif named_only or sig is None:
            counters['no_name' if named_only else 'no_searchable_prefix']+=1
            continue
        else:
            offset,needle,fixed=sig
            hits=list(search.find((offset,bytes.fromhex(needle),fixed)))
            targets={va for va in hits if va%4==0 and not blocked.overlaps(va,va+1)}
            if not targets:
                counters['no_free_signature_hit' if hits else 'signature_absent']+=1
                continue
        counters['selected_methods']+=1
        for va in sorted(targets):
            rows.append((name,ca,top,va,exact))
            bands[band(extent)]+=1
    return rows,dict(unit_diagnostics=catalog['notes'],methods_seen=len(catalog['methods']),
        reasons=dict(counters),map_size_bands=dict(bands),catalog_hit=hit,discovery_s=monotonic()-start)
