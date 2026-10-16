"""Execute trusted recovered Pascal with explicit, owned engine/RTL fixtures."""
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal


def main():
    source=(OUT/'CameraPresets.pas').read_text()
    source=source.replace('interface\n','interface\nuses SysUtils;\n',1)
    source=source.replace('\nfunction GetAbsolutePosition',
        '\ntype PPresetStorage=^TPresetStorage;TPresetStorage=array[0..255]of PCameraPreset;\n'
        'var TestRoot:PScriptRoot;TestMovementCount,TestNormalizeCount:Integer;\n'
        '\nfunction GetAbsolutePosition',1)
    boundaries={
      'GetDMScriptRoot':'Result:=TestRoot;',
      'NamesEqual':'Result:=SameText(A,B);',
      'ListGetItem':"if (Index<0) or (Index>=A^.Count) then raise Exception.Create('fixture list bounds');Result:=PPresetStorage(A^.Items)^[Index];",
      'ListAdd':"if A^.Count>=A^.Capacity then raise Exception.Create('fixture capacity');Result:=A^.Count;PPresetStorage(A^.Items)^[Result]:=Value;Inc(A^.Count);",
      'ListDelete':"if (Index<0) or (Index>=A^.Count) then raise Exception.Create('fixture delete bounds');Dec(A^.Count);Move(PPresetStorage(A^.Items)^[Index+1],PPresetStorage(A^.Items)^[Index],(A^.Count-Index)*4);",
      'TNativePresetManager.GetItem':'Result:=ListGetItem(PPresetManager(Self),Index);',
      'TNativePresetManager.DeleteItem':'ListDelete(PPresetManager(Self),Index);',
      'GetAbsolutePosition':'Result:=A^.Transform^.Vector;',
      'SetAbsolutePosition':'A^.Transform^.Vector:=Value;',
      'SetTransformVector':'A^.Vector:=Value;',
      'SetTransformPosition':'PTransform(A)^.Vector.X:=Value.X;PTransform(A)^.Vector.Y:=Value.Y;PTransform(A)^.Vector.Z:=Value.Z;',
      'SetFocalLength':'A^.FocalLength:=Value;',
      'StartCameraMovement':'A^.Moving:=Value;Inc(TestMovementCount);',
      'NormalizeElastic':'Inc(TestNormalizeCount);',
      'NormalizeFreeRotation':'Inc(TestNormalizeCount);',
      'ApplyCameraView':'''A^.TargetObject^.Transform^.Vector.X:=Value^.Target.X;
A^.TargetObject^.Transform^.Vector.Y:=Value^.Target.Y;A^.TargetObject^.Transform^.Vector.Z:=Value^.Target.Z;
A^.Transform^.Vector.X:=Value^.RelativePosition.X;A^.Transform^.Vector.Y:=Value^.RelativePosition.Y;
A^.Transform^.Vector.Z:=Value^.RelativePosition.Z;A^.FocalLength:=Value^.FocalLength;
A^.DepthOfView:=Value^.DepthOfView;Result:=True;''',
    }
    for name,body in boundaries.items():
        pattern=r'((?:function|procedure) '+re.escape(name)+r'[^\n]*?;)\s*begin[^\n]*?end;'
        source,count=re.subn(pattern,lambda m:m[1]+'begin '+body+'end;',source)
        assert count==1,(name,count)
    scratch=ROOT/'.local'/('camera-behavior-'+str(time.time_ns()))
    directory=scratch/'fixture';directory.mkdir(parents=True)
    (directory/'CameraPresets.pas').write_text(source)
    shutil.copyfile(OUT/'CameraTests.dpr',directory/'Pilot.dpr')
    _,_,manifest,pins=p.inputs()
    settings=p.settings_for(manifest,'fixture');settings['output_image']='Pilot.exe'
    compile_pascal(scratch,settings)
    executable=directory/'build/Pilot.exe'
    run=subprocess.run([str(executable)],capture_output=True,text=True,timeout=15)
    if run.returncode:raise RuntimeError(run.stdout+run.stderr)
    result=json.loads(run.stdout)
    assert result['status']=='passed' and result['checks']>=300
    report={'pins':pins,'source_sha256':p.sha((OUT/'CameraPresets.pas').read_bytes()),
            'fixture_source_sha256':p.sha((directory/'CameraPresets.pas').read_bytes()),
            'driver_sha256':p.sha((OUT/'CameraTests.dpr').read_bytes()),
            'executable_sha256':p.sha(executable.read_bytes()),'scratch':str(directory),
            'mocked_boundaries':boundaries,'result':result,
            'scope':'Owned object fixtures, real compiled Pascal and managed strings; no game startup, scene-graph transforms or real animation tested'}
    (OUT/'behavior-report.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(result))


if __name__=='__main__':main()
