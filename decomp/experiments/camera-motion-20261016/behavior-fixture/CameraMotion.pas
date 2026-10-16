unit CameraMotion;
interface
uses Math;
type
  TVector3=record X,Y,Z:Single;end;
  PTransform=Pointer;
  PCamera=^TCamera;
  PPresetManager=^TPresetManager;
  TPresetManager=packed record Pad:array[0..$113]of Byte;SmoothingTime:Single;end;
  PVectorList=^TVectorList;
  TVectorList=packed record Pad:array[0..7]of Byte;Count:Integer;end;
  PCameraPreset=^TCameraPreset;
  TCameraPreset=packed record
    Name:string[20];Pad15:array[0..2]of Byte;
    Target,RelativePosition,Direction,Up:TVector3;
    FocalLength,DepthOfView,Factor50,Step54:Single;
    Flag58,Flag59,Flag5A,Flag5B:Boolean;
    Factor5C,Factor60,Factor64,Factor68:Single;
    PropertyA,PropertyB:AnsiString;Flag74:Boolean;
  end;
  TCamera = packed record
    Pad000:array[0..67]of Byte;
    Transform:PTransform; { +$044 }
    Direction:PTransform; { +$048 }
    Up:PTransform; { +$04C }
    Pad050:array[0..79]of Byte;
    FocalLength:Single; { +$0A0 }
    DepthOfView:Single; { +$0A4 }
    Pad0A8:array[0..11]of Byte;
    TargetObject:PCamera; { +$0B4 }
    Pad0B8:array[0..47]of Byte;
    Presets:PPresetManager; { +$0E8 }
    Name:string[20]; { +$0EC }
    Pad101:array[0..18]of Byte;
    Flag114:Boolean; { +$114 }
    Pad115:array[0..26]of Byte;
    Elapsed:Single; { +$130 }
    RelativeStart:TVector3; { +$134 }
    TargetStart:TVector3; { +$140 }
    RelativeDestination:TVector3; { +$14C }
    TargetDestination:TVector3; { +$158 }
    Moving:Boolean; { +$164 }
    Pad165:array[0..90]of Byte;
    Factor1C0:Single; { +$1C0 }
    Step1C4:Single; { +$1C4 }
    Mode1C8:Boolean; { +$1C8 }
    Mode1C9:Boolean; { +$1C9 }
    Mode1CA:Boolean; { +$1CA }
    Mode1CB:Boolean; { +$1CB }
    Factor1CC:Single; { +$1CC }
    Factor1D0:Single; { +$1D0 }
    Factor1D4:Single; { +$1D4 }
    Factor1D8:Single; { +$1D8 }
    Counter1DC:Integer; { +$1DC }
    Mode1E0:Boolean; { +$1E0 }
    Pad1E1:array[0..2]of Byte;
    PropertyA:AnsiString; { +$1E4 }
    PropertyB:AnsiString; { +$1E8 }
    Pad1EC:array[0..23]of Byte;
    MinRelativeHeight:Single; { +$204 }
    MaxRelativeHeight:Single; { +$208 }
    MinTargetHeight:Single; { +$20C }
    MaxTargetHeight:Single; { +$210 }
    Pad214:array[0..87]of Byte;
    Flag26C:Boolean; { +$26C }
    Pad26D:array[0..38]of Byte;
    Height294:Single; { +$294 }
    HeightOffset:Single; { +$298 }
    Flags29C:set of 0..15; { +$29C }
    Pad29E:array[0..97]of Byte;
    SmoothRelative:TVector3; { +$300 }
    SmoothTarget:TVector3; { +$30C }
    Pad318:array[0..3]of Byte;
    Bounded:Boolean; { +$31C }
    Pad31D:array[0..1]of Byte;
    Elastic:Boolean; { +$31F }
    Height320:Single; { +$320 }
    Pad324:array[0..15]of Byte;
    Bounds:PVectorList; { +$334 }
    Pad338:array[0..11]of Byte;
    BoundInset:Single; { +$344 }
    Pad348:array[0..7]of Byte;
    Value350:Single; { +$350 }
    Value354:Single; { +$354 }
    Value358:Single; { +$358 }
    Value35C:Single; { +$35C }
    Value360:Single; { +$360 }
    Value364:Single; { +$364 }
    Value368:Single; { +$368 }
    Value36C:Single; { +$36C }
    Value370:Single; { +$370 }
    Value374:Single; { +$374 }
    Value378:Single; { +$378 }
    Value37C:Single; { +$37C }
    Value380:Single; { +$380 }
    Value384:Single; { +$384 }
    Value388:Single; { +$388 }
    Value38C:Single; { +$38C }
    Value390:Single; { +$390 }
    Value394:Single; { +$394 }
    Value398:Single; { +$398 }
    Value39C:Single; { +$39C }
    Value3A0:Single; { +$3A0 }
    Value3A4:Single; { +$3A4 }
    Value3A8:Single; { +$3A8 }
    Value3AC:Single; { +$3AC }
    Value3B0:Single; { +$3B0 }
  end;

