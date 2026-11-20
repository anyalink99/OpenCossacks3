"""Resolve Delphi MAP owners in address order, including overlapping contributions."""
from collections import Counter
import re

MAP_LINE = re.compile(r'\s*000([12]):([0-9a-fA-F]{8})\s+(.*)')


def map_entries(text, pe):
    code = next(s for s in pe.sections if s.Characteristics & 0x20)
    data = next(s for s in pe.sections if s.Name.rstrip(b'\0').lower() in (b'data',b'.data'))
    bases = {1:pe.OPTIONAL_HEADER.ImageBase+code.VirtualAddress,
             2:pe.OPTIONAL_HEADER.ImageBase+data.VirtualAddress}
    boundaries = {1:[],2:[]}
    publics = {1:set(),2:set()}
    for line in text.splitlines():
        match = MAP_LINE.match(line)
        if not match:
            continue
        segment,offset,words = int(match[1]),int(match[2],16),match[3].split()
        if len(words)==1:
            if not words[0].startswith('.'):
                publics[segment].add((offset,words[0]))
        elif len(words)>1:
            owner = next((w[2:] for w in words if w.startswith('M=')),None)
            if owner is not None:
                size = int(words[0],16)
                if size>0:
                    boundaries[segment].extend(((offset,1,owner),(offset+size,-1,owner)))

    result = []
    for segment in (1,2):
        events = iter(sorted(boundaries[segment]))
        event = next(events,None)
        active = Counter()
        for offset,name in sorted(publics[segment]):
            while event is not None and event[0]<=offset:
                _,delta,owner = event
                active[owner] += delta
                if active[owner]==0:
                    del active[owner]
                event = next(events,None)
            if len(active)!=1:
                continue
            owner = next(iter(active))
            if not name.lower().startswith(owner.lower()+'.'):
                name = owner+'.'+name
            result.append(dict(symbol=name,address=bases[segment]+offset,segment=segment))
    return result
