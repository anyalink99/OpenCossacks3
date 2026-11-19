"""Exercise production timers on a saved real MAP and source inventory without building an EXE."""
import argparse
import json
from pathlib import Path
import sys
from time import perf_counter

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
sys.path.insert(0,str(HERE.parent/'recovery-iteration-126'))
from profile_baseline import builder_timers, partition
from recovery_prebind import Carrier, read


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out',type=Path,required=True)
    args=parser.parse_args()
    archive=HERE.parent/'batch-storage-selection-20261119'
    record=read(archive/'results.json')['families'][0]
    home=ROOT/'.local/storage-selection'/record['arm']
    carrier=Carrier(home,record['producer_sha256'])
    rows=read(archive/'proof.json')['functions']
    with builder_timers() as timers:
        import install
        from _c3_validation54 import inputs
        start=perf_counter()
        hashes=inputs.files(home/'pascal-vcl-142')
        mapping=install.MapBindings(carrier.map_text,carrier.images[0])
        for r in rows:
            assert mapping.resolve(dict(map_symbol=r['symbol'],link_proof=r))==r['compiled_va']
        wall=perf_counter()-start
    report=dict(wall_seconds=wall,exact_calls=timers.calls,rows=len(rows),inventory_files=len(hashes),
                phases=partition([],start,dict(wall_seconds=wall,events=[]),timers.intervals))
    assert timers.calls=={'map_index_build':1,'map_lookup':len(rows),'file_inventory':1}
    args.out.write_bytes((json.dumps(report,indent=2)+'\n').encode())


if __name__=='__main__':
    main()