type PFixtureTransform=^TFixtureTransform;TFixtureTransform=record Position:TVector3;end;
var FixtureTerrain:Single;FixtureOtherCalls,FixtureBoundCalls:Integer;
    FixtureContainsStart,FixtureContainsDest,FixtureIntersection:Boolean;
    FixtureStartX,FixtureIntersectX,FixtureIntersectZ:Single;
    FixtureVertices:array[0..3]of TVector3;

procedure StartCameraMovement(A:PCamera;Value:Boolean);
procedure UpdateCameraMovement(A:PCamera;var DeltaTime:Double);
function ApplyCameraView(A:PCamera;Value:PCameraPreset):Boolean;
procedure SetMode1C9(A:PCamera;Value:Boolean);
procedure SetMode1CA(A:PCamera;Value:Boolean);
procedure SetMode1CB(A:PCamera;Value:Boolean);
procedure NormalizeRelative(A:PCamera;var Target,Relative:TVector3);
procedure PrepareInterpolation(A:PCamera;const TargetStart,TargetDest,RelativeStart,RelativeDest:TVector3);
procedure BoundDestination(A:PCamera;const Start:TVector3;var Dest:TVector3);
function GetPosition(A:PTransform):TVector3;
procedure SetCoordinate(A:PTransform;Index:Integer;Value:Single);
procedure SetFocalLength(A:PCamera;Value:Single);
procedure SetDepthOfView(A:PCamera;Value:Single);
procedure SetFactor1CC(A:PCamera;Value:Single);
procedure SetMode1C8(A:PCamera;Value:Boolean);
procedure StartOtherMovement(A:PCamera;Value:Boolean);
function VectorDistance(const A,B:TVector3):Extended;
function DistanceXZ(const A,B:TVector3):Single;
function TerrainHeight(A:PCamera;X,Z:Single):Single;
function RelativeHeight(A:PCamera;X,Z:Single):Single;
function CameraHeight(A:PCamera;const V:TVector3):Single;
procedure NormalizeVector(var V:TVector3);
procedure ScaleVector(var V:TVector3;Factor:Single);
function AddVector(const A,B:TVector3):TVector3;
function SubtractVector(const A,B:TVector3):TVector3;
function LerpVector(const A,B:TVector3;Factor:Single):TVector3;
function VectorsNear(const A,B:TVector3;Epsilon:Single):Boolean;
function Clamp(Value,Low,High:Single):Single;
function Shape(Value,Factor:Single):Single;
function Lerp(A,B,Factor:Single):Single;
procedure ReadBoundVector(A:PVectorList;Index:Integer;var V:TVector3);
function InsideBounds(A:PVectorList;const V:TVector3):Boolean;
function IntersectSegments(var X,Z:Single;AX,AZ,BX,BZ,CX,CZ,DX,DZ:Single):Boolean;
procedure SetVector(var V:TVector3;X,Y,Z:Single);
procedure RotateVector(var V:TVector3;Angle:Single);
function ScaledVector(const V:TVector3;Factor:Single):TVector3;
procedure ClosestPoints(const A,B,C,D:TVector3;var OnAB,OnCD:TVector3);
function PointLineDistance(const Point,A,B:TVector3):Single;
implementation
procedure ReadBoundVector(A:PVectorList;Index:Integer;var V:TVector3);begin V:=FixtureVertices[Index mod 4];end;
function InsideBounds(A:PVectorList;const V:TVector3):Boolean;begin Inc(FixtureBoundCalls);if V.X=FixtureStartX then Result:=FixtureContainsStart else Result:=FixtureContainsDest;end;
function IntersectSegments(var X,Z:Single;AX,AZ,BX,BZ,CX,CZ,DX,DZ:Single):Boolean;begin X:=FixtureIntersectX;Z:=FixtureIntersectZ;Result:=FixtureIntersection;end;
procedure SetVector(var V:TVector3;X,Y,Z:Single);begin V.X:=X;V.Y:=Y;V.Z:=Z;end;
procedure RotateVector(var V:TVector3;Angle:Single);var X,Z:Single;begin X:=V.X;Z:=V.Z;V.X:=X*Cos(Angle)+Z*Sin(Angle);V.Z:=-X*Sin(Angle)+Z*Cos(Angle);end;
function ScaledVector(const V:TVector3;Factor:Single):TVector3;begin Result:=V;Result.X:=Result.X*Factor;Result.Y:=Result.Y*Factor;Result.Z:=Result.Z*Factor;end;
procedure ClosestPoints(const A,B,C,D:TVector3;var OnAB,OnCD:TVector3);begin OnAB:=A;OnCD:=C;end;
function PointLineDistance(const Point,A,B:TVector3):Single;begin Result:=Abs(Point.X-A.X);end;
{ Compiler-only boundaries: no source credit; never install these placeholders. }
function GetPosition(A:PTransform):TVector3;begin Result:=PFixtureTransform(A)^.Position;end;
procedure SetCoordinate(A:PTransform;Index:Integer;Value:Single);begin case Index of 0:PFixtureTransform(A)^.Position.X:=Value;1:PFixtureTransform(A)^.Position.Y:=Value;2:PFixtureTransform(A)^.Position.Z:=Value;end;end;
procedure SetFocalLength(A:PCamera;Value:Single);begin A^.FocalLength:=Value;end;
procedure SetDepthOfView(A:PCamera;Value:Single);begin A^.DepthOfView:=Value;end;
procedure SetFactor1CC(A:PCamera;Value:Single);begin A^.Factor1CC:=Value;end;
procedure SetMode1C8(A:PCamera;Value:Boolean);begin A^.Mode1C8:=Value;end;
procedure StartOtherMovement(A:PCamera;Value:Boolean);begin Inc(FixtureOtherCalls);A^.Flag114:=Value;end;
function VectorDistance(const A,B:TVector3):Extended;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Y-B.Y)+Sqr(A.Z-B.Z));end;
function DistanceXZ(const A,B:TVector3):Single;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Z-B.Z));end;
function TerrainHeight(A:PCamera;X,Z:Single):Single;begin Result:=FixtureTerrain;end;
function RelativeHeight(A:PCamera;X,Z:Single):Single;begin Result:=FixtureTerrain+7;end;
function CameraHeight(A:PCamera;const V:TVector3):Single;begin Result:=V.Y-FixtureTerrain;end;
procedure NormalizeVector(var V:TVector3);var L:Single;begin L:=Sqrt(Sqr(V.X)+Sqr(V.Y)+Sqr(V.Z));if L<>0 then begin V.X:=V.X/L;V.Y:=V.Y/L;V.Z:=V.Z/L;end;end;
procedure ScaleVector(var V:TVector3;Factor:Single);begin V.X:=V.X*Factor;V.Y:=V.Y*Factor;V.Z:=V.Z*Factor;end;
function AddVector(const A,B:TVector3):TVector3;begin Result.X:=A.X+B.X;Result.Y:=A.Y+B.Y;Result.Z:=A.Z+B.Z;end;
function SubtractVector(const A,B:TVector3):TVector3;begin Result.X:=A.X-B.X;Result.Y:=A.Y-B.Y;Result.Z:=A.Z-B.Z;end;
function LerpVector(const A,B:TVector3;Factor:Single):TVector3;begin Result.X:=A.X+(B.X-A.X)*Factor;Result.Y:=A.Y+(B.Y-A.Y)*Factor;Result.Z:=A.Z+(B.Z-A.Z)*Factor;end;
function VectorsNear(const A,B:TVector3;Epsilon:Single):Boolean;begin Result:=(Abs(A.X-B.X)<Epsilon) and (Abs(A.Y-B.Y)<Epsilon) and (Abs(A.Z-B.Z)<Epsilon);end;
function Clamp(Value,Low,High:Single):Single;begin if Value<Low then Result:=Low else if Value>High then Result:=High else Result:=Value;end;
function Shape(Value,Factor:Single):Single;begin Result:=Value;end;
function Lerp(A,B,Factor:Single):Single;begin Result:=A+(B-A)*Factor;end;
procedure SetMode1C9(A:PCamera;Value:Boolean);
begin
 if Value then begin StartCameraMovement(A,False);StartOtherMovement(A,False);end;
 A^.Mode1C9:=Value;
