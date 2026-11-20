"""Capture WPR if available and profile the same archived workload in Python."""
import json
from pathlib import Path
import shutil
import subprocess
import sys

import pe_trial


def main(folder,out):
    args = [sys.executable,str(Path(pe_trial.__file__)),str(folder),str(out),'--worker','indexed']
    state = {}
    wpr = shutil.which('wpr.exe')
    if wpr:
        status = subprocess.run([wpr,'-status'],capture_output=True,text=True)
        state['initial_status'] = (status.stdout+status.stderr).strip()
        if status.returncode==0 and 'not recording' in status.stdout.lower():
            start = subprocess.run([wpr,'-start','CPU','-start','FileIO','-filemode'],
                                   capture_output=True,text=True)
            state.update(start_exit=start.returncode,start_output=(start.stdout+start.stderr).strip())
            if start.returncode!=0 and '0x80070032' in state['start_output']:
                start = subprocess.run([wpr,'-start','GeneralProfile'],capture_output=True,text=True)
                state.update(fallback_exit=start.returncode,
                             fallback_output=(start.stdout+start.stderr).strip())
            if start.returncode==0:
                try:
                    state['traced_sample'] = json.loads(subprocess.check_output(args))
                finally:
                    etl = out/'archive.etl'
                    stop = subprocess.run([wpr,'-stop',str(etl)],capture_output=True,text=True)
                    state.update(stop_exit=stop.returncode,stop_output=(stop.stdout+stop.stderr).strip())
                    state['trace_bytes'] = etl.stat().st_size if etl.exists() else 0
    state['wpa'] = shutil.which('wpa.exe') or shutil.which('wpaexporter.exe')
    # Keep comparable timings separate from both profilers.
    profile = out/'archive-profile.pstats'
    state['python_sample'] = json.loads(subprocess.check_output([*args,'--profile',str(profile)]))
    pe_trial.archive.write(out/'profile.json',state)
    print('WPR:',state.get('start_exit','unavailable'),'trace bytes',state.get('trace_bytes',0),flush=True)


if __name__=='__main__':
    main(Path(sys.argv[1]).resolve(),Path(sys.argv[2]).resolve())
