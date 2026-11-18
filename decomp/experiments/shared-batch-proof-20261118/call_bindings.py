"""Preflight direct external branch operands on one already authenticated DLL/MAP."""
from collections import defaultdict
from pathlib import PurePosixPath


def requests(bodies, built, native):
    from address_link import address_fields, decode
    consumers = defaultdict(set)
    for name,(ca,code,va,raw) in bodies.items():
        if len(code)!=len(raw):
            continue
        def branches(data,start,pe):
            insns=decode(data,start)
            opcode={i.address-start+i.imm_offset:i.mnemonic for i in insns if i.imm_size}
            return {(f.offset,f.width,opcode[f.offset]):f for f in address_fields(insns,start,pe)
                    if f.kind=='relative_branch' and not start<=f.target<start+len(data)}
        left,right = branches(code,ca,built),branches(raw,va,native)
        for site in left.keys() & right.keys():
            consumers[left[site].target,right[site].target].add(name)
    return consumers


def import_thunks(pe):
    from address_link import image_bytes, relocation_types
    iat = defaultdict(set)
    for library in getattr(pe,'DIRECTORY_ENTRY_IMPORT',[]):
        for entry in library.imports:
            iat[entry.address].add((library.dll.lower(),entry.name))
    types = relocation_types(pe)
    def identity(at):
        if types.get(at+2)!=3:
            return None
        rva = at-pe.OPTIONAL_HEADER.ImageBase
        section = pe.get_section_by_rva(rva)
        if (section is None or not section.Characteristics & 0x20000000
                or not section.contains_rva(rva+5)):
            return None
        ins = image_bytes(pe,at,6)
        if ins[:2]!=b'\xff\x25':
            return None
        targets = iat.get(int.from_bytes(ins[2:],'little'),set())
        if len(targets)==1:
            library,name = next(iter(targets))
            if name:
                return library,name
        return None
    return identity


def resolve(consumers, entries, established, ledger, reports, sources, native_bytes, replay_callee,
            *, source_units=(), imports=None):
    """Return additive decisions. A failed or ambiguous witness never changes a binding."""
    by_ca, by_name, requests_by_ca = defaultdict(set), defaultdict(set), defaultdict(set)
    for row in entries:
        if row['segment']==1:
            by_ca[row['address']].add(row['symbol'])
            by_name[row['symbol'].casefold()].add(row['address'])
    for ca,va in consumers:
        requests_by_ca[ca].add(va)
    owned = {r['va']:r for r in ledger['functions']}
    prior_names = defaultdict(set)
    for path,report in reports.items():
        if report.get('pins',{}).get('binary_sha256')!=ledger['binary_sha256']:
            continue
        for r in report['functions']:
            if path in owned.get(r['va'],{}).get('proof_sources',[]):
                prior_names[(r.get('symbol') or '').casefold()].add(r['va'])
    additions, decisions = {}, []
    for (ca,va), callers in sorted(consumers.items()):
        names = by_ca[ca]
        item = dict(compiled=ca,native=va,map_names=sorted(names),consumers=sorted(callers))
        decisions.append(item)
        if len(requests_by_ca[ca])!=1 or (ca in established and established[ca]!=va):
            item['status']='conflict'
            continue
        if established.get(ca)==va:
            item['status']='carrier_witness'
            continue
        if len(names)!=1 or any(len(by_name[n.casefold()])!=1 for n in names):
            item['status']='ambiguous_or_missing_map'
            continue
        name, = names
        if imports:
            left,right = (identify(at) for identify,at in zip(imports,(ca,va)))
            if left or right:
                if left==right and left[1].decode('ascii')==name.rsplit('.',1)[-1]:
                    item.update(status='reused',basis='identical_relocated_import_thunks',symbol=name,
                                library=left[0].decode('ascii'))
                    additions[ca]=va
                else:
                    item['status']='conflict'
                continue
        owner = owned.get(va)
        if not owner:
            item['status']='no_prior_owner'
            continue
        witness = []
        for path in owner['proof_sources']:
            report = reports.get(path)
            if not report or report.get('pins',{}).get('binary_sha256')!=ledger['binary_sha256']:
                continue
            for r in report['functions']:
                if (r.get('symbol')==name and r['va']==va and r.get('status')=='full_pascal_exact'
                        and owner['ranges']==[[va,va+r['size']]] and native_bytes(va,r['size']).hex()==r['native']):
                    witness.append((path,report,r))
        if len(prior_names[name.casefold()])>1:
            item['status']='conflict'
            continue
        if not witness:
            item['status']='native_only'
            continue
        path,report,r = witness[0]
        unit = name.partition('.')[0].lower()+'.pas'
        def unit_digests(inventory):
            return {h for p,h in inventory.items() if PurePosixPath(p).name.lower()==unit}
        old, actual = unit_digests(report['sources']),unit_digests(sources)
        if any(other['native']!=r['native'] or other['size']!=r['size'] for _,_,other in witness):
            item['status']='conflict'
            continue
        if unit in source_units and len(old)==1 and old==actual:
            basis = 'same_unit_source_unique_map'
        elif replay_callee(ca,r,established):
            basis = 'whole_callee_cfg_link_replay'
        else:
            item['status']='native_only'
            continue
        item.update(status='reused',basis=basis,proof=path,symbol=name)
        additions[ca]=va
    return additions,decisions