end;
procedure SetMode1CA(A:PCamera;Value:Boolean);
begin
 if Value then begin StartCameraMovement(A,False);StartOtherMovement(A,False);end;
 A^.Mode1CA:=Value;
end;
procedure SetMode1CB(A:PCamera;Value:Boolean);
begin
 if Value then begin StartCameraMovement(A,False);StartOtherMovement(A,False);end;
 A^.Mode1CB:=Value;
end;
function ApplyCameraView(A:PCamera;Value:PCameraPreset):Boolean;
begin
 if Value<>nil then begin
  A^.Name:=Value^.Name;
  SetCoordinate(A^.TargetObject^.Transform,0,Value^.Target.X);
  SetCoordinate(A^.TargetObject^.Transform,1,Value^.Target.Y);
  SetCoordinate(A^.TargetObject^.Transform,2,Value^.Target.Z);
  A^.SmoothTarget:=GetPosition(A^.TargetObject^.Transform);
  SetCoordinate(A^.Transform,0,Value^.RelativePosition.X);
  SetCoordinate(A^.Transform,1,Value^.RelativePosition.Y);
  SetCoordinate(A^.Transform,2,Value^.RelativePosition.Z);
  A^.SmoothRelative:=GetPosition(A^.Transform);
  SetCoordinate(A^.Direction,0,Value^.Direction.X);
  SetCoordinate(A^.Direction,1,Value^.Direction.Y);
  SetCoordinate(A^.Direction,2,Value^.Direction.Z);
  SetCoordinate(A^.Up,0,Value^.Up.X);
  SetCoordinate(A^.Up,1,Value^.Up.Y);
  SetCoordinate(A^.Up,2,Value^.Up.Z);
  SetFocalLength(A,Value^.FocalLength);SetDepthOfView(A,Value^.DepthOfView);
  A^.Factor1C0:=Value^.Factor50;A^.Step1C4:=Value^.Step54;
  SetMode1C8(A,Value^.Flag58);SetMode1C9(A,Value^.Flag59);
  SetMode1CA(A,Value^.Flag5A);SetMode1CB(A,Value^.Flag5B);
  SetFactor1CC(A,Value^.Factor5C);
  A^.Factor1D0:=Value^.Factor60;A^.Factor1D4:=Value^.Factor64;A^.Factor1D8:=Value^.Factor68;
  A^.PropertyA:=Value^.PropertyA;A^.PropertyB:=Value^.PropertyB;
  A^.Mode1E0:=Value^.Flag74;A^.Counter1DC:=0;
  Result:=True;
 end else Result:=False;
