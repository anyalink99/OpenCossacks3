"""Run the nine unchanged recovered bodies with named boundary fixtures."""
import argparse,json,re,shutil,subprocess,sys,time
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'));import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
def main():
    parser=argparse.ArgumentParser();parser.add_argument('--artifacts',type=Path);args=parser.parse_args()
    source=(OUT/'CameraMotion.pas').read_text(encoding='utf-8')
    declarations='''
type PFixtureTransform=^TFixtureTransform;TFixtureTransform=record Position:TVector3;end;
var FixtureTerrain:Single;FixtureOtherCalls,FixtureBoundCalls:Integer;
    FixtureContainsStart,FixtureContainsDest,FixtureIntersection:Boolean;
    FixtureStartX,FixtureIntersectX,FixtureIntersectZ:Single;
    FixtureVertices:array[0..3]of TVector3;
'''
    source=source.replace('interface\n','interface\nuses Math;\n',1)
    source=source.replace('procedure StartCameraMovement',declarations+'\nprocedure StartCameraMovement',1)
    boundaries={
     'GetPosition':'Result:=PFixtureTransform(A)^.Position;',
     'SetCoordinate':'case Index of 0:PFixtureTransform(A)^.Position.X:=Value;1:PFixtureTransform(A)^.Position.Y:=Value;2:PFixtureTransform(A)^.Position.Z:=Value;end;',
     'SetFocalLength':'A^.FocalLength:=Value;', 'SetDepthOfView':'A^.DepthOfView:=Value;',
     'SetFactor1CC':'A^.Factor1CC:=Value;', 'SetMode1C8':'A^.Mode1C8:=Value;',
     'StartOtherMovement':'Inc(FixtureOtherCalls);A^.Flag114:=Value;',
     'VectorDistance':'Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Y-B.Y)+Sqr(A.Z-B.Z));',
     'DistanceXZ':'Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Z-B.Z));',
     'TerrainHeight':'Result:=FixtureTerrain;', 'RelativeHeight':'Result:=FixtureTerrain+7;',
     'CameraHeight':'Result:=V.Y-FixtureTerrain;',
     'NormalizeVector':'var L:Single;begin L:=Sqrt(Sqr(V.X)+Sqr(V.Y)+Sqr(V.Z));if L<>0 then begin V.X:=V.X/L;V.Y:=V.Y/L;V.Z:=V.Z/L;end;end;',
     'ScaleVector':'V.X:=V.X*Factor;V.Y:=V.Y*Factor;V.Z:=V.Z*Factor;',
     'AddVector':'Result.X:=A.X+B.X;Result.Y:=A.Y+B.Y;Result.Z:=A.Z+B.Z;',
     'SubtractVector':'Result.X:=A.X-B.X;Result.Y:=A.Y-B.Y;Result.Z:=A.Z-B.Z;',
     'LerpVector':'Result.X:=A.X+(B.X-A.X)*Factor;Result.Y:=A.Y+(B.Y-A.Y)*Factor;Result.Z:=A.Z+(B.Z-A.Z)*Factor;',
     'VectorsNear':'Result:=(Abs(A.X-B.X)<Epsilon) and (Abs(A.Y-B.Y)<Epsilon) and (Abs(A.Z-B.Z)<Epsilon);',
     'Clamp':'if Value<Low then Result:=Low else if Value>High then Result:=High else Result:=Value;',
     'Shape':'Result:=Value;', 'Lerp':'Result:=A+(B-A)*Factor;',
     'ReadBoundVector':'V:=FixtureVertices[Index mod 4];',
     'InsideBounds':'Inc(FixtureBoundCalls);if V.X=FixtureStartX then Result:=FixtureContainsStart else Result:=FixtureContainsDest;',
     'IntersectSegments':'X:=FixtureIntersectX;Z:=FixtureIntersectZ;Result:=FixtureIntersection;',
     'SetVector':'V.X:=X;V.Y:=Y;V.Z:=Z;',
     'RotateVector':'var X,Z:Single;begin X:=V.X;Z:=V.Z;V.X:=X*Cos(Angle)+Z*Sin(Angle);V.Z:=-X*Sin(Angle)+Z*Cos(Angle);end;',
     'ScaledVector':'Result:=V;Result.X:=Result.X*Factor;Result.Y:=Result.Y*Factor;Result.Z:=Result.Z*Factor;',
     'ClosestPoints':'OnAB:=A;OnCD:=C;',
     'PointLineDistance':'Result:=Abs(Point.X-A.X);',
    }
    for name,body in boundaries.items():
        pattern=r'((?:function|procedure) '+re.escape(name)+r'\b[^\n]*?;)\s*begin[^\n]*?end;'
        def replacement(m):return m[1]+(body if body.startswith('var ') else 'begin '+body+'end;')
        source,n=re.subn(pattern,replacement,source);assert n==1,(name,n)
    scratch=ROOT/'.local'/('camera-motion-behavior-'+str(time.time_ns()));directory=scratch/'fixture';directory.mkdir(parents=True)
    (directory/'CameraMotion.pas').write_text(source,encoding='utf-8')
    shutil.copyfile(OUT/'MotionTests.dpr',directory/'Pilot.dpr')
    _,_,manifest,pins=p.inputs();settings=p.settings_for(manifest,'fixture');settings['output_image']='Pilot.exe'
    compile_pascal(scratch,settings)
    run=subprocess.run([str(directory/'build/Pilot.exe')],capture_output=True,text=True,timeout=15)
    if run.returncode:raise RuntimeError(run.stdout+run.stderr)
    result=json.loads(run.stdout);assert result['status']=='passed'
    report={'pins':pins,'source_sha256':p.sha((OUT/'CameraMotion.pas').read_bytes()),
     'fixture_source_sha256':p.sha((directory/'CameraMotion.pas').read_bytes()),
     'driver_sha256':p.sha((OUT/'MotionTests.dpr').read_bytes()),
     'executable_sha256':p.sha((directory/'build/Pilot.exe').read_bytes()),'result':result,
     'mocked_boundaries':boundaries,'scratch':str(directory),
     'scope':'Nine unchanged recovered Pascal bodies. Owned object fixtures; deterministic polygon/terrain/shape boundaries, no renderer or spontaneous game-frame claim.'}
    (OUT/'behavior-report.json').write_text(json.dumps(report,indent=2)+'\n')
    artifacts=args.artifacts or OUT/'behavior-fixture'
    if args.artifacts or not artifacts.exists():
        artifacts.mkdir(parents=True,exist_ok=False)
        for name in ('CameraMotion.pas','Pilot.dpr','build/Pilot.exe','build/Pilot.map','build/compiler.log'):
            dest=artifacts/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(directory/name,dest)
        (artifacts/'report.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(result))
if __name__=='__main__':main()
