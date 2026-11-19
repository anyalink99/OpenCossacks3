"""Observe the Delphi 7 behavior used as oracle by the workbench regressions."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess
from tempfile import TemporaryDirectory

import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D7 = ROOT/'decomp/recovered/tools/Delphi7'


def resource(value):
    def header(size,kind,name):
        return struct.pack('<IIHHHHIHHII',size,32,65535,kind,65535,name,0,0,0,0,0)
    return header(0,0,0)+header(len(value),10,314)+value+bytes(-len(value)%4)


def payload(path):
    pe = pefile.PE(data=path.read_bytes())
    directory = pe.DIRECTORY_ENTRY_RESOURCE
    for key in (10,314):
        child, = [e for e in directory.entries if e.id==key]
        directory = child.directory
    entry, = directory.entries
    row = entry.data.struct
    return pe.get_data(row.OffsetToData,row.Size)


def run():
    if not __debug__:
        raise RuntimeError('Compiler controls require assertions')
    with TemporaryDirectory(dir=ROOT/'.local') as tmp:
        base = Path(tmp)
        unit, entry = base/'units',base/'root'
        unit.mkdir()
        entry.mkdir()
        (entry/'Pilot.dpr').write_text("program Pilot; {$APPTYPE CONSOLE}\nuses Panel in '..\\units\\Panel.pas';\nbegin Writeln(Mask,' ',Width); end.\n")
        (unit/'Panel.pas').write_text("""unit Panel;
interface
function Mask:Integer;
function Width:Integer;
implementation
{$R *.res}
type TAligned = record A:Byte; B:Integer; end;
function Width:Integer; begin Result:=SizeOf(TAligned); end;
function Mask:Integer; begin Result:=0
{$IFOPT O+}+1{$ENDIF}{$IFOPT R+}+2{$ENDIF}{$IFOPT Q+}+4{$ENDIF}{$IFOPT B+}+8{$ENDIF}; end;
end.
""")
        (unit/'Pilot.res').write_bytes(resource(b'ROOT'))
        def build(flags):
            return subprocess.run([str(D7/'bin/DCC32.EXE'),'-B','-Q','-U'+str(D7/'lib'),
                                   '-R'+str(unit),*flags,'Pilot.dpr'],cwd=entry,capture_output=True)
        out = []
        for value,flags,expected in [
                (b'UNIT', ['-$O+','-$O-','-$R-','-$R+','-$Q+','-$B+','-$A8','-$A1'], '14 5'),
                (b'EDIT', ['-$O-','-$O+','-$R+','-$R-','-$Q-','-$B-','-$A1','-$A4'], '1 8')]:
            (unit/'Panel.res').write_bytes(resource(value))
            p = build(flags)
            if p.returncode:
                raise ValueError((p.stdout+p.stderr).decode('latin1'))
            exe = entry/'Pilot.exe'
            assert payload(exe)==value
            observed = subprocess.check_output([str(exe)],cwd=entry,text=True,timeout=10).strip()
            assert observed == expected, (observed,expected)
            out.append(dict(flags=flags,resource=value.decode(),switch_mask_and_record_size=observed))
        (unit/'Panel.res').unlink()
        p = build([])
        assert p.returncode and b'panel.res' in (p.stdout+p.stderr).lower()
        panel = unit/'Panel.pas'
        panel.write_text(panel.read_text().replace('{$R *.res}', '{$I PanelData.inc}'))
        (unit/'PanelData.inc').write_text('{$R *.res}')
        (unit/'PanelData.res').write_bytes(resource(b'INC!'))
        (unit/'Panel.res').write_bytes(resource(b'UNIT'))
        p = build([])
        if p.returncode:
            raise ValueError((p.stdout+p.stderr).decode('latin1'))
        selected = payload(entry/'Pilot.exe').decode()
        assert selected == 'UNIT'
        return dict(dcc_sha256=hashlib.sha256((D7/'bin/DCC32.EXE').read_bytes()).hexdigest(),
                    cases=out,missing_declaring_unit_resource_refused=True,nested_include_resource=selected)


if __name__ == '__main__':
    (HERE/'compiler-controls.json').write_text(json.dumps(run(),indent=2)+'\n')