end;
procedure StartCameraMovement(A:PCamera;Value:Boolean);
var Height:Single;NearlySameTarget:Boolean;Temp:TVector3;
begin
 if Value then begin
  A^.Flag114:=False;
  SetMode1C9(A,False);SetMode1CA(A,False);SetMode1CB(A,False);
  if VectorDistance(A^.TargetStart,A^.TargetDestination)<0.000001 then NearlySameTarget:=True else NearlySameTarget:=False;
  A^.Elapsed:=0;
  A^.RelativeStart:=GetPosition(A^.Transform);
  A^.TargetStart:=GetPosition(A^.TargetObject^.Transform);
  PrepareInterpolation(A,A^.TargetStart,A^.TargetDestination,A^.RelativeStart,A^.RelativeDestination);
  if not NearlySameTarget then begin
   A^.Value358:=A^.FocalLength;A^.Value378:=A^.Value36C;
   A^.Value38C:=A^.Value380;A^.Value3A0:=A^.Value394;
  end;
  if A^.Elastic then begin
   NormalizeRelative(A,A^.TargetStart,A^.RelativeStart);
   NormalizeRelative(A,A^.TargetDestination,A^.RelativeDestination);
  end;
  if A^.Bounded then begin
   Temp:=A^.TargetDestination;
   BoundDestination(A,A^.TargetStart,Temp);
   if DistanceXZ(A^.TargetDestination,Temp)>0.000001 then begin
    Height:=TerrainHeight(A,Temp.X,Temp.Z);
    Temp.Y:=Height+A^.HeightOffset;
    A^.TargetDestination:=Temp;
    if not A^.Flag26C then begin
     if A^.Elastic then begin
      Temp:=A^.RelativeDestination;NormalizeVector(Temp);ScaleVector(Temp,0.1);
      A^.RelativeDestination:=Temp;
     end else begin
      Height:=TerrainHeight(A,A^.TargetDestination.X+A^.RelativeDestination.X,A^.TargetDestination.Z+A^.RelativeDestination.Z);
      A^.RelativeDestination.Y:=Height+2;
     end;
    end else if not A^.Elastic then
     A^.RelativeDestination.Y:=RelativeHeight(A,A^.RelativeDestination.X,A^.RelativeDestination.Z);
   end;
  end;
 end else if A^.Elastic then begin
  Height:=TerrainHeight(A,A^.SmoothTarget.X,A^.SmoothTarget.Z);
  A^.Value3AC:=Height+A^.MinTargetHeight;
  A^.Value3B0:=A^.Value3AC;
  if A^.SmoothTarget.Y>A^.Value3AC then A^.Value3B0:=A^.SmoothTarget.Y
  else A^.Value3B0:=A^.Value3AC;
  A^.Flags29C:=A^.Flags29C-[4];
  A^.Height294:=A^.SmoothTarget.Y-Height;
 end;
 A^.Moving:=Value;
