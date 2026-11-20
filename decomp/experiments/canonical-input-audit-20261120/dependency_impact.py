"""Inspect references beyond archive body hashes without issuing reuse receipts."""
from bisect import bisect_right
from collections import defaultdict
from dataclasses import asdict
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'recovery-optimization-pilots-20261120'))
from artifact_impact import Artifact, archive, digest, load
from address_link import address_fields, decode, image_bytes
from library_batch import map_entries

ROOT = HERE.parents[2]


class Dependencies(Artifact):
    def __init__(self, raw, symbols):
        super().__init__(raw,symbols)
        self.names = defaultdict(set)
        for entry in map_entries(self.text,self.image):
            self.names[entry['address']].add((entry['segment'],entry['symbol']))
        self.imports = {int(item.address):(group.dll.hex(),item.name.hex() if item.name else None,item.ordinal)
                        for group in getattr(self.image,'DIRECTORY_ENTRY_IMPORT',[])
                        for item in group.imports}

    def upper(self, address, symbol):
        unit,_,leaf = symbol.partition('.')
        if '@' in leaf:
            # Only an exact code public with a single contribution can opt into
            # the same upper-bound rule used by ordinary MAP method names.
            if (1,symbol) not in self.names[address] or self.symbols.exact.get(symbol.casefold())!={address}:
                raise ValueError('RTL name lacks an exact unique MAP public')
            ends = [hi for lo,hi in self.bounds.contributions[unit.casefold()] if lo<=address<hi]
            if len(ends)!=1:
                raise ValueError('RTL name lacks a unique MAP contribution')
            end, = ends
            i = bisect_right(self.bounds.points,address)
            return min(end,self.bounds.points[i]) if i<len(self.bounds.points) else end
        if unit not in self.units:
            self.units[unit] = self.bounds.for_unit(unit)
        record = self.units[unit].get(address)
        if record is None:
            raise ValueError('No unique MAP bound for the resolved entry')
        return record['upper_bound']

    def read_target(self, field):
        address = field.target
        names = sorted(self.names.get(address,()))
        row = dict(field=asdict(field),names=names)
        if address in self.imports:
            return dict(row,kind='import',identity=self.imports[address])
        if field.relative:
            code = [(seg,name) for seg,name in names if seg==1]
            if len(code)==1:
                _,symbol = code[0]
                try:
                    upper = self.upper(address,symbol)
                    if upper-address>65536:
                        raise ValueError('Large target range')
                    data = image_bytes(self.image,address,upper-address)
                    return dict(row,kind='callee',upper=upper,digest=digest(data))
                except ValueError:
                    pass
            return dict(row,kind='unresolved_code')
        if field.literal_read and field.read_width:
            try:
                data = image_bytes(self.image,address,field.read_width)
                section = self.image.get_section_by_rva(address-self.base)
                return dict(row,kind='readable_data',size=field.read_width,digest=digest(data),
                            writable=bool(section.Characteristics & 0x80000000))
            except ValueError:
                pass
        return dict(row,kind='unresolved_data')

    def observe(self,row):
        target = self.symbols.resolve(row)
        limit = self.upper(target,row['map_symbol'])
        hi = target+row['size']
        if hi>limit:
            raise ValueError('Body exceeds MAP bounds')
        raw = image_bytes(self.image,target,row['size'])
        refs = address_fields(decode(raw,target),target,self.image)
        return dict(address=target,upper_bound=limit,body=digest(raw),references=[
            self.read_target(f) for f in refs if not target<=f.target<hi])


def controls(image, raw, symbols, observations):
    changed = {}
    for kind in ('callee','readable_data'):
        for row,observation in observations:
            for i,ref in enumerate(observation['references']):
                if ref['kind']!=kind:
                    continue
                address = ref['field']['target']
                offset = image.image.get_offset_from_rva(address-image.base)
                copy = bytearray(raw)
                copy[offset] ^= 1
                after = Dependencies(bytes(copy),symbols).observe(row)
                if after['body']!=observation['body'] or after['references'][i].get('digest')==ref['digest']:
                    raise ValueError('External change not detected independently of body')
                changed[kind] = dict(consumer=row['map_symbol'],address=address)
                break
            if kind in changed:
                break
    return changed


def main(out):
    impact = archive.read(HERE.parent/'recovery-optimization-pilots-20261120/impact.json')
    jobs = archive.read(ROOT/'.local/canonical-pe-cache-242d3222/artifacts/jobs.json')
    store = archive.backend.Store(ROOT/'.local/cache310')
    output = []
    for pair in impact:
        a,b = (load(store,dict(key=k)) for k in pair['keys'])
        if (a[0]!=b[0] or [digest(x[1]) for x in (a,b)]!=pair['dll']
                or [digest(x[2]) for x in (a,b)]!=pair['map']):
            raise ValueError('Saved compiler recipes changed')
        old,new = Dependencies(a[1],a[2]),Dependencies(b[1],b[2])
        rows = [r for r in jobs[pair['index']]['rows'] if 'map_symbol' in r and r['size']>1
                and 'compiled_sha256' in r.get('link_proof',{})]
        observed, faults, probes = [],[],[]
        rtl_bounds = []
        for row in rows:
            try:
                name = row['map_symbol']
                va = new.symbols.resolve(row)
                limit = new.upper(va,name)
                if '@' in name and va+row['size']<=limit:
                    rtl_bounds.append(name)
                left,right = old.observe(row),new.observe(row)
            except ValueError as error:
                faults.append(dict(symbol=row['map_symbol'],reason=str(error)))
                continue
            if right['body']!=row['link_proof']['compiled_sha256']:
                raise ValueError('Different compiled body proof')
            refs = right['references']
            observed.append(dict(symbol=row['map_symbol'],same=left==right,
                                 references=[r['kind'] for r in refs],
                                 open=sum(r['kind'].startswith('unresolved') or r.get('writable',False)
                                          for r in refs)))
            probes.append((row,right))
        output.append(dict(carrier=pair['carrier'],observed=observed,unavailable=faults,
                           rtl_bounds=rtl_bounds,controls=controls(new,b[1],b[2],probes)))
        print(pair['carrier'],len(observed),sum(r['same'] for r in observed),len(rtl_bounds),flush=True)
    if set().union(*(r['controls'] for r in output))!={'callee','readable_data'}:
        raise ValueError('Missing an external dependency control')
    archive.write(out/'dependencies.json',output)


if __name__ == '__main__':
    main(Path(sys.argv[1]))
