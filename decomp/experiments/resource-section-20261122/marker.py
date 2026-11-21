"""Check whether ordinary output of the pinned Delphi compiler supplies the remaining record."""
import hashlib
from pathlib import Path
import shutil
import subprocess
import tempfile
import pefile

def value(data):
    with pefile.PE(data=data) as pe:
        for t in pe.DIRECTORY_ENTRY_RESOURCE.entries:
            if t.id!=10:continue
            for n in t.directory.entries:
                if str(n.name)=='DVCLAL':
                    entry,=n.directory.entries
                    s=entry.data.struct
                    return pe.get_data(s.OffsetToData,s.Size)
    return None

def check(rec,work,native):
    compiler=rec/'tools/Delphi7/bin/DCC32.EXE'
    expected=value(native)
    if len(expected)!=16:raise ValueError('Unexpected compiler record extent')
    results={}
    for name,units in [('Plain',''),('WithRTL','uses SysUtils;'),('WithForms','uses Forms;')]:
        with tempfile.TemporaryDirectory(dir=work) as tmp:
            folder=Path(tmp)
            for res in ('BUTTONS.RES','CONTROLS.RES','EXTDLGS.RES'):
                shutil.copyfile(rec/'pascal-fast-rtl-123'/res,folder/res)
            (folder/(name+'.dpr')).write_text(f'program {name};\n{units}\nbegin end.\n',encoding='ascii')
            result=subprocess.run([str(compiler),'-B','-Q','-U'+str(rec/'tools/Delphi7/lib'),name+'.dpr'],
                                  cwd=folder,capture_output=True)
            if result.returncode:raise ValueError(result.stdout.decode(errors='replace'))
            actual=value((folder/(name+'.exe')).read_bytes())
            results[name]=dict(size=len(actual) if actual else 0,identical=actual==expected)
    return results
