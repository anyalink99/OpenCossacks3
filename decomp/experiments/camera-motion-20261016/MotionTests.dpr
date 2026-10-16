program MotionTests;
{$APPTYPE CONSOLE}
uses SysUtils,Math,CameraMotion;
var Checks:Integer;
    Camera,Target:TCamera;Manager:TPresetManager;Bounds:TVectorList;
    CameraTransform,TargetTransform,DirectionTransform,UpTransform:TFixtureTransform;
    Preset:TCameraPreset;
procedure Check(Value:Boolean;const LabelText:string);
begin Inc(Checks);if not Value then raise Exception.Create(LabelText);end;
procedure Near(Value,Expected:Double;const LabelText:string);
begin Check(Abs(Value-Expected)<0.0002,LabelText);end;
procedure Reset;
begin
 Camera.PropertyA:='';Camera.PropertyB:='';FillChar(Camera,SizeOf(Camera),0);
 FillChar(Target,SizeOf(Target),0);FillChar(Manager,SizeOf(Manager),0);
 FillChar(Bounds,SizeOf(Bounds),0);FillChar(CameraTransform,SizeOf(CameraTransform),0);
 FillChar(TargetTransform,SizeOf(TargetTransform),0);
 Camera.Transform:=@CameraTransform;Camera.Direction:=@DirectionTransform;Camera.Up:=@UpTransform;
 Target.Transform:=@TargetTransform;Camera.TargetObject:=@Target;Camera.Presets:=@Manager;
 Camera.Bounds:=@Bounds;FixtureTerrain:=10;FixtureOtherCalls:=0;FixtureBoundCalls:=0;
 FixtureContainsStart:=False;FixtureContainsDest:=False;FixtureIntersection:=False;
end;
procedure TestLayout;
begin
 Check(Integer(@Camera.Elapsed)-Integer(@Camera)=$130,'elapsed ABI');
 Check(Integer(@Camera.Moving)-Integer(@Camera)=$164,'moving ABI');
 Check(Integer(@Camera.Presets)-Integer(@Camera)=$E8,'manager ABI');
 Check(Integer(@Camera.SmoothRelative)-Integer(@Camera)=$300,'smooth ABI');
 Check(Integer(@Camera.Value3B0)-Integer(@Camera)=$3B0,'tail ABI');
 Check(Integer(@Manager.SmoothingTime)-Integer(@Manager)=$114,'time ABI');
end;
procedure TestApply;
begin
 Reset;Preset.Name:='Motion fixture';Preset.Target.X:=91;Preset.Target.Y:=12;Preset.Target.Z:=31;
 Preset.RelativePosition.X:=2;Preset.RelativePosition.Y:=3;Preset.RelativePosition.Z:=4;
 Preset.Direction.X:=5;Preset.Direction.Y:=6;Preset.Direction.Z:=7;
 Preset.Up.X:=8;Preset.Up.Y:=9;Preset.Up.Z:=10;
 Preset.FocalLength:=51;Preset.DepthOfView:=72;Preset.Factor50:=2;Preset.Step54:=0.4;
 Preset.Flag58:=True;Preset.Flag59:=True;Preset.Flag5A:=True;Preset.Flag5B:=True;
 Preset.Factor5C:=11;Preset.Factor60:=12;Preset.Factor64:=13;Preset.Factor68:=14;
 Preset.PropertyA:='alpha';Preset.PropertyB:='beta';Preset.Flag74:=True;Camera.Counter1DC:=99;
 Check(not ApplyCameraView(@Camera,nil),'nil apply');Check(ApplyCameraView(@Camera,@Preset),'apply');
 Check(Camera.Name=Preset.Name,'name');Near(Camera.SmoothTarget.X,91,'target snapshot');
 Near(Camera.SmoothRelative.Y,3,'relative snapshot');Near(DirectionTransform.Position.Z,7,'direction');
 Near(UpTransform.Position.X,8,'up');Near(Camera.FocalLength,51,'focal');Near(Camera.DepthOfView,72,'depth');
 Near(Camera.Factor1C0,2,'factor');Near(Camera.Factor1CC,11,'factor setter');Near(Camera.Factor1D8,14,'factor tail');
 Check(Camera.Mode1C8 and Camera.Mode1C9 and Camera.Mode1CA and Camera.Mode1CB and Camera.Mode1E0,'flags');
 Check((Camera.PropertyA='alpha') and (Camera.PropertyB='beta'),'managed strings');
 Check(Camera.Counter1DC=0,'counter');Check(FixtureOtherCalls=3,'three cancellation calls');
 Check(not Camera.Moving,'modes cancel movement');
