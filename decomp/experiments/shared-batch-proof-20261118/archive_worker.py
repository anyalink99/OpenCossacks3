"""Run one original Actions archive study per process (the studies install process guards)."""
import json
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Strict archive checks require Python assertions')


def main(kind, folder, rtl):
    if kind=='dispatch':
        import dispatch_layout
        dispatch_layout.main(['--archives',str(folder)])
        return
    if kind=='forecast':
        import property_series
        report = property_series.run(folder,rtl)
        value = [r['result'] for r in report['checks'] if r['check']=='whole MAP and frozen helper']
        if [r['probe'] for r in value]!=[1,2,3,4]:
            raise ValueError('Missing ActionFamily probe')
        result = dict(probes=value,checks=report['checks_run'],compiler_launches=report['compiler_launches'])
    elif kind=='calls':
        import action_archive
        result = action_archive.study(folder)
    else:
        raise ValueError('Unknown archive worker')
    print(json.dumps(result))


if __name__=='__main__':
    main(sys.argv[1],Path(sys.argv[2]),Path(sys.argv[3]))
