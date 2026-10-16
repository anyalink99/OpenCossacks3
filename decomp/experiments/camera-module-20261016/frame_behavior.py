"""Run the nine unchanged recovered bodies with named boundary fixtures."""
import argparse,json,re,shutil,subprocess,sys,time
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'));import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
def main():
    parser=argparse.ArgumentParser();parser.add_argument('--artifacts',type=Path);args=parser.parse_args()
    source=(OUT/'CameraFrame.pas').read_text(encoding='utf-8')
    declarations="""
var FixtureTerrain:Single;FixtureTracked,FixtureCell:PCameraFrame;
 FixtureVertices:array[0..31]of TVector3;FixtureInside:Boolean;FixtureClosest:TVector3;
 FixtureZones:array[0..3]of TBoundsZone;FixtureZoneCount:Integer;
"""
    source=source.replace('uses CameraMotion,CameraPresets;','uses CameraMotion,CameraPresets,Math;')
    source=source.replace('procedure ProgressCamera',declarations+'\nprocedure ProgressCamera',1)
    boundaries={
     'GetPosition':'Result:=PTransformData(A)^.Vector;',
     'SetPosition':'PTransformData(A)^.Vector:=V;',
     'SetFocalLength':'A^.FocalLength:=Value;',
     'Vector3':'Result.X:=X;Result.Y:=Y;Result.Z:=Z;',
     'MakeVector3':'Result.X:=X;Result.Y:=Y;Result.Z:=Z;',
     'BaseTerrainHeight':'Result:=FixtureTerrain;',
     'RoundCoordinate':'Result:=Round(Value);',
     'TerrainCell':'Result:=FixtureCell;',
     'CellHeight':'Result:=7;',
     'GetTerrain':'Result:=A;',
     'VectorLength2':'Result:=Sqrt(Sqr(X)+Sqr(Z));',
     'VectorLength':'Result:=Sqrt(Sqr(V.X)+Sqr(V.Y)+Sqr(V.Z));',
     'NormalizeInPlace':'var L:Single;begin L:=Sqrt(Sqr(A.X)+Sqr(A.Y)+Sqr(A.Z));if L<>0 then begin A.X:=A.X/L;A.Y:=A.Y/L;A.Z:=A.Z/L;end;end;',
     'NormalizeVector':'var L:Single;begin Result:=A;L:=Sqrt(Sqr(A.X)+Sqr(A.Y)+Sqr(A.Z));if L<>0 then begin Result.X:=A.X/L;Result.Y:=A.Y/L;Result.Z:=A.Z/L;end;end;',
     'ScaleVector':'Result.X:=A.X*Factor;Result.Y:=A.Y*Factor;Result.Z:=A.Z*Factor;',
     'AddVector':'Result.X:=A.X+B.X;Result.Y:=A.Y+B.Y;Result.Z:=A.Z+B.Z;',
     'SubtractVector':'Result.X:=A.X-B.X;Result.Y:=A.Y-B.Y;Result.Z:=A.Z-B.Z;',
     'LerpVector':'Result.X:=A.X+(B.X-A.X)*Factor;Result.Y:=A.Y+(B.Y-A.Y)*Factor;Result.Z:=A.Z+(B.Z-A.Z)*Factor;',
     'SlerpVector':'Result:=LerpVector(A,B,Factor);',
     'EqualVector':'Result:=(A.X=B.X) and (A.Y=B.Y) and (A.Z=B.Z);',
     'Clamp':'if Value<Low then Result:=Low else if Value>High then Result:=High else Result:=Value;',
     'Shape':'Result:=Value;', 'Lerp':'Result:=A+(B-A)*Factor;',
     'FloorValue':'Result:=Floor(Value);',
     'TrackedObject':'Result:=FixtureTracked;',
     'IsClassInstance':'Result:=True;',
     'UnitDirection':'Result.X:=1;Result.Y:=0;Result.Z:=0;',
     'NegateVector':'Result.X:=-A.X;Result.Y:=-A.Y;Result.Z:=-A.Z;',
     'RotateVector':'Result.X:=A.X*Cos(Angle)+A.Z*Sin(Angle);Result.Y:=A.Y;Result.Z:=-A.X*Sin(Angle)+A.Z*Cos(Angle);',
     'DotVector':'Result:=A.X*B.X+A.Y*B.Y+A.Z*B.Z;',
     'CrossVector':'Result.X:=A.Y*B.Z-A.Z*B.Y;Result.Y:=A.Z*B.X-A.X*B.Z;Result.Z:=A.X*B.Y-A.Y*B.X;',
     'GroundProbe':'Result:=False;',
     'Maximum':'if A>B then Result:=A else Result:=B;',
     'FollowUnitActive':'Result:=True;',
     'ReadBound':'Result:=FixtureVertices[Index];',
     'ClearBounds':'A^.Count:=0;',
     'AddBound':'FixtureVertices[A^.Count]:=V;Inc(A^.Count);',
     'DeleteBounds':'var I:Integer;begin for I:=Index to A^.Count-Count-1 do FixtureVertices[I]:=FixtureVertices[I+Count];A^.Count:=A^.Count-Count;end;',
     'WeightedVector':'Result.X:=A.X*FA+B.X*FB;Result.Y:=A.Y*FA+B.Y*FB;Result.Z:=A.Z*FA+B.Z*FB;',
     'DistanceVector':'Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Y-B.Y)+Sqr(A.Z-B.Z));',
     'AddVectorInPlace':'A:=AddVector(A,B);',
     'ScaleInPlace':'A:=ScaleVector(A,Factor);',
     'InsideBounds':'Result:=FixtureInside;',
     'ClosestPoint':'Nearest:=FixtureClosest;',
     'SceneDescendantCount':'Result:=0;',
     'ZoneCount':'Result:=FixtureZoneCount;',
     'ZoneAt':'Result:=@FixtureZones[Index];',
     'BoundedTarget':'Result:=TCameraFrameView(A).ComputeBoundedTarget;',

    }
    for name,body in boundaries.items():
        pattern=r'((?:function|procedure) '+re.escape(name)+r'\b[^\n]*?;)\s*begin[^\n]*?end;'
        def replacement(m):return m[1]+(body if body.startswith('var ') else 'begin '+body+'end;')
        source,n=re.subn(pattern,replacement,source);assert n==1,(name,n)
    scratch=ROOT/'.local'/('camera-frame-behavior-'+str(time.time_ns()));directory=scratch/'fixture';directory.mkdir(parents=True)
    (directory/'CameraFrame.pas').write_text(source,encoding='utf-8')
    shutil.copyfile(OUT/'FrameTests.dpr',directory/'Pilot.dpr')
    for unit in ['CameraMotion','CameraPresets']:shutil.copyfile(ROOT/'recovered'/('pascal-'+('camera-motion'if unit=='CameraMotion'else'camera-presets'))/(unit+'.pas'),directory/(unit+'.pas'))
    _,_,manifest,pins=p.inputs();settings=p.settings_for(manifest,'fixture');settings['output_image']='Pilot.exe'
    compile_pascal(scratch,settings)
    run=subprocess.run([str(directory/'build/Pilot.exe')],capture_output=True,text=True,timeout=15)
    if run.returncode:raise RuntimeError(run.stdout+run.stderr)
    result=json.loads(run.stdout);assert result['status']=='passed'
    report={'pins':pins,'source_sha256':p.sha((OUT/'CameraFrame.pas').read_bytes()),
     'fixture_source_sha256':p.sha((directory/'CameraFrame.pas').read_bytes()),
     'driver_sha256':p.sha((OUT/'FrameTests.dpr').read_bytes()),
     'executable_sha256':p.sha((directory/'build/Pilot.exe').read_bytes()),'result':result,
     'mocked_boundaries':boundaries,'scratch':str(directory),
     'scope':'Recovered frame/update Pascal bodies with deterministic named terrain/vector/native-boundary fixtures; no renderer or spontaneous game-frame claim.'}
    (OUT/'frame-final-behavior-report.json').write_text(json.dumps(report,indent=2)+'\n')
    artifacts=args.artifacts or OUT/'frame-final-behavior-fixture'
    if args.artifacts or not artifacts.exists():
        artifacts.mkdir(parents=True,exist_ok=False)
        for name in ('CameraFrame.pas','CameraMotion.pas','CameraPresets.pas','Pilot.dpr','build/Pilot.exe','build/Pilot.map','build/compiler.log'):
            dest=artifacts/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(directory/name,dest)
        (artifacts/'report.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(result))
if __name__=='__main__':main()