end;
procedure TestStartAndNormalize;
var T,R:TVector3;
begin
 Reset;CameraTransform.Position.X:=2;TargetTransform.Position.X:=5;Camera.TargetDestination.X:=20;
 Camera.Elapsed:=7;Camera.Mode1C9:=True;Camera.Mode1CA:=True;Camera.Mode1CB:=True;Camera.Flag114:=True;
 Camera.FocalLength:=71;Camera.Value36C:=8;Camera.Value380:=9;Camera.Value394:=10;
 StartCameraMovement(@Camera,True);
 Check(Camera.Moving,'start moving');Near(Camera.Elapsed,0,'reset time');Near(Camera.RelativeStart.X,2,'start relative');
 Near(Camera.TargetStart.X,5,'start target');Check(not Camera.Flag114,'other movement cancel');
 Check(not (Camera.Mode1C9 or Camera.Mode1CA or Camera.Mode1CB),'cancel modes');Near(Camera.Value358,71,'initial focal');
 Near(Camera.Value378,8,'initial factor');Near(Camera.Value38C,9,'initial factor2');Near(Camera.Value3A0,10,'initial factor3');
 T.X:=10;T.Y:=20;T.Z:=30;R.X:=3;R.Y:=4;R.Z:=0;
 NormalizeRelative(@Camera,T,R);Near(Sqrt(Sqr(R.X)+Sqr(R.Y)+Sqr(R.Z)),0.1,'normalize length');
 Near(T.X+R.X,13,'preserve world X');Near(T.Y+R.Y,24,'preserve world Y');
 Camera.Elastic:=True;Camera.SmoothTarget.X:=1;Camera.SmoothTarget.Y:=12;Camera.MinTargetHeight:=5;
 Camera.Flags29C:=[0,4,9];StartCameraMovement(@Camera,False);
 Near(Camera.Value3AC,15,'elastic floor');Near(Camera.Value3B0,15,'elastic max');Near(Camera.Height294,2,'elastic height');
 Check(not (4 in Camera.Flags29C),'clear flag4');Check((0 in Camera.Flags29C) and (9 in Camera.Flags29C),'preserve flags');
 Camera.SmoothTarget.Y:=19;StartCameraMovement(@Camera,False);Near(Camera.Value3B0,19,'elastic max high');
end;
procedure TestTime;
var Duration,I,J:Integer;Delta,Expected:Double;
begin
 for J:=0 to 2 do begin
  case J of 0:Duration:=250;1:Duration:=1000;else Duration:=3000;end;
  Reset;Manager.SmoothingTime:=Duration;Camera.Moving:=True;
  Camera.RelativeDestination.X:=40;Camera.TargetDestination.X:=100;Camera.FocalLength:=3;Camera.Value35C:=3;
  Delta:=Duration/1000/20;
  for I:=1 to 20 do begin
   UpdateCameraMovement(@Camera,Delta);Expected:=-Cos(I/20*Pi)/2+0.5;
   Near(Camera.SmoothRelative.X,40*Expected,'relative cosine');Near(Camera.SmoothTarget.X,100*Expected,'target cosine');
   Near(Camera.Elapsed,I*Duration/1000/20,'elapsed');
  end;
  Check(not Camera.Moving,'endpoint stopped');Delta:=1;UpdateCameraMovement(@Camera,Delta);
  Near(Camera.Elapsed,Duration/1000,'idle time preserved');Near(Camera.SmoothTarget.X,100,'endpoint target');
  Reset;Manager.SmoothingTime:=Duration;Camera.Moving:=True;Camera.TargetDestination.X:=100;
  Delta:=Duration/1000*1.5;UpdateCameraMovement(@Camera,Delta);
  Near(Camera.Elapsed,Duration/1000,'overshoot clamp');Near(Camera.SmoothTarget.X,100,'overshoot endpoint');
  Check(not Camera.Moving,'overshoot stop');
 end;
 Reset;Camera.Moving:=False;Delta:=0.5;UpdateCameraMovement(@Camera,Delta);Near(Camera.Elapsed,0,'disabled');
 Reset;Manager.SmoothingTime:=1000;Camera.Moving:=True;Delta:=0;
 UpdateCameraMovement(@Camera,Delta);Check(not Camera.Moving,'near endpoint early stop');Near(Camera.Elapsed,1,'near time clamp');
 Reset;Manager.SmoothingTime:=1000;Camera.Moving:=True;Camera.Elastic:=True;Camera.SmoothTarget.Y:=12;
 Camera.TargetStart.Y:=12;Camera.TargetDestination.Y:=14;Camera.TargetDestination.X:=100;Delta:=0.5;
 UpdateCameraMovement(@Camera,Delta);Near(Camera.Height320,3,'elastic step height');
