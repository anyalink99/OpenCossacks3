"""Freeze predictions using archived refusals, source, original image and a saved producer."""
from pathlib import Path
import argparse
import json
import sys
from time import perf_counter

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_storage import Archive, refused_pairs

# The saved producer precedes its first attempt. Its digest identifies the
# carrier and source inventory only; it contains no native bindings or outcomes.
HOME=ROOT/'.local/paired19/12'
RECEIPT='853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458'
CONTROLS='DoDragOver GetDropCtl DragInit CheckUndock CancelDrag TControl.SendDockNotification DragMessage DragTo SetCaptureControl TWinControl.IsControlMouseMsg TGraphicControl.Destroy TWinControl.CreateHandle TWinControl.WMDestroy DoneControls'
CASES=[unit+'.'+name for unit,names in (
    ('Controls',CONTROLS),('Forms','HintGetMsgHook HookHintHooks UnhookHintHooks'),
    ('Graphics','TFont.Create InitScreenLogPixels InitDefFontData')) for name in names.split()]


def predict():
    started=perf_counter()
    pairs=refused_pairs()
    archive=Archive(HOME,RECEIPT)
    setup=perf_counter()-started
    rows=[]
    for name in CASES:
        tick=perf_counter()
        pair,=pairs[name]
        result=archive.query(name,*pair)
        sites=result.pop('sites')
        result.update(readers=sorted({s['entry'] for s in sites if s['effect'] in ('read','read-modify-write')}),
                      writers=sorted({s['entry'] for s in sites if s['effect'] in ('write','read-modify-write')}),
                      seconds=perf_counter()-tick, elapsed=perf_counter()-started)
        rows.append(result)
    return dict(producer_sha256=RECEIPT,setup_seconds=setup,rows=rows)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('output',type=Path)
    args=ap.parse_args()
    report=predict()
    args.output.write_bytes((json.dumps(report,indent=2)+'\n').encode())
    for row in report['rows']:
        print(row['consumer'],row['map_names'],row['status'],len(row['writers']))