end;
procedure UpdateCameraMovement(A:PCamera;var DeltaTime:Double);
begin
 if A^.Moving then begin
  A^.Elapsed:=A^.Elapsed+DeltaTime;
  if A^.Elapsed>A^.Presets^.SmoothingTime/1000 then begin
   A^.Elapsed:=A^.Presets^.SmoothingTime/1000;StartCameraMovement(A,False);
  end;
  A^.SmoothRelative:=LerpVector(A^.RelativeStart,A^.RelativeDestination,-Cos(A^.Elapsed/(A^.Presets^.SmoothingTime/1000)*Pi)/2+0.5);
  if A^.Bounded then BoundDestination(A,A^.TargetStart,A^.TargetDestination);
  A^.SmoothTarget:=LerpVector(A^.TargetStart,A^.TargetDestination,-Cos(A^.Elapsed/(A^.Presets^.SmoothingTime/1000)*Pi)/2+0.5);
  if VectorsNear(A^.SmoothRelative,A^.RelativeDestination,0.0033) and
     VectorsNear(A^.SmoothTarget,A^.TargetDestination,0.0033) and
     (Abs(A^.FocalLength-A^.Value35C)<0.0033) then begin
   A^.Elapsed:=A^.Presets^.SmoothingTime/1000;StartCameraMovement(A,False);
  end;
  if A^.Elastic then A^.Height320:=CameraHeight(A,A^.SmoothTarget);
 end;
end;
procedure NormalizeRelative(A:PCamera;var Target,Relative:TVector3);
var Sum,Temp:TVector3;
begin
 Sum:=AddVector(Target,Relative);
 Temp:=Relative;NormalizeVector(Temp);ScaleVector(Temp,0.1);Relative:=Temp;
 Target:=SubtractVector(Sum,Relative);
