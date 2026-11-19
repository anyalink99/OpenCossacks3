"""Independently grade reader suggestions from the two outstanding archived refusals."""
import argparse
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'storage-writers-20261119'))
from score import check, HOME, RECEIPT, Archive, EXP, read
from recovery_storage import refused_pairs


def evaluate():
    archive=Archive(HOME,RECEIPT)
    pairs=refused_pairs()
    outcomes=[]
    for symbol,experiment in [('Controls.SetCaptureControl','controls-paired-20261119'),
                              ('Graphics.InitScreenLogPixels','graphics-dpi-20261118')]:
        (ca,va),=pairs[symbol]
        q=archive.diagnose_pair(symbol,ca,va)
        if q['status']!='corroborated_reader_candidate':
            raise ValueError('Expected independent reader')
        candidate,=q['candidates']
        compiled,=archive.names[2,candidate['symbol'].casefold()]
        report=read(EXP/experiment/'proof.json')
        row,=[r for r in report['functions'] if r['symbol']==symbol]
        check(row,report,archive,compiled,va,ca)
        try:
            check(row,report,archive,compiled,va+4,ca)
        except ValueError as exc:
            if not str(exc).startswith('unresolved_address_identity'): raise
        else:
            raise ValueError('Accepted wrong native address')
        outcomes.append(dict(symbol=symbol,compiled=ca,native=va,storage=candidate['symbol'],
                             declaration=candidate['declarations'],readers=q['reader_witnesses'],
                             strict='passed',wrong_address='rejected',source_credit=0))
    return dict(producer=RECEIPT,results=outcomes)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    data=evaluate()
    path=HERE/'archive-results.json'
    if args.check:
        if data!=read(path): raise ValueError('Archived results changed')
    else:
        path.write_bytes((json.dumps(data,indent=2)+'\n').encode())
    print('Two strict replays passed and both wrong-address controls refused')