end;
procedure TestPrepare;
var T,D,R,S:TVector3;
begin
 Reset;FillChar(T,SizeOf(T),0);T.Y:=15;D:=T;D.Y:=20;R:=T;R.Y:=0;S:=R;
 Camera.Elastic:=True;Camera.MaxTargetHeight:=0;Camera.MinTargetHeight:=20;
 Camera.Value350:=0;Camera.Value354:=80;Camera.Value370:=1;Camera.Value374:=5;
 Camera.Value384:=2;Camera.Value388:=6;Camera.Value398:=3;Camera.Value39C:=7;
 PrepareInterpolation(@Camera,T,D,S,R);
 Near(Camera.Value358,20,'height source focal');Near(Camera.Value35C,40,'height target focal');
 Near(Camera.Value378,2,'height source factor');Near(Camera.Value37C,3,'height target factor');
 Near(Camera.Value38C,3,'height source factor2');Near(Camera.Value390,4,'height target factor2');
 Camera.Elastic:=False;Camera.MaxRelativeHeight:=0;Camera.MinRelativeHeight:=20;S.Y:=5;
 PrepareInterpolation(@Camera,T,D,S,R);Near(Camera.Value358,40,'relative source height');Near(Camera.Value35C,40,'relative target height');
 Camera.MinRelativeHeight:=0;PrepareInterpolation(@Camera,T,D,S,R);Near(Camera.Value358,80,'equal-range default');Near(Camera.Value37C,5,'equal-range factor');
end;
procedure TestBounds;
var S,D:TVector3;I:Integer;
begin
 Reset;FillChar(S,SizeOf(S),0);D:=S;D.X:=20;D.Y:=3;D.Z:=2;FixtureStartX:=0;
 BoundDestination(@Camera,S,D);Near(D.X,20,'empty bounds unchanged');Check(FixtureBoundCalls=0,'empty no contains');
 Bounds.Count:=4;FixtureContainsDest:=True;BoundDestination(@Camera,S,D);Near(D.X,20,'inside unchanged');
 FixtureContainsDest:=False;FixtureContainsStart:=True;FixtureIntersection:=True;
 FixtureIntersectX:=7;FixtureIntersectZ:=9;Camera.BoundInset:=0;
 BoundDestination(@Camera,S,D);Near(D.X,7,'intersection X');Near(D.Z,9,'intersection Z');Near(D.Y,3,'intersection preserves Y');
 D.X:=20;FixtureIntersection:=False;BoundDestination(@Camera,S,D);Near(D.X,20,'no intersection');
 FixtureContainsStart:=False;
 for I:=0 to 3 do begin FixtureVertices[I].X:=4-I;FixtureVertices[I].Y:=6+I;FixtureVertices[I].Z:=8+I;end;
 BoundDestination(@Camera,S,D);Near(D.X,1,'nearest edge X');Near(D.Y,9,'nearest edge Y');Near(D.Z,11,'nearest edge Z');
end;
begin
 try
  TestLayout;TestApply;TestStartAndNormalize;TestTime;TestPrepare;TestBounds;
  WriteLn('{"status":"passed","checks":',Checks,'}');
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