end;
procedure PrepareInterpolation(A:PCamera;const TargetStart,TargetDest,RelativeStart,RelativeDest:TVector3);
var Height,Y,Low,High,Factor,Shaped:Single;
begin
 if A^.Elastic then begin
  Height:=TerrainHeight(A,TargetStart.X,TargetStart.Z);
  Low:=Height+A^.MaxTargetHeight;
  High:=Height+A^.MinTargetHeight;
  if Low<High then begin
   Y:=TargetStart.Y;Y:=Clamp(Y,Low,High);Factor:=(Y-Low)/(High-Low);
   Shaped:=Shape(Factor,A^.Value360);
   A^.Value358:=Lerp(A^.Value350,A^.Value354,Shaped);
   Shaped:=Shape(Factor,A^.Value368);
   A^.Value378:=Lerp(A^.Value370,A^.Value374,Shaped);
   A^.Value38C:=Lerp(A^.Value384,A^.Value388,Shaped);
   A^.Value3A0:=Lerp(A^.Value398,A^.Value39C,Shaped);
  end else begin
   A^.Value358:=A^.Value354;A^.Value378:=A^.Value374;
   A^.Value38C:=A^.Value388;A^.Value3A0:=A^.Value39C;
  end;
  Height:=TerrainHeight(A,TargetDest.X,TargetDest.Z);
  Low:=Height+A^.MaxTargetHeight;
  High:=Height+A^.MinTargetHeight;
  if Low<High then begin
   Y:=TargetDest.Y;Y:=Clamp(Y,Low,High);Factor:=(Y-Low)/(High-Low);
   Shaped:=Shape(Factor,A^.Value360);
   A^.Value35C:=Lerp(A^.Value350,A^.Value354,Shaped);
   Shaped:=Shape(Factor,A^.Value368);
   A^.Value37C:=Lerp(A^.Value370,A^.Value374,Shaped);
   A^.Value390:=Lerp(A^.Value384,A^.Value388,Shaped);
   A^.Value3A4:=Lerp(A^.Value398,A^.Value39C,Shaped);
  end else begin
   A^.Value35C:=A^.Value354;A^.Value37C:=A^.Value374;
   A^.Value390:=A^.Value388;A^.Value3A4:=A^.Value39C;
  end;
 end else begin
  Height:=TerrainHeight(A,TargetStart.X+RelativeStart.X,TargetStart.Z+RelativeStart.Z);
  Low:=Height+A^.MaxRelativeHeight;
  High:=Height+A^.MinRelativeHeight;
  if Low<High then begin
   Y:=TargetStart.Y+RelativeStart.Y;Y:=Clamp(Y,Low,High);Factor:=(Y-Low)/(High-Low);
   Shaped:=Shape(Factor,A^.Value360);
   A^.Value358:=Lerp(A^.Value350,A^.Value354,Shaped);
   Shaped:=Shape(Factor,A^.Value368);
   A^.Value378:=Lerp(A^.Value370,A^.Value374,Shaped);
   A^.Value38C:=Lerp(A^.Value384,A^.Value388,Shaped);
   A^.Value3A0:=Lerp(A^.Value398,A^.Value39C,Shaped);
  end else begin
   A^.Value358:=A^.Value354;A^.Value378:=A^.Value374;
   A^.Value38C:=A^.Value388;A^.Value3A0:=A^.Value39C;
  end;
  Height:=TerrainHeight(A,TargetDest.X+RelativeDest.X,TargetDest.Z+RelativeDest.Z);
  Low:=Height+A^.MaxRelativeHeight;
  High:=Height+A^.MinRelativeHeight;
  if Low<High then begin
   Y:=TargetDest.Y+RelativeDest.Y;Y:=Clamp(Y,Low,High);Factor:=(Y-Low)/(High-Low);
   Shaped:=Shape(Factor,A^.Value360);
   A^.Value35C:=Lerp(A^.Value350,A^.Value354,Shaped);
   Shaped:=Shape(Factor,A^.Value368);
   A^.Value37C:=Lerp(A^.Value370,A^.Value374,Shaped);
   A^.Value390:=Lerp(A^.Value384,A^.Value388,Shaped);
   A^.Value3A4:=Lerp(A^.Value398,A^.Value39C,Shaped);
  end else begin
   A^.Value35C:=A^.Value354;A^.Value37C:=A^.Value374;
   A^.Value390:=A^.Value388;A^.Value3A4:=A^.Value39C;
  end;
 end;
end;
procedure BoundDestination(A:PCamera;const Start:TVector3;var Dest:TVector3);
var X,Z,BestDistance:Single;N,I:Integer;Unused,Point,Chosen,EdgeA,EdgeB,Side:TVector3;
begin
 if A^.Bounds^.Count>0 then begin
  N:=A^.Bounds^.Count;
  if not InsideBounds(A^.Bounds,Dest) then begin
   if InsideBounds(A^.Bounds,Start) then begin
    for I:=0 to N-1 do begin
     ReadBoundVector(A^.Bounds,I,EdgeA);
     ReadBoundVector(A^.Bounds,(I+1) mod N,EdgeB);
     if IntersectSegments(X,Z,EdgeA.X,EdgeA.Z,EdgeB.X,EdgeB.Z,Start.X,Start.Z,Dest.X,Dest.Z) then begin
      SetVector(Chosen,X,0,Z);
      Side:=SubtractVector(EdgeA,EdgeB);
      RotateVector(Side,-Pi/2);
      Chosen:=AddVector(Chosen,ScaledVector(Side,A^.BoundInset));
      Dest.X:=Chosen.X;Dest.Z:=Chosen.Z;Exit;
     end;
    end;
   end else begin
    BestDistance:=3.4e38;
    for I:=0 to N-1 do begin
     ReadBoundVector(A^.Bounds,I,EdgeA);
     ReadBoundVector(A^.Bounds,(I+1) mod N,EdgeB);
     ClosestPoints(Start,Dest,EdgeA,EdgeB,Unused,Point);
     if PointLineDistance(Point,Start,Dest)<BestDistance then begin
      BestDistance:=PointLineDistance(Point,Start,Dest);Chosen:=Point;
     end;
    end;
    Dest:=Chosen;
   end;
  end;
 end;
end;
end.
