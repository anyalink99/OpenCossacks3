"""Compare indexed PE loads and collect a separate archive profile."""
import argparse
import cProfile
from hashlib import sha256
import json
from pathlib import Path
import pstats
from statistics import median
import struct
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(HERE.parent/'canonical-pe-cache-20261120'),
                str(HERE.parent/'shared-batch-proof-20261118'), str(ROOT/'tools')]
import verify_archive as archive
from address_link import relocation_types
from recovery_pe_index import highlow_index, load_indexed_pe


def sections(pe):
    return [tuple(getattr(s,k) for k in ('Name','VirtualAddress','Misc_VirtualSize','PointerToRawData',
                                         'SizeOfRawData','Characteristics')) for s in pe.sections]


def projection(pe):
    imports = [(d.dll,[(x.address,x.name,x.ordinal) for x in d.imports])
               for d in getattr(pe,'DIRECTORY_ENTRY_IMPORT',[])]
    exports = [(x.address,x.name,x.ordinal,x.forwarder)
               for x in getattr(getattr(pe,'DIRECTORY_ENTRY_EXPORT',None),'symbols',[])]
    return (pe.OPTIONAL_HEADER.ImageBase,sections(pe),imports,exports,relocation_types(pe))


def validate(folder):
    jobs = archive.read(folder/'jobs.json')
    images = sorted({j['image'] for j in jobs})
    baseline = archive.load_pe
    fast = 0
    for image in images:
        raw = (folder/(image+'.pe')).read_bytes()
        if sha256(raw).hexdigest()!=image:
            raise ValueError('Archived PE digest changed')
        old,new = baseline(raw),load_indexed_pe(raw)
        fast += type(new) is not type(old)
        if projection(old)!=projection(new):
            raise ValueError('PE layout, imports, exports or relocations differ: '+image)
        if new._c3_relocation_addresses!=old._c3_relocation_addresses:
            raise ValueError('Ordered relocation lookup differs')
    base = 0x400000
    def page(word, length=10):
        return struct.pack('<IIH',0x1000,length,word)
    assert highlow_index(page(0x3010),base,0x3000)=={0x401010:3}
    assert highlow_index(page(0x3011),base,0x3000)=={0x401011:3}
    assert highlow_index(page(0x2010),base,0x3000) is None
    try:
        highlow_index(page(0x3010,7),base,0x3000)
    except ValueError as error:
        assert 'block size' in str(error)
    else:
        raise ValueError('Malformed relocation block passed')
    return dict(images=len(images),indexed=fast,fallback=len(images)-fast,controls=4)


def worker(folder, mode, profile):
    if mode=='indexed':
        archive.load_pe = load_indexed_pe
    if profile is None:
        return archive.sample(folder,True)
    clock = cProfile.Profile()
    result = clock.runcall(archive.sample,folder,True)
    clock.dump_stats(str(profile))
    with profile.with_suffix('.txt').open('w',encoding='utf8') as stream:
        pstats.Stats(clock,stream=stream).strip_dirs().sort_stats('cumulative').print_stats(35)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('artifacts',type=Path)
    parser.add_argument('out',type=Path)
    parser.add_argument('--worker',choices=('stock','indexed'))
    parser.add_argument('--profile',type=Path)
    a = parser.parse_args()
    a.out.mkdir(parents=True,exist_ok=True)
    if a.worker:
        print(json.dumps(worker(a.artifacts,a.worker,a.profile)))
        return
    control = validate(a.artifacts)
    archive.write(a.out/'pe-controls.json',control)
    samples = []
    for pair,order in enumerate((('stock','indexed'),('indexed','stock'),('stock','indexed')),1):
        for mode in order:
            cmd = [sys.executable,__file__,str(a.artifacts),str(a.out),'--worker',mode]
            r = json.loads(subprocess.check_output(cmd))
            samples.append(dict(mode=mode,pair=pair,**r))
            print('PE',pair,mode,round(r['pe_seconds'],2),round(r['wall_seconds'],2),flush=True)
    for k in ('decisions','bindings','map_bindings','parses'):
        if len({r[k] for r in samples})!=1:
            raise ValueError('Different archived observations: '+k)
    measures = ('pe_seconds','wall_seconds','peak_mib')
    medians = {m:{k:median(r[k] for r in samples if r['mode']==m) for k in measures}
               for m in ('stock','indexed')}
    archive.write(a.out/'pe.json',dict(samples=samples,medians=medians,controls=control))


if __name__ == '__main__':
    main()
