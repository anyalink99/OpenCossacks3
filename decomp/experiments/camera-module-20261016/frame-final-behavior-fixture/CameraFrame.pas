unit CameraFrame;
interface
uses CameraMotion,CameraPresets,Math;
type
  TVector3=CameraMotion.TVector3;PVector3=^TVector3;
  TVector4=record X,Y,Z,W:Single;end;
  PCameraPreset=CameraPresets.PCameraPreset;
  PTransform=Pointer;
  PCameraFrame=^TCameraFrame;
  PMotionManager=^TMotionManager;
  TMotionManager=packed record
    Pad000:array[0..$10B]of Byte;Context:Pointer;Smoothing:Boolean;
    Pad111:array[0..2]of Byte;SmoothingTime:Single;
  end;
  PVectorList=^TVectorList;
  TVectorList=packed record Pad:array[0..7]of Byte;Count:Integer;end;
  PTransformData=^TTransformData;TTransformData=packed record Pad:array[0..$1B]of Byte;Vector:TVector3;end;
  TProgressTime=record DeltaTime,NewTime:Double;end;
  TCameraFrame=packed record
    Value000:Single; { +$000 }
    Value004:Single; { +$004 }
    Value008:Single; { +$008 }
    Value00C:Single; { +$00C }
    Value010:Single; { +$010 }
    Value014:Single; { +$014 }
    Value018:Single; { +$018 }
    Value01C:Single; { +$01C }
    Value020:Single; { +$020 }
    Value024:Single; { +$024 }
    Value028:Single; { +$028 }
    Value02C:Single; { +$02C }
    Value030:Single; { +$030 }
    Value034:Single; { +$034 }
    Value038:Single; { +$038 }
    Value03C:Single; { +$03C }
    Value040:Single; { +$040 }
    Transform:PTransform; { +$044 }
    Direction:PTransform; { +$048 }
    Up:PTransform; { +$04C }
    Value050:Single; { +$050 }
    Value054:Single; { +$054 }
    Value058:Single; { +$058 }
    Value05C:Single; { +$05C }
    Value060:Single; { +$060 }
    Value064:Single; { +$064 }
    Value068:Single; { +$068 }
    Value06C:Single; { +$06C }
    Value070:Single; { +$070 }
    Value074:Single; { +$074 }
    Value078:Single; { +$078 }
    Value07C:Single; { +$07C }
    Value080:Single; { +$080 }
    Value084:Single; { +$084 }
    Value088:Single; { +$088 }
    Value08C:Single; { +$08C }
    Value090:Single; { +$090 }
    Value094:Single; { +$094 }
    Value098:Single; { +$098 }
    Value09C:Single; { +$09C }
    FocalLength:Single; { +$0A0 }
    DepthOfView:Single; { +$0A4 }
    Value0A8:Single; { +$0A8 }
    Value0AC:Single; { +$0AC }
    Value0B0:Single; { +$0B0 }
    TargetObject:PCameraFrame; { +$0B4 }
    Value0B8:Single; { +$0B8 }
    Value0BC:Single; { +$0BC }
    Value0C0:Single; { +$0C0 }
    Value0C4:Single; { +$0C4 }
    Value0C8:Single; { +$0C8 }
    Value0CC:Single; { +$0CC }
    Value0D0:Single; { +$0D0 }
    Value0D4:Single; { +$0D4 }
    Value0D8:Single; { +$0D8 }
    Value0DC:Single; { +$0DC }
    Value0E0:Single; { +$0E0 }
    Value0E4:Single; { +$0E4 }
    Presets:PMotionManager; { +$0E8 }
    Name:string[20]; { +$0EC }
    Pad101:array[0..2]of Byte;
    OtherStartX:Single; { +$104 }
    OtherStartZ:Single; { +$108 }
    OtherDestX:Single; { +$10C }
    OtherDestZ:Single; { +$110 }
    Flag114:Boolean; { +$114 }
    Flag115:Boolean; { +$115 }
    Pad116:array[0..1]of Byte;
    OtherElapsed:Single; { +$118 }
    Value11C:Single; { +$11C }
    Flag120:Boolean; { +$120 }
    Pad121:array[0..2]of Byte;
    OtherRelativeStart:TVector3; { +$124 }
    Elapsed:Single; { +$130 }
    RelativeStart:TVector3; { +$134 }
    TargetStart:TVector3; { +$140 }
    RelativeDestination:TVector3; { +$14C }
    TargetDestination:TVector3; { +$158 }
    Moving:Boolean; { +$164 }
    Pad165:array[0..2]of Byte;
    Value168:Single; { +$168 }
    Value16C:Single; { +$16C }
    Value170:Single; { +$170 }
    Value174:Single; { +$174 }
    Value178:Single; { +$178 }
    Value17C:Single; { +$17C }
    Value180:Single; { +$180 }
    Value184:Single; { +$184 }
    Value188:Single; { +$188 }
    Value18C:Single; { +$18C }
    Value190:Single; { +$190 }
    Value194:Single; { +$194 }
    Value198:Single; { +$198 }
    Value19C:Single; { +$19C }
    Value1A0:Single; { +$1A0 }
    Value1A4:Single; { +$1A4 }
    RotationAxis:TVector3; { +$1A8 }
    Value1B4:Single; { +$1B4 }
    Value1B8:Single; { +$1B8 }
    Value1BC:Single; { +$1BC }
    Factor1C0:Single; { +$1C0 }
    Step1C4:Single; { +$1C4 }
    Mode1C8:Byte; { +$1C8 }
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
    WasActive:Boolean; { +$1EC }
    Pad1ED:array[0..2]of Byte;
    Value1F0:Single; { +$1F0 }
    Value1F4:Single; { +$1F4 }
    Value1F8:Single; { +$1F8 }
    Value1FC:Single; { +$1FC }
    Value200:Single; { +$200 }
    MinRelativeHeight:Single; { +$204 }
    MaxRelativeHeight:Single; { +$208 }
    MinTargetHeight:Single; { +$20C }
    MaxTargetHeight:Single; { +$210 }
    Value214:Single; { +$214 }
    Value218:Single; { +$218 }
    Value21C:Single; { +$21C }
    Value220:Single; { +$220 }
    Value224:Single; { +$224 }
    FollowTime:Integer; { +$228 }
    Value22C:Single; { +$22C }
    Value230:Single; { +$230 }
    Value234:Single; { +$234 }
    Value238:Single; { +$238 }
    Value23C:Single; { +$23C }
    Value240:Single; { +$240 }
    Value244:Single; { +$244 }
    Value248:Single; { +$248 }
    Value24C:Single; { +$24C }
    Value250:Single; { +$250 }
    Value254:Single; { +$254 }
    Value258:Single; { +$258 }
    Value25C:Single; { +$25C }
    Value260:Single; { +$260 }
    Value264:Single; { +$264 }
    Value268:Single; { +$268 }
    Flag26C:Boolean; { +$26C }
    Pad26D:array[0..2]of Byte;
    RequestedDirection:TVector3; { +$270 }
    CurrentDirection:TVector3; { +$27C }
    Value288:Single; { +$288 }
    Value28C:Single; { +$28C }
    Value290:Single; { +$290 }
    Height294:Single; { +$294 }
    HeightOffset:Single; { +$298 }
    Flags29C:set of 0..15; { +$29C }
    Pad29E:array[0..1]of Byte;
    Value2A0:Single; { +$2A0 }
    Value2A4:Single; { +$2A4 }
    Value2A8:Single; { +$2A8 }
    Value2AC:Single; { +$2AC }
    Timer2B0:Double; { +$2B0 }
    Timer2B8:Double; { +$2B8 }
    Timer2C0:Double; { +$2C0 }
    Timer2C8:Double; { +$2C8 }
    Timer2D0:Double; { +$2D0 }
    Timer2D8:Double; { +$2D8 }
    Timer2E0:Double; { +$2E0 }
    Timer2E8:Double; { +$2E8 }
    MarkedObject:Pointer; { +$2F0 }
    MarkedRelative:TVector3; { +$2F4 }
    SmoothRelative:TVector3; { +$300 }
    SmoothTarget:TVector3; { +$30C }
    Value318:Single; { +$318 }
    Bounded:Boolean; { +$31C }
    SkipHeight:Boolean; { +$31D }
    ProgressEnabled:Boolean; { +$31E }
    Elastic:Boolean; { +$31F }
    Height320:Single; { +$320 }
    Value324:Single; { +$324 }
    Value328:Single; { +$328 }
    Value32C:Single; { +$32C }
    ExclusionList:Pointer; { +$330 }
    Bounds:PVectorList; { +$334 }
    Value338:Single; { +$338 }
    BoundsUpdatePeriod:Single; { +$33C }
    BoundsUpdateTime:Single; { +$340 }
    BoundInset:Single; { +$344 }
    Value348:Single; { +$348 }
    DynamicFocal:Boolean; { +$34C }
    Pad34D:array[0..2]of Byte;
    Value350:Single; { +$350 }
    Value354:Single; { +$354 }
    Value358:Single; { +$358 }
    Value35C:Single; { +$35C }
    Value360:Single; { +$360 }
    DynamicFactor:Boolean; { +$364 }
    Pad365:array[0..2]of Byte;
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
    Value3B4:Single; { +$3B4 }
    Value3B8:Single; { +$3B8 }
    Value3BC:Single; { +$3BC }
    Value3C0:Single; { +$3C0 }
    Value3C4:Single; { +$3C4 }
    Value3C8:Single; { +$3C8 }
    Value3CC:Single; { +$3CC }
    Value3D0:Single; { +$3D0 }
  end;
type
 PUnitFlags=^TUnitFlags;TUnitFlags=packed record Pad:array[0..$25]of Byte;Active:Boolean;end;
 PUnitState=^TUnitState;TUnitState=packed record Pad:array[0..7]of Byte;Flags:PUnitFlags;end;
 PFollowUnit=^TFollowUnit;TFollowUnit=packed record Pad:array[0..$43]of Byte;Transform:PTransform;Pad48:array[$48..$C7]of Byte;State:PUnitState;end;
type
 PTerrain=^TTerrain;TTerrain=packed record Pad:array[0..$C7]of Byte;Cells:Pointer;PadCC:array[$CC..$D3]of Byte;Width,Height:Integer;end;
type
 PBoundsScene=^TBoundsScene;TBoundsScene=packed record Pad:array[0..$2F]of Byte;Zones:Pointer;end;
 PBoundsZone=^TBoundsZone;TBoundsZone=packed record Pad:array[0..$2F]of Byte;Active:Boolean;Pad31:array[$31..$3B]of Byte;Kind:Integer;Pad40:array[$40..$47]of Byte;Position:TVector3;end;
 TCameraFrameView=class
 Pad004:array[$004..$30B]of Byte;SmoothTarget:TVector3;
 Pad318:array[$318..$333]of Byte;Bounds:PVectorList;
 Pad338:array[$338..$343]of Byte;BoundInset:Single;
 function ComputeBoundedTarget:TVector3;
end;
var ScriptRootSlot:^Pointer;UnitClass:Pointer;ZeroVector,AxisX,AxisZ:PVector3;

var FixtureTerrain:Single;FixtureTracked,FixtureCell:PCameraFrame;
 FixtureVertices:array[0..31]of TVector3;FixtureInside:Boolean;FixtureClosest:TVector3;
 FixtureZones:array[0..3]of TBoundsZone;FixtureZoneCount:Integer;

procedure ProgressCamera(A:PCameraFrame;const Times:TProgressTime);
procedure BaseProgress(A:PCameraFrame;const Times:TProgressTime);
function GetPosition(A:PTransform):TVector3;
procedure SetPosition(A:PTransform;const V:TVector3);
function GetScaleManager(A:Pointer):Pointer;
function GetSceneScale(A:Pointer):Single;
procedure RebuildBounds(A:PCameraFrame);
procedure RebuildVisibleBounds(A:PCameraFrame);
function Fraction(Value:Single):Single;
procedure UpdateOtherMovement(A:PCameraFrame;const Times:TProgressTime);
procedure UpdateFrameMotion(A:PCameraFrame;const Times:TProgressTime);
procedure UpdateDynModes(A:PCameraFrame;const Times:TProgressTime);
procedure UpdateElastic(A:PCameraFrame;Moving:Boolean;DeltaTime:Double);
procedure UpdateFree(A:PCameraFrame;Moving:Boolean;DeltaTime:Double);
procedure ResetElastic(A:PCameraFrame);
procedure ResetFree(A:PCameraFrame);
procedure UpdateMarked(A:PCameraFrame;DeltaTime:Double);
procedure ClampHeight(A:PCameraFrame;Relative,Target:Boolean);
procedure ApplyFocalAndFactors(A:PCameraFrame);
procedure StartOtherMovement(A:PCameraFrame;Value:Boolean);
function RelativeCameraHeight(A:PCameraFrame;X,Z:Single):Single;
function CameraHeight(A:PCameraFrame;const V:TVector3):Single;
procedure SetMode1C9(A:PCameraFrame;Value:Boolean);
procedure SetMode1CA(A:PCameraFrame;Value:Boolean);
procedure SetMode1CB(A:PCameraFrame;Value:Boolean);
function Vector3(X,Y,Z:Single):TVector3;
procedure PrepareInterpolation(A:PCameraFrame;const TS,TD,RS,RD:TVector3);
function TerrainHeight(A:PCameraFrame;X,Z:Single):Single;
procedure SetElasticHeight(A:PCameraFrame;Value:Single);
function VectorLength2(X,Z:Single):Extended;
function Clamp(Value,Low,High:Single):Single;
function Shape(Value,Factor:Single):Single;
function Lerp(A,B,Factor:Single):Single;
procedure SetFocalLength(A:PCameraFrame;Value:Single);
procedure InterpolateFactors(A:PCameraFrame;const Start,Dest:TVector3);
function GetTerrain(A:Pointer):Pointer;
procedure NormalizePresetElastic(A:PCameraFrame;Value:PCameraPreset);
procedure NormalizePresetFree(A:PCameraFrame;Value:PCameraPreset);
function SubtractVector(const A,B:TVector3):TVector3;
function VectorLength(const V:TVector3):Single;
procedure NormalizeRelative(A:PCameraFrame;var Target,Relative:TVector3);
function GroundProbe(A:PCameraFrame;var Height:Single;var Hit:TVector4;X,Z:Single):Boolean;
function MakeVector3(X,Y,Z:Single):TVector3;
function TrackedObject(A:PCameraFrame):PCameraFrame;
function IsClassInstance(A,Kind:Pointer):Boolean;
function UnitDirection(A:PCameraFrame):TVector3;
function NegateVector(const A:TVector3):TVector3;
function NormalizeVector(const A:TVector3):TVector3;
function RotateVector(const A:TVector3;Angle:Single):TVector3;
function ScaleVector(const A:TVector3;Factor:Single):TVector3;
function AddVector(const A,B:TVector3):TVector3;
function CrossVector(const A,B:TVector3):TVector3;
function DotVector(const A,B:TVector3):Single;
function EqualVector(const A,B:TVector3):Boolean;
function GetAbsolute(A:PCameraFrame):TVector4;
procedure SetAbsolute(A:PCameraFrame;const V:TVector4);
procedure ApplyCameraRotation(A:PCameraFrame);
function FollowUnitActive(A:Pointer):Boolean;
function LerpVector(const A,B:TVector3;Factor:Single):TVector3;
function FloorValue(Value:Single):Integer;
function SlerpVector(const A,B:TVector3;Factor:Single):TVector3;
procedure NormalizeInPlace(var A:TVector3);
procedure RotateInPlace(var A:TVector3;Angle:Single);
function BoundedTarget(A:PCameraFrame):TVector3;
function DistanceVector(const A,B:TVector3):Extended;
procedure RotateAxisInPlace(var V:TVector3;const Axis:TVector3;Angle:Single);
function Degrees(Value:Extended):Extended;
procedure ApplyElasticAngles(A:PCameraFrame);
function Maximum(A,B:Single):Single;
procedure UpdateElasticTarget(A:PCameraFrame;DeltaTime:Double);
function ReadBound(A:PVectorList;Index:Integer):TVector3;
procedure AddVectorInPlace(var A:TVector3;const B:TVector3);
procedure ScaleInPlace(var A:TVector3;Factor:Single);
function InsideBounds(A:PVectorList;const Point:TVector3):Boolean;
procedure ClosestPoint(const Point,Start,Finish:TVector3;out Nearest:TVector3);
function BaseTerrainHeight(A:PTerrain;X,Z:Single):Single;
function RoundCoordinate(Value:Single):Integer;
function TerrainCell(A:Pointer;X,Z:Integer):PCameraFrame;
function CellHeight(A:PCameraFrame):Single;
function FrameMethodAnchor:Pointer;
procedure ClearBounds(A:PVectorList);
procedure AddBound(A:PVectorList;const V:TVector3);
function SceneDescendantCount(A:PBoundsScene):Integer;
function SceneDescendant(A:PBoundsScene;Index:Integer):PBoundsScene;
function ZoneCount(A:Pointer):Integer;
function ZoneAt(A:Pointer;Index:Integer):PBoundsZone;
procedure RefreshZone(A:PBoundsZone);
procedure BoundDestination(A:PCameraFrame;const Start:TVector3;var Dest:TVector3);
function SignedValue(Value:Single):Integer;
function AngleFromAxes(Cosine,Sine:Single):Single;
function WrapRadians(Value:Single):Single;
function LerpAngle(A,B,Factor:Single):Single;
function MakeVector4(X,Y,Z,W:Single):TVector4;
function WeightedVector(const A,B:TVector3;FA,FB:Single):TVector3;
function TurnXZ(const A,B:TVector3):Single;
procedure IntersectLines(var X,Z:Single;X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single);
procedure DeleteBounds(A:PVectorList;Index,Count:Integer);
implementation
function WeightedVector(const A,B:TVector3;FA,FB:Single):TVector3;begin Result.X:=A.X*FA+B.X*FB;Result.Y:=A.Y*FA+B.Y*FB;Result.Z:=A.Z*FA+B.Z*FB;end;
function TurnXZ(const A,B:TVector3):Single;begin end;
procedure IntersectLines(var X,Z:Single;X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single);begin end;
procedure DeleteBounds(A:PVectorList;Index,Count:Integer);var I:Integer;begin for I:=Index to A^.Count-Count-1 do FixtureVertices[I]:=FixtureVertices[I+Count];A^.Count:=A^.Count-Count;end;
procedure BoundDestination(A:PCameraFrame;const Start:TVector3;var Dest:TVector3);begin end;
function SignedValue(Value:Single):Integer;begin end;
function AngleFromAxes(Cosine,Sine:Single):Single;begin end;
function WrapRadians(Value:Single):Single;begin end;
function LerpAngle(A,B,Factor:Single):Single;begin end;
function MakeVector4(X,Y,Z,W:Single):TVector4;begin end;
procedure ClearBounds(A:PVectorList);begin A^.Count:=0;end;
procedure AddBound(A:PVectorList;const V:TVector3);begin FixtureVertices[A^.Count]:=V;Inc(A^.Count);end;
function SceneDescendantCount(A:PBoundsScene):Integer;begin Result:=0;end;
function SceneDescendant(A:PBoundsScene;Index:Integer):PBoundsScene;begin end;
function ZoneCount(A:Pointer):Integer;begin Result:=FixtureZoneCount;end;
function ZoneAt(A:Pointer;Index:Integer):PBoundsZone;begin Result:=@FixtureZones[Index];end;
procedure RefreshZone(A:PBoundsZone);begin end;
function FrameMethodAnchor:Pointer;begin Result:=@TCameraFrameView.ComputeBoundedTarget;end;
function ReadBound(A:PVectorList;Index:Integer):TVector3;begin Result:=FixtureVertices[Index];end;
procedure AddVectorInPlace(var A:TVector3;const B:TVector3);begin A:=AddVector(A,B);end;
procedure ScaleInPlace(var A:TVector3;Factor:Single);begin A:=ScaleVector(A,Factor);end;
function InsideBounds(A:PVectorList;const Point:TVector3):Boolean;begin Result:=FixtureInside;end;
procedure ClosestPoint(const Point,Start,Finish:TVector3;out Nearest:TVector3);begin Nearest:=FixtureClosest;end;
function BaseTerrainHeight(A:PTerrain;X,Z:Single):Single;begin Result:=FixtureTerrain;end;
function RoundCoordinate(Value:Single):Integer;begin Result:=Round(Value);end;
function TerrainCell(A:Pointer;X,Z:Integer):PCameraFrame;begin Result:=FixtureCell;end;
function CellHeight(A:PCameraFrame):Single;begin Result:=7;end;
procedure RotateAxisInPlace(var V:TVector3;const Axis:TVector3;Angle:Single);begin end;
function Degrees(Value:Extended):Extended;begin end;
procedure ApplyElasticAngles(A:PCameraFrame);begin end;
function Maximum(A,B:Single):Single;begin if A>B then Result:=A else Result:=B;end;
procedure UpdateElasticTarget(A:PCameraFrame;DeltaTime:Double);begin end;
function FloorValue(Value:Single):Integer;begin Result:=Floor(Value);end;
function SlerpVector(const A,B:TVector3;Factor:Single):TVector3;begin Result:=LerpVector(A,B,Factor);end;
procedure NormalizeInPlace(var A:TVector3);var L:Single;begin L:=Sqrt(Sqr(A.X)+Sqr(A.Y)+Sqr(A.Z));if L<>0 then begin A.X:=A.X/L;A.Y:=A.Y/L;A.Z:=A.Z/L;end;end;
procedure RotateInPlace(var A:TVector3;Angle:Single);begin end;
function BoundedTarget(A:PCameraFrame):TVector3;begin Result:=TCameraFrameView(A).ComputeBoundedTarget;end;
function TCameraFrameView.ComputeBoundedTarget:TVector3;
var N,I:Integer;MinDistance:Single;Closest,Start,Finish,Center,Pos,Nearest,GroundPoint,Dir:TVector3;
begin
 Result:=Self.SmoothTarget;N:=Self.Bounds^.Count;
 if N>0 then begin
  Pos:=Self.SmoothTarget;GroundPoint:=Pos;GroundPoint.Y:=0;Center:=ZeroVector^;
  for I:=0 to N-1 do AddVectorInPlace(Center,ReadBound(Self.Bounds,I));
  ScaleInPlace(Center,1/N);
  if not InsideBounds(Self.Bounds,Pos) then begin
   MinDistance:=3.4E38;
   for I:=0 to N-1 do begin
    Start:=ReadBound(Self.Bounds,I);Finish:=ReadBound(Self.Bounds,(I+1)mod N);
    ClosestPoint(GroundPoint,Start,Finish,Closest);
    if DistanceVector(GroundPoint,Closest)<MinDistance then begin
     MinDistance:=DistanceVector(GroundPoint,Closest);Nearest:=Closest;Dir:=SubtractVector(Start,Finish);
    end;
   end;
   RotateInPlace(Dir,-Pi/2);Nearest:=AddVector(Nearest,ScaleVector(Dir,Self.BoundInset));Pos.X:=Nearest.X;Pos.Z:=Nearest.Z;Result:=Pos;
  end;
 end;
end;
function DistanceVector(const A,B:TVector3):Extended;begin Result:=Sqrt(Sqr(A.X-B.X)+Sqr(A.Y-B.Y)+Sqr(A.Z-B.Z));end;
function MakeVector3(X,Y,Z:Single):TVector3;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
function TrackedObject(A:PCameraFrame):PCameraFrame;begin Result:=FixtureTracked;end;
function IsClassInstance(A,Kind:Pointer):Boolean;begin Result:=True;end;
function UnitDirection(A:PCameraFrame):TVector3;begin Result.X:=1;Result.Y:=0;Result.Z:=0;end;
function NegateVector(const A:TVector3):TVector3;begin Result.X:=-A.X;Result.Y:=-A.Y;Result.Z:=-A.Z;end;
function NormalizeVector(const A:TVector3):TVector3;var L:Single;begin Result:=A;L:=Sqrt(Sqr(A.X)+Sqr(A.Y)+Sqr(A.Z));if L<>0 then begin Result.X:=A.X/L;Result.Y:=A.Y/L;Result.Z:=A.Z/L;end;end;
function RotateVector(const A:TVector3;Angle:Single):TVector3;begin Result.X:=A.X*Cos(Angle)+A.Z*Sin(Angle);Result.Y:=A.Y;Result.Z:=-A.X*Sin(Angle)+A.Z*Cos(Angle);end;
function ScaleVector(const A:TVector3;Factor:Single):TVector3;begin Result.X:=A.X*Factor;Result.Y:=A.Y*Factor;Result.Z:=A.Z*Factor;end;
function AddVector(const A,B:TVector3):TVector3;begin Result.X:=A.X+B.X;Result.Y:=A.Y+B.Y;Result.Z:=A.Z+B.Z;end;
function CrossVector(const A,B:TVector3):TVector3;begin Result.X:=A.Y*B.Z-A.Z*B.Y;Result.Y:=A.Z*B.X-A.X*B.Z;Result.Z:=A.X*B.Y-A.Y*B.X;end;
function DotVector(const A,B:TVector3):Single;begin Result:=A.X*B.X+A.Y*B.Y+A.Z*B.Z;end;
function EqualVector(const A,B:TVector3):Boolean;begin Result:=(A.X=B.X) and (A.Y=B.Y) and (A.Z=B.Z);end;
function GetAbsolute(A:PCameraFrame):TVector4;begin end;
procedure SetAbsolute(A:PCameraFrame;const V:TVector4);begin end;
procedure ApplyCameraRotation(A:PCameraFrame);begin end;
function FollowUnitActive(A:Pointer):Boolean;begin Result:=True;end;
function LerpVector(const A,B:TVector3;Factor:Single):TVector3;begin Result.X:=A.X+(B.X-A.X)*Factor;Result.Y:=A.Y+(B.Y-A.Y)*Factor;Result.Z:=A.Z+(B.Z-A.Z)*Factor;end;
procedure SetMode1C9(A:PCameraFrame;Value:Boolean);begin end;
procedure SetMode1CA(A:PCameraFrame;Value:Boolean);begin end;
procedure SetMode1CB(A:PCameraFrame;Value:Boolean);begin end;
function Vector3(X,Y,Z:Single):TVector3;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
procedure PrepareInterpolation(A:PCameraFrame;const TS,TD,RS,RD:TVector3);begin end;
function TerrainHeight(A:PCameraFrame;X,Z:Single):Single;
var Terrain:PTerrain;Cell:PCameraFrame;
begin
 Terrain:=GetTerrain(A^.Presets^.Context);Result:=BaseTerrainHeight(Terrain,X,-Z);
 Cell:=TerrainCell(Terrain^.Cells,RoundCoordinate(X)+Terrain^.Width div 2,RoundCoordinate(Z)+Terrain^.Height div 2);
 if Cell<>nil then begin
  if CellHeight(Cell)+PTransformData(Cell^.Transform)^.Vector.Y>Result then Result:=CellHeight(Cell)+PTransformData(Cell^.Transform)^.Vector.Y;
 end;
end;
procedure SetElasticHeight(A:PCameraFrame;Value:Single);begin end;
function VectorLength2(X,Z:Single):Extended;begin Result:=Sqrt(Sqr(X)+Sqr(Z));end;
function Clamp(Value,Low,High:Single):Single;begin if Value<Low then Result:=Low else if Value>High then Result:=High else Result:=Value;end;
function Shape(Value,Factor:Single):Single;begin Result:=Value;end;
function Lerp(A,B,Factor:Single):Single;begin Result:=A+(B-A)*Factor;end;
procedure SetFocalLength(A:PCameraFrame;Value:Single);begin A^.FocalLength:=Value;end;
procedure InterpolateFactors(A:PCameraFrame;const Start,Dest:TVector3);
var Factor,Shaped:Single;V,D:TVector3;
begin
 V:=SubtractVector(A^.SmoothTarget,Start);V.Y:=0;
 D:=SubtractVector(Dest,Start);D.Y:=0;
 if VectorLength(D)>0.000001 then begin
  Factor:=VectorLength(V)/VectorLength(D);Factor:=Clamp(Factor,0,1);
  if A^.DynamicFocal or A^.Moving or A^.Flag114 then begin
   Shaped:=Shape(Factor,A^.Value360);SetFocalLength(A,Lerp(A^.Value358,A^.Value35C,Shaped));
  end;
  if A^.DynamicFactor then begin
   Shaped:=Shape(Factor,A^.Value368);A^.Value36C:=Lerp(A^.Value378,A^.Value37C,Shaped);
   A^.Value380:=Lerp(A^.Value38C,A^.Value390,Shaped);A^.Value394:=Lerp(A^.Value3A0,A^.Value3A4,Shaped);
  end;
 end else begin
  if A^.DynamicFocal or A^.Moving or A^.Flag114 then SetFocalLength(A,A^.Value35C);
  if A^.DynamicFactor then begin A^.Value36C:=A^.Value37C;A^.Value380:=A^.Value390;A^.Value394:=A^.Value3A4;end;
 end;
end;
function GetTerrain(A:Pointer):Pointer;begin Result:=A;end;
function SubtractVector(const A,B:TVector3):TVector3;begin Result.X:=A.X-B.X;Result.Y:=A.Y-B.Y;Result.Z:=A.Z-B.Z;end;
function VectorLength(const V:TVector3):Single;begin Result:=Sqrt(Sqr(V.X)+Sqr(V.Y)+Sqr(V.Z));end;
procedure NormalizeRelative(A:PCameraFrame;var Target,Relative:TVector3);begin end;
function GroundProbe(A:PCameraFrame;var Height:Single;var Hit:TVector4;X,Z:Single):Boolean;begin Result:=False;end;
{ Compiler-only native ABI declarations. These bodies are never installed. }
procedure BaseProgress(A:PCameraFrame;const Times:TProgressTime);begin end;
function GetPosition(A:PTransform):TVector3;begin Result:=PTransformData(A)^.Vector;end;
procedure SetPosition(A:PTransform;const V:TVector3);begin PTransformData(A)^.Vector:=V;end;
function GetScaleManager(A:Pointer):Pointer;begin Result:=nil;end;
function GetSceneScale(A:Pointer):Single;begin Result:=0;end;
procedure RebuildBounds(A:PCameraFrame);
var First,Next,Current:PBoundsZone;Distance,Dot,MinX,MaxDot:Single;I,J:Integer;Root,Scene:PBoundsScene;Zone:PBoundsZone;Pos,Dir:TVector3;
begin
 ClearBounds(A^.Bounds);MinX:=3.4E38;
 if (A^.ExclusionList<>nil)and(PBoundsScene(A^.ExclusionList)^.Zones<>nil) then begin
  Root:=A^.ExclusionList;
  Current:=nil;
  for I:=SceneDescendantCount(Root)-1 downto -1 do begin
   if I=-1 then Scene:=A^.ExclusionList else Scene:=SceneDescendant(Root,I);
   for J:=0 to ZoneCount(Scene^.Zones)-1 do begin
    if ZoneAt(Scene^.Zones,J)^.Active and(ZoneAt(Scene^.Zones,J)^.Kind<>8)then begin
     Zone:=ZoneAt(Scene^.Zones,J);RefreshZone(Zone);
     if Zone^.Position.X<MinX then begin Current:=Zone;MinX:=Current^.Position.X;end;
    end;
   end;
  end;
  if Current<>nil then begin
   First:=Current;Pos:=First^.Position;Pos.Y:=0;AddBound(A^.Bounds,Pos);
   Next:=nil;Pos:=Current^.Position;Dir:=AxisX^;
   while Next<>First do begin
    MaxDot:=-1.1;Pos:=Current^.Position;Distance:=0;
    for I:=SceneDescendantCount(Root)-1 downto -1 do begin
     if I=-1 then Scene:=A^.ExclusionList else Scene:=SceneDescendant(Root,I);
     for J:=0 to ZoneCount(Scene^.Zones)-1 do begin
      if ZoneAt(Scene^.Zones,J)^.Active and(ZoneAt(Scene^.Zones,J)^.Kind<>8)then begin
       Zone:=ZoneAt(Scene^.Zones,J);
       if Zone<>Current then begin
        if EqualVector(Zone^.Position,Pos)then Dot:=0 else Dot:=DotVector(Dir,SubtractVector(Zone^.Position,Pos));
        if Dot-MaxDot>-0.000001 then begin
         if Abs(Dot-MaxDot)>0.000001 then begin
          Next:=Zone;Distance:=VectorLength(SubtractVector(Next^.Position,Pos));MaxDot:=Dot;
         end else if VectorLength(SubtractVector(Zone^.Position,Pos))>Distance then begin
          Distance:=VectorLength(SubtractVector(Zone^.Position,Pos));Next:=Zone;
         end;
        end;
       end;
      end;
     end;
    end;
    if Next<>nil then begin
     if EqualVector(Next^.Position,Current^.Position)then Dir:=AxisZ^
     else Dir:=NormalizeVector(SubtractVector(Next^.Position,Current^.Position));
     Current:=Next;
     if Current<>First then begin Pos:=Current^.Position;Pos.Y:=0;AddBound(A^.Bounds,Pos);end;
    end else Break;
   end;
  end;
 end;
end;
procedure RebuildVisibleBounds(A:PCameraFrame);
var List:PVectorList;I,N:Integer;Len:Single;Segment,Normal,Point,Center,Start,Prev,Corner,NextDir,PrevDir,Bisector:TVector3;
begin
 List:=A^.Bounds;
 if List^.Count>=1 then begin
  if List^.Count=1 then begin
   Center:=ReadBound(List,0);ClearBounds(A^.Bounds);
   Point:=AddVector(Center,AddVector(ScaleVector(AxisZ^,A^.Value338),ScaleVector(AxisX^,A^.Value338)));AddBound(A^.Bounds,Point);
   Point:=AddVector(Center,AddVector(ScaleVector(AxisZ^,A^.Value338),ScaleVector(AxisX^,-A^.Value338)));AddBound(A^.Bounds,Point);
   Point:=AddVector(Center,AddVector(ScaleVector(AxisZ^,-A^.Value338),ScaleVector(AxisX^,-A^.Value338)));AddBound(A^.Bounds,Point);
   Point:=AddVector(Center,AddVector(ScaleVector(AxisZ^,-A^.Value338),ScaleVector(AxisX^,A^.Value338)));AddBound(A^.Bounds,Point);
  end else if List^.Count=2 then begin
   Segment:=SubtractVector(ReadBound(List,0),ReadBound(A^.Bounds,1));NormalizeInPlace(Segment);Normal:=RotateVector(Segment,Pi/2);
   Len:=DistanceVector(ReadBound(A^.Bounds,0),ReadBound(A^.Bounds,1));Len:=Len/2+A^.Value338;
   Center:=WeightedVector(ReadBound(A^.Bounds,0),ReadBound(A^.Bounds,1),0.5,0.5);ClearBounds(A^.Bounds);
   Point:=AddVector(Center,AddVector(ScaleVector(Segment,Len),ScaleVector(Normal,A^.Value338)));AddBound(A^.Bounds,Point);
   Point:=AddVector(Center,AddVector(ScaleVector(Segment,Len),ScaleVector(Normal,-A^.Value338)));AddBound(A^.Bounds,Point);
   Point:=AddVector(Center,AddVector(ScaleVector(Segment,-Len),ScaleVector(Normal,-A^.Value338)));AddBound(A^.Bounds,Point);
   Point:=AddVector(Center,AddVector(ScaleVector(Segment,-Len),ScaleVector(Normal,A^.Value338)));AddBound(A^.Bounds,Point);
  end else begin
   N:=List^.Count;Point:=ZeroVector^;
   for I:=0 to N-1 do begin
    Start:=ReadBound(A^.Bounds,I);NextDir:=SubtractVector(ReadBound(A^.Bounds,(I+1)mod N),ReadBound(A^.Bounds,I));NextDir.Y:=0;
    NormalizeInPlace(NextDir);Normal:=RotateVector(NextDir,-Pi/2);Start:=AddVector(Start,ScaleVector(Normal,A^.Value338));
    Prev:=ReadBound(A^.Bounds,(I+N-1)mod N);PrevDir:=SubtractVector(ReadBound(A^.Bounds,I),ReadBound(A^.Bounds,(I+N-1)mod N));PrevDir.Y:=0;
    NormalizeInPlace(PrevDir);Normal:=RotateVector(PrevDir,-Pi/2);Prev:=AddVector(Prev,ScaleVector(Normal,A^.Value338));
    if TurnXZ(NextDir,PrevDir)>0 then begin
    IntersectLines(Point.X,Point.Z,Start.X,Start.Z,Start.X+NextDir.X,Start.Z+NextDir.Z,Prev.X,Prev.Z,Prev.X+PrevDir.X,Prev.Z+PrevDir.Z);
    AddBound(A^.Bounds,Point);
    end else begin
     Corner:=ReadBound(A^.Bounds,I);Bisector:=AddVector(NextDir,PrevDir);
     if VectorLength(Bisector)>0.000001 then NormalizeInPlace(Bisector)else Bisector:=RotateVector(NextDir,-Pi/2);
     Normal:=RotateVector(Bisector,-Pi/2);Corner:=AddVector(Corner,ScaleVector(Normal,A^.Value338));
    IntersectLines(Point.X,Point.Z,Prev.X,Prev.Z,Prev.X+PrevDir.X,Prev.Z+PrevDir.Z,Corner.X,Corner.Z,Corner.X+Bisector.X,Corner.Z+Bisector.Z);
    AddBound(A^.Bounds,Point);
    IntersectLines(Point.X,Point.Z,Start.X,Start.Z,Start.X+NextDir.X,Start.Z+NextDir.Z,Corner.X,Corner.Z,Corner.X+Bisector.X,Corner.Z+Bisector.Z);
    AddBound(A^.Bounds,Point);
    end;
   end;DeleteBounds(A^.Bounds,0,N);
  end;
 end;
end;
function Fraction(Value:Single):Single;begin Result:=0;end;
procedure UpdateOtherMovement(A:PCameraFrame;const Times:TProgressTime);
var Height,Rotation,C,S,OldAngle,NewAngle:Single;OldRelative,InitialRelative,Forward,Start,Dest:TVector3;Absolute:TVector4;CurrentRelative:TVector3;
begin
 OldAngle:=0;Forward:=MakeVector3(1,0,0);
 if A^.Bounded then begin
  Dest.X:=A^.OtherDestX;Dest.Y:=0;Dest.Z:=A^.OtherDestZ;
  Start.X:=A^.OtherStartX;Start.Y:=0;Start.Z:=A^.OtherStartZ;
  BoundDestination(A,Start,Dest);A^.OtherDestX:=Dest.X;A^.OtherDestZ:=Dest.Z;
 end;
 if A^.Flag120 then begin
  OldRelative:=A^.OtherRelativeStart;C:=DotVector(OldRelative,Forward);
  S:=SignedValue(CrossVector(OldRelative,Forward).Y)*VectorLength(CrossVector(OldRelative,Forward));
  OldAngle:=AngleFromAxes(C,S);OldAngle:=WrapRadians(OldAngle);
  InitialRelative:=MakeVector3(GetAbsolute(A).X-A^.SmoothTarget.X,0,GetAbsolute(A).Z-A^.SmoothTarget.Z);
 end;
 if A^.Flag115=True then begin
  A^.OtherElapsed:=A^.OtherElapsed+Times.DeltaTime;
  if A^.OtherElapsed*A^.Value11C>1 then begin
   A^.SmoothTarget.X:=A^.OtherDestX;A^.SmoothTarget.Z:=A^.OtherDestZ;StartOtherMovement(A,False);
   if A^.Flag120 then begin
    CurrentRelative:=MakeVector3(GetAbsolute(A).X-A^.SmoothTarget.X,0,GetAbsolute(A).Z-A^.SmoothTarget.Z);
    NormalizeInPlace(CurrentRelative);
    C:=DotVector(CurrentRelative,Forward);S:=SignedValue(CrossVector(CurrentRelative,Forward).Y)*VectorLength(CrossVector(CurrentRelative,Forward));
    NewAngle:=AngleFromAxes(C,S);NewAngle:=WrapRadians(NewAngle);
    if Abs(NewAngle-OldAngle)>Pi then begin
     if NewAngle>0 then NewAngle:=NewAngle-2*Pi else NewAngle:=NewAngle+2*Pi;
    end;
    Rotation:=OldAngle-NewAngle;
    Rotation:=WrapRadians(-Rotation);C:=Cos(Rotation);S:=Sin(Rotation);
    Absolute:=MakeVector4(
     (GetAbsolute(A).X-A^.SmoothTarget.X)*C+PTransformData(A^.TargetObject^.Transform)^.Vector.X+(GetAbsolute(A).Z-A^.SmoothTarget.Z)*S,
     GetAbsolute(A).Y,
     (GetAbsolute(A).Z-A^.SmoothTarget.Z)*C+PTransformData(A^.TargetObject^.Transform)^.Vector.Z-(GetAbsolute(A).X-A^.SmoothTarget.X)*S,1);
    SetAbsolute(A,Absolute);
   end;
  end else begin
   A^.SmoothTarget.X:=Lerp(A^.OtherStartX,A^.OtherDestX,A^.OtherElapsed*A^.Value11C);
   A^.SmoothTarget.Z:=Lerp(A^.OtherStartZ,A^.OtherDestZ,A^.OtherElapsed*A^.Value11C);
   if A^.Flag120 then begin
    CurrentRelative:=MakeVector3(GetAbsolute(A).X-A^.SmoothTarget.X,0,GetAbsolute(A).Z-A^.SmoothTarget.Z);
    NormalizeInPlace(CurrentRelative);
    C:=DotVector(CurrentRelative,Forward);S:=SignedValue(CrossVector(CurrentRelative,Forward).Y)*VectorLength(CrossVector(CurrentRelative,Forward));
    NewAngle:=AngleFromAxes(C,S);NewAngle:=WrapRadians(NewAngle);
    if Abs(NewAngle-OldAngle)>Pi then begin
     if NewAngle>0 then NewAngle:=NewAngle-2*Pi else NewAngle:=NewAngle+2*Pi;
    end;
    Rotation:=LerpAngle(NewAngle,OldAngle,A^.OtherElapsed*A^.Value11C)-NewAngle;
    Rotation:=WrapRadians(-Rotation);C:=Cos(Rotation);S:=Sin(Rotation);
    Absolute:=MakeVector4(
     (GetAbsolute(A).X-A^.SmoothTarget.X)*C+A^.SmoothTarget.X+(GetAbsolute(A).Z-A^.SmoothTarget.Z)*S,
     GetAbsolute(A).Y,
     (GetAbsolute(A).Z-A^.SmoothTarget.Z)*C+A^.SmoothTarget.Z-(GetAbsolute(A).X-A^.SmoothTarget.X)*S,1);
    SetAbsolute(A,Absolute);
   end;
  end;
  if not A^.SkipHeight and not A^.Elastic then begin
   Height:=TerrainHeight(A,A^.SmoothTarget.X,A^.SmoothTarget.Z);A^.SmoothTarget.Y:=Height+A^.HeightOffset;
  end;
 end;
end;
procedure UpdateFrameMotion(A:PCameraFrame;const Times:TProgressTime);begin end;
procedure UpdateDynModes(A:PCameraFrame;const Times:TProgressTime);
var BeforeAngle,AfterAngle,Angle:Single;Pos,Dir,NextTarget,NextRelative,DestRelative:TVector3;
 Saved:TVector4;Rel,Dest:TVector3;
begin
 if TrackedObject(A)<>nil then begin
  if IsClassInstance(TrackedObject(A),UnitClass) then begin
   Pos:=GetPosition(TrackedObject(A)^.Transform);
   case A^.Mode1C8 of
    0:Dir:=UnitDirection(TrackedObject(A));
    2:Dir:=NegateVector(UnitDirection(TrackedObject(A)));
    1:Dir:=RotateVector(UnitDirection(TrackedObject(A)),Pi/2);
    3:Dir:=RotateVector(UnitDirection(TrackedObject(A)),-Pi/2);
   end;
   Dir:=NormalizeVector(Dir);
  end;
  if not A^.Mode1C9 and A^.Mode1CA and not A^.Mode1CB then Saved:=GetAbsolute(A);
  if A^.Mode1CB or A^.Mode1C9 or A^.Mode1CA then begin
   if not EqualVector(Pos,A^.SmoothTarget) then begin
    NextTarget:=AddVector(A^.SmoothTarget,ScaleVector(NormalizeVector(SubtractVector(Pos,A^.SmoothTarget)),A^.Factor1C0*Times.DeltaTime));
    if DotVector(SubtractVector(Pos,A^.SmoothTarget),SubtractVector(Pos,NextTarget))<=0 then A^.SmoothTarget:=Pos
    else A^.SmoothTarget:=NextTarget;
   end;
  end;
  if A^.Mode1CB then begin
   DestRelative:=AddVector(ScaleVector(Dir,A^.Factor1CC),PVector3(@A^.Factor1D0)^);
   if not EqualVector(DestRelative,A^.SmoothRelative) then begin
    NextRelative:=AddVector(A^.SmoothRelative,ScaleVector(NormalizeVector(SubtractVector(DestRelative,A^.SmoothRelative)),A^.Factor1C0*Times.DeltaTime));
    if DotVector(SubtractVector(DestRelative,A^.SmoothRelative),SubtractVector(DestRelative,NextRelative))<=0 then A^.SmoothRelative:=DestRelative
    else A^.SmoothRelative:=NextRelative;
   end;
  end;
  if A^.Mode1C9 and A^.Mode1CA and not A^.Mode1CB then begin
   Rel:=MakeVector3(A^.SmoothRelative.X,0,A^.SmoothRelative.Z);
   Dest:=MakeVector3(Dir.X,0,Dir.Z);
   Dest:=ScaleVector(NormalizeVector(Dest),VectorLength(Rel));
   BeforeAngle:=CrossVector(Rel,Dest).Y;
   Angle:=Clamp(A^.Step1C4*Times.DeltaTime,0,Pi);
   if BeforeAngle>0 then Rel:=RotateVector(Rel,Angle) else Rel:=RotateVector(Rel,-Angle);
   AfterAngle:=CrossVector(Rel,Dest).Y;
   if BeforeAngle*AfterAngle>0 then begin Rel.Y:=A^.SmoothRelative.Y;A^.SmoothRelative:=Rel;end
   else begin Dest.Y:=A^.SmoothRelative.Y;A^.SmoothRelative:=Dest;end;
  end;
  if not A^.Mode1C9 and A^.Mode1CA and not A^.Mode1CB then SetAbsolute(A,Saved);
  if A^.Mode1E0 then ApplyCameraRotation(A);
 end;
end;
procedure UpdateElastic(A:PCameraFrame;Moving:Boolean;DeltaTime:Double);
var Amount,Height,Shaped,Terrain,DesiredHeight,NewHeight,Distance:Single;Active:Boolean;Bound,Dir:TVector3;Hit:TVector4;
 function ElasticStep(var Time:Double;Period:Single):Boolean;
 begin
  if Period<=0.000001 then Result:=False else begin
   Time:=Time+DeltaTime;
   if Time>Period then begin Amount:=FloorValue(Time/Period)*Period;Time:=Time-Amount;Result:=True;end
   else Result:=False;
  end;
 end;
begin
 DeltaTime:=DeltaTime*1000/A^.FollowTime;Active:=False;
 if (A^.MarkedObject=nil) and (2 in A^.Flags29C) and not Moving then begin
  Active:=True;
  if ElasticStep(A^.Timer2B8,A^.Value230) then begin
   if Amount>1 then Amount:=1;
   A^.CurrentDirection:=SlerpVector(A^.CurrentDirection,A^.RequestedDirection,Amount);NormalizeInPlace(A^.CurrentDirection);
  end;
  if 0 in A^.Flags29C then begin
   if ElasticStep(A^.Timer2C0,A^.Value234) then begin
    A^.Value288:=A^.Value288+Amount;
    if A^.Value288>A^.Value218 then begin A^.Value288:=A^.Value218;A^.Flags29C:=A^.Flags29C-[0];end;
   end;
  end else if 1 in A^.Flags29C then begin
   if ElasticStep(A^.Timer2C8,A^.Value238) then begin
    A^.Value288:=A^.Value288-Amount;
    if A^.Value288<=0 then begin A^.Value288:=0;A^.Flags29C:=A^.Flags29C-[1,2];end;
   end;
  end;
  if ElasticStep(A^.Timer2B0,A^.Value22C) and not Moving then begin
   Height:=TerrainHeight(A,A^.SmoothTarget.X+A^.SmoothRelative.X,A^.SmoothTarget.Z+A^.SmoothRelative.Z);
   Height:=A^.SmoothTarget.Y+A^.SmoothRelative.Y-Height;
   if Height<A^.MaxRelativeHeight then Height:=A^.MaxRelativeHeight
   else if Height>A^.MinRelativeHeight then Height:=A^.MinRelativeHeight;
   Height:=(Height-A^.MaxRelativeHeight)/(A^.MinRelativeHeight-A^.MaxRelativeHeight);
   A^.SmoothTarget:=AddVector(A^.SmoothTarget,ScaleVector(A^.CurrentDirection,(A^.Value214*Height+A^.Value288)*Amount*A^.Value2A8));
  end;
 end;
 if 5 in A^.Flags29C then begin
  Terrain:=TerrainHeight(A,A^.SmoothTarget.X,A^.SmoothTarget.Z);
  if A^.MarkedObject=nil then Height:=Terrain else Height:=PTransformData(PFollowUnit(A^.MarkedObject)^.Transform)^.Vector.Y;
 end else begin Terrain:=0;Height:=0;end;
 A^.Value3AC:=Height+A^.MinTargetHeight;
 if Abs(A^.Value3AC-A^.Value3B0)>0.01 then begin
  A^.Value3B0:=Lerp(A^.Value3B0,A^.Value3AC,DeltaTime*A^.Value268);
  if A^.SmoothTarget.Y<A^.Value3AC then begin
   A^.Value3B0:=A^.Value3AC;
   A^.Height320:=(A^.SmoothTarget.Y-A^.MaxTargetHeight-Height)/(A^.Value3B0-A^.MaxTargetHeight-Height);
  end else if A^.SmoothTarget.Y<A^.Value3B0 then A^.Value3B0:=A^.SmoothTarget.Y
  else A^.SmoothTarget.Y:=A^.Value3B0;
 end else A^.Value3B0:=A^.Value3AC;
 if (3 in A^.Flags29C) and not Moving then begin
  if ElasticStep(A^.Timer2D0,A^.Value23C) then RotateInPlace(A^.SmoothRelative,A^.Value2A0*Amount*A^.Value21C);
 end;
 if (9 in A^.Flags29C) and not Moving then begin
  if ElasticStep(A^.Timer2D0,A^.Value23C) then begin
   RotateAxisInPlace(A^.SmoothRelative,A^.RotationAxis,A^.Value2A4*Amount*A^.Value21C);
   A^.Value324:=A^.Value324+Degrees(A^.Value2A4*Amount*A^.Value21C);ApplyElasticAngles(A);
  end;
 end;
 if (4 in A^.Flags29C) and not Moving then begin
  if ElasticStep(A^.Timer2E8,A^.Value248) then begin
   if Maximum(Height,Terrain)+A^.MaxTargetHeight-0.000001>A^.Value3B4 then A^.Value3B4:=Maximum(Height,Terrain)+A^.MaxTargetHeight;
   if Abs(A^.SmoothTarget.Y-A^.Value3B4)>0.000001 then begin
    if Amount>1 then Amount:=1;NewHeight:=Lerp(A^.SmoothTarget.Y,A^.Value3B4,Amount);
   end else begin A^.Flags29C:=A^.Flags29C-[4];NewHeight:=A^.Value3B4;end;
   A^.SmoothTarget.Y:=NewHeight;
  end;
 end;
 A^.Height320:=(A^.SmoothTarget.Y-A^.MaxTargetHeight-Height)/(A^.Value3B0-A^.MaxTargetHeight-Height);
 A^.Height320:=Clamp(A^.Height320,0,1);Shaped:=Shape(A^.Height320,A^.Value25C);
 A^.Value328:=Lerp(A^.Value24C,A^.Value254,Shaped);A^.Value32C:=Lerp(A^.Value250,A^.Value258,Shaped);
 ApplyElasticAngles(A);if not Moving then UpdateElasticTarget(A,DeltaTime);
 if 7 in A^.Flags29C then begin
  if A^.SmoothTarget.X<A^.Value1F0 then A^.SmoothTarget.X:=A^.Value1F0;
  if A^.SmoothTarget.X>A^.Value1F4 then A^.SmoothTarget.X:=A^.Value1F4;
  if A^.SmoothTarget.Z<A^.Value1F8 then A^.SmoothTarget.Z:=A^.Value1F8;
  if A^.SmoothTarget.Z>A^.Value1FC then A^.SmoothTarget.Z:=A^.Value1FC;
 end;
 if 5 in A^.Flags29C then begin
  DesiredHeight:=Terrain+A^.MaxTargetHeight;
  if DesiredHeight>A^.SmoothTarget.Y then A^.SmoothTarget.Y:=DesiredHeight;
  if A^.SmoothTarget.Y>A^.Value3B0 then A^.SmoothTarget.Y:=A^.Value3B0;
  if GroundProbe(A,DesiredHeight,Hit,A^.SmoothTarget.X+A^.SmoothRelative.X,A^.SmoothTarget.Z+A^.SmoothRelative.Z) then begin
   DesiredHeight:=DesiredHeight+1;if A^.SmoothTarget.Y+A^.SmoothRelative.Y<DesiredHeight then A^.SmoothTarget.Y:=DesiredHeight-A^.SmoothRelative.Y;
  end;
 end;
 if not (4 in A^.Flags29C) then begin
  A^.Height294:=A^.SmoothTarget.Y-Height;A^.Height294:=Clamp(A^.Height294,A^.MaxTargetHeight,A^.MinTargetHeight);
 end;
 if A^.Bounded and not Moving and (A^.MarkedObject=nil) then begin
  Bound:=BoundedTarget(A);
  Distance:=DistanceVector(A^.SmoothTarget,Bound);
  if Distance>0.000001 then begin
   if Active=True then A^.SmoothTarget:=Bound else begin
    A^.OtherStartX:=A^.SmoothTarget.X;A^.OtherStartZ:=A^.SmoothTarget.Z;
    Dir:=SubtractVector(Bound,A^.SmoothTarget);Dir.Y:=0;NormalizeInPlace(Dir);
    Bound:=AddVector(Bound,ScaleVector(Dir,A^.Value348));A^.OtherDestX:=Bound.X;A^.OtherDestZ:=Bound.Z;StartOtherMovement(A,True);
   end;
  end;
 end;
end;

procedure UpdateFree(A:PCameraFrame;Moving:Boolean;DeltaTime:Double);
var Amount,Len,NewLen,Height,DesiredHeight,BaseHeight:Single;Active:Boolean;Hit:TVector4;Bound,Dir:TVector3;
 function FreeStep(var Time:Double;Period:Single):Boolean;
 begin
  if Period<=0.000001 then Result:=False else begin
   Time:=Time+DeltaTime;
   if Time>Period then begin Amount:=FloorValue(Time/Period)*Period;Time:=Time-Amount;Result:=True;end
   else Result:=False;
  end;
 end;
begin
 if not Moving then UpdateMarked(A,DeltaTime);
 DeltaTime:=DeltaTime*1000/A^.FollowTime;Active:=False;
 if (A^.MarkedObject=nil) and (2 in A^.Flags29C) and not Moving then begin
  Active:=True;
  if FreeStep(A^.Timer2B8,A^.Value230) then begin
   if Amount>1 then Amount:=1;
   A^.CurrentDirection:=SlerpVector(A^.CurrentDirection,A^.RequestedDirection,Amount);NormalizeInPlace(A^.CurrentDirection);
  end;
  if 0 in A^.Flags29C then begin
   if FreeStep(A^.Timer2C0,A^.Value234) then begin
    A^.Value288:=A^.Value288+Amount;
    if A^.Value288>A^.Value218 then begin A^.Value288:=A^.Value218;A^.Flags29C:=A^.Flags29C-[0];end;
   end;
  end else if 1 in A^.Flags29C then begin
   if FreeStep(A^.Timer2C8,A^.Value238) then begin
    A^.Value288:=A^.Value288-Amount;
    if A^.Value288<=0 then begin A^.Value288:=0;A^.Flags29C:=A^.Flags29C-[1,2];end;
   end;
  end;
  if FreeStep(A^.Timer2B0,A^.Value22C) then begin
   Height:=TerrainHeight(A,A^.SmoothTarget.X+A^.SmoothRelative.X,A^.SmoothTarget.Z+A^.SmoothRelative.Z);
   Height:=A^.SmoothTarget.Y+A^.SmoothRelative.Y-Height;
   if Height<A^.MaxRelativeHeight then Height:=A^.MaxRelativeHeight
   else if Height>A^.MinRelativeHeight then Height:=A^.MinRelativeHeight;
   Height:=(Height-A^.MaxRelativeHeight)/(A^.MinRelativeHeight-A^.MaxRelativeHeight);
   A^.SmoothTarget:=AddVector(A^.SmoothTarget,ScaleVector(A^.CurrentDirection,(A^.Value214*Height+A^.Value288)*Amount*A^.Value2A8));
  end;
 end;
 if (3 in A^.Flags29C) and not Moving then begin
  if FreeStep(A^.Timer2D0,A^.Value23C) then RotateInPlace(A^.SmoothRelative,A^.Value2A0*Amount*A^.Value21C);
 end;
 if (4 in A^.Flags29C) and not Moving then begin
  if FreeStep(A^.Timer2E8,A^.Value248) then begin
   Len:=VectorLength2(A^.SmoothRelative.X,A^.SmoothRelative.Z);
   if Abs(Len-A^.Height294)>0.000001 then begin
    if Amount>1 then Amount:=1;NewLen:=Lerp(Len,A^.Height294,Amount);
   end else begin A^.Flags29C:=A^.Flags29C-[4];NewLen:=A^.Height294;end;
   A^.SmoothRelative.X:=A^.SmoothRelative.X*NewLen/Len;A^.SmoothRelative.Z:=A^.SmoothRelative.Z*NewLen/Len;
  end;
 end;
 Len:=VectorLength2(A^.SmoothRelative.X,A^.SmoothRelative.Z);
 if (Len<A^.MaxTargetHeight) and not Moving then begin
  if Len<0.000001 then begin A^.SmoothRelative.X:=0;A^.SmoothRelative.Z:=A^.MaxTargetHeight;end
  else begin A^.SmoothRelative.X:=A^.SmoothRelative.X*A^.MaxTargetHeight/Len;A^.SmoothRelative.Z:=A^.SmoothRelative.Z*A^.MaxTargetHeight/Len;end;
 end;
 if 7 in A^.Flags29C then begin
  if A^.SmoothTarget.X<A^.Value1F0 then A^.SmoothTarget.X:=A^.Value1F0;
  if A^.SmoothTarget.X>A^.Value1F4 then A^.SmoothTarget.X:=A^.Value1F4;
  if A^.SmoothTarget.Z<A^.Value1F8 then A^.SmoothTarget.Z:=A^.Value1F8;
  if A^.SmoothTarget.Z>A^.Value1FC then A^.SmoothTarget.Z:=A^.Value1FC;
 end;
 if (5 in A^.Flags29C) and not A^.SkipHeight then begin
  Height:=TerrainHeight(A,A^.SmoothTarget.X,A^.SmoothTarget.Z);DesiredHeight:=Height+A^.HeightOffset+A^.Value28C;
  if 4 in A^.Flags29C then A^.SmoothTarget.Y:=DesiredHeight-A^.Value28C
  else if FreeStep(A^.Timer2D8,A^.Value240) then begin
   if Amount>1 then Amount:=1;A^.SmoothTarget.Y:=Lerp(A^.SmoothTarget.Y,DesiredHeight,Amount);
  end;
  if Height+A^.Value200>A^.SmoothTarget.Y then A^.SmoothTarget.Y:=Height+A^.Value200;
 end;
 BaseHeight:=RelativeCameraHeight(A,A^.SmoothRelative.X,A^.SmoothRelative.Z);
 if (6 in A^.Flags29C) and not A^.SkipHeight then begin
  Height:=TerrainHeight(A,A^.SmoothTarget.X+A^.SmoothRelative.X,A^.SmoothTarget.Z+A^.SmoothRelative.Z)-A^.SmoothTarget.Y;
  DesiredHeight:=Height+BaseHeight+A^.Value290;
  if 4 in A^.Flags29C then A^.SmoothRelative.Y:=DesiredHeight-A^.Value290
  else if FreeStep(A^.Timer2E0,A^.Value244) then begin
   if Amount>1 then Amount:=1;A^.SmoothRelative.Y:=Lerp(A^.SmoothRelative.Y,DesiredHeight,Amount);
  end;
  if Height+A^.MaxRelativeHeight>A^.SmoothRelative.Y then A^.SmoothRelative.Y:=Height+A^.MaxRelativeHeight
  else if Height+A^.MinRelativeHeight<A^.SmoothRelative.Y then A^.SmoothRelative.Y:=Height+A^.MinRelativeHeight;
  if GroundProbe(A,Height,Hit,A^.SmoothTarget.X+A^.SmoothRelative.X,A^.SmoothTarget.Z+A^.SmoothRelative.Z) then begin
   Height:=Height+1;if A^.SmoothTarget.Y+A^.SmoothRelative.Y<Height then A^.SmoothRelative.Y:=Height-A^.SmoothTarget.Y;
  end;
 end else if not Moving then A^.SmoothRelative.Y:=BaseHeight;
 if A^.Bounded and not Moving and (A^.MarkedObject=nil) then begin
  Bound:=BoundedTarget(A);
  if DistanceVector(A^.SmoothTarget,Bound)>0.000001 then begin
   if Active=True then A^.SmoothTarget:=Bound else begin
    A^.OtherStartX:=A^.SmoothTarget.X;A^.OtherStartZ:=A^.SmoothTarget.Z;
    Dir:=SubtractVector(Bound,A^.SmoothTarget);Dir.Y:=0;NormalizeInPlace(Dir);
    Bound:=AddVector(Bound,ScaleVector(Dir,A^.Value348));A^.OtherDestX:=Bound.X;A^.OtherDestZ:=Bound.Z;StartOtherMovement(A,True);
   end;
  end;
 end;
end;
procedure ResetElastic(A:PCameraFrame);begin end;
procedure ResetFree(A:PCameraFrame);begin end;
procedure UpdateMarked(A:PCameraFrame;DeltaTime:Double);
var Y:Single;Unused:TVector3;
begin
 if (A^.MarkedObject<>nil) and (FollowUnitActive(A^.MarkedObject) or PFollowUnit(A^.MarkedObject)^.State^.Flags^.Active) then begin
  Y:=0;DeltaTime:=DeltaTime*1000/A^.FollowTime;if DeltaTime>1 then DeltaTime:=1;
  if A^.Flag26C then Y:=A^.SmoothTarget.Y;
  Unused.X:=GetPosition(PFollowUnit(A^.MarkedObject)^.Transform).X;Unused.Y:=0;
  Unused.Z:=GetPosition(PFollowUnit(A^.MarkedObject)^.Transform).Z;
  A^.SmoothTarget:=LerpVector(A^.SmoothTarget,GetPosition(PFollowUnit(A^.MarkedObject)^.Transform),DeltaTime);
  if A^.Flag26C then A^.SmoothTarget.Y:=Y;
  if (8 in A^.Flags29C) and not A^.Flag26C then begin
   A^.SmoothRelative:=LerpVector(A^.SmoothRelative,A^.MarkedRelative,DeltaTime*A^.Value21C);
   if EqualVector(A^.SmoothRelative,A^.MarkedRelative) then A^.Flags29C:=A^.Flags29C-[8];
  end;
 end else A^.MarkedObject:=nil;
end;
procedure ClampHeight(A:PCameraFrame;Relative,Target:Boolean);
var TH,RH,Offset:Single;Temp:TVector3;
begin
 if A^.Presets<>nil then begin
  if GetTerrain(A^.Presets^.Context)<>nil then begin
   TH:=TerrainHeight(A,GetPosition(A^.TargetObject^.Transform).X,GetPosition(A^.TargetObject^.Transform).Z);
   RH:=TerrainHeight(A,GetPosition(A^.TargetObject^.Transform).X+GetPosition(A^.Transform).X,GetPosition(A^.TargetObject^.Transform).Z+GetPosition(A^.Transform).Z);
  end else begin TH:=0;RH:=0;end;
 end else begin TH:=0;RH:=0;end;
 if Target then begin
  if not A^.Elastic then Offset:=A^.HeightOffset else Offset:=A^.MaxTargetHeight;
  if A^.SmoothTarget.Y<TH+Offset+0.000001 then begin
   Temp:=A^.SmoothTarget;Temp.Y:=TH+Offset;A^.SmoothTarget:=Temp;
  end;
 end;
 if Relative then begin
  if RH+A^.MaxRelativeHeight>A^.SmoothRelative.Y+A^.SmoothTarget.Y then
   A^.SmoothRelative.Y:=RH+A^.MaxRelativeHeight-A^.SmoothTarget.Y;
 end;
end;
procedure ApplyFocalAndFactors(A:PCameraFrame);
var Y,Low,High,Height,Factor,Shaped:Single;
begin
 if not A^.Moving and not A^.Flag114 then begin
  if not A^.SkipHeight then begin
   if A^.Elastic then begin
    Height:=TerrainHeight(A,A^.SmoothTarget.X,A^.SmoothTarget.Z);
    Y:=A^.SmoothTarget.Y;Low:=Height+A^.MaxTargetHeight;High:=A^.Value3B0;
   end else begin
    Height:=TerrainHeight(A,A^.SmoothTarget.X+A^.SmoothRelative.X,A^.SmoothTarget.Z+A^.SmoothRelative.Z);
    Y:=A^.SmoothRelative.Y+A^.SmoothTarget.Y;Low:=Height+A^.MaxRelativeHeight;High:=Height+A^.MinRelativeHeight;
   end;
   if Low<High then begin
    Y:=Clamp(Y,Low,High);Factor:=(Y-Low)/(High-Low);
    if A^.DynamicFocal then begin
     Shaped:=Shape(Factor,A^.Value360);SetFocalLength(A,Lerp(A^.Value350,A^.Value354,Shaped));
    end;
    if A^.DynamicFactor then begin
     Shaped:=Shape(Factor,A^.Value368);A^.Value36C:=Lerp(A^.Value370,A^.Value374,Shaped);
     A^.Value380:=Lerp(A^.Value384,A^.Value388,Shaped);A^.Value394:=Lerp(A^.Value398,A^.Value39C,Shaped);
    end;
   end else begin
    if A^.DynamicFocal then SetFocalLength(A,A^.Value354);
    if A^.DynamicFactor then begin A^.Value36C:=A^.Value374;A^.Value380:=A^.Value388;A^.Value394:=A^.Value39C;end;
   end;
   A^.Value358:=-1;A^.Value35C:=-1;A^.Value378:=-1;A^.Value37C:=-1;
   A^.Value38C:=-1;A^.Value390:=-1;A^.Value3A0:=-1;A^.Value3A4:=-1;
  end;
 end else begin
  if A^.Moving then InterpolateFactors(A,A^.TargetStart,A^.TargetDestination);
  if A^.Flag114 then InterpolateFactors(A,Vector3(A^.OtherStartX,0,A^.OtherStartZ),Vector3(A^.OtherDestX,0,A^.OtherDestZ));
 end;
end;
procedure ProgressCamera(A:PCameraFrame;const Times:TProgressTime);
begin
 BaseProgress(A,Times);
 if A^.ProgressEnabled then begin
  A^.SmoothRelative:=GetPosition(A^.Transform);
  A^.SmoothTarget:=GetPosition(A^.TargetObject^.Transform);
  if A^.Bounded then begin
   A^.BoundsUpdateTime:=GetSceneScale(GetScaleManager(ScriptRootSlot^))*(Times.DeltaTime*1000)/A^.BoundsUpdatePeriod+A^.BoundsUpdateTime;
   if A^.BoundsUpdateTime>1 then begin
    RebuildBounds(A);RebuildVisibleBounds(A);A^.BoundsUpdateTime:=Fraction(A^.BoundsUpdateTime);
   end;
  end;
  if A^.Flag114 then begin
   A^.WasActive:=True;UpdateOtherMovement(A,Times);
   if A^.Elastic then UpdateElastic(A,True,Times.DeltaTime) else UpdateFree(A,True,Times.DeltaTime);
  end else if A^.Moving then begin
   A^.WasActive:=True;UpdateFrameMotion(A,Times);
  end else if A^.Mode1C9 or A^.Mode1CA or A^.Mode1CB then begin
   A^.WasActive:=True;UpdateDynModes(A,Times);
  end else if A^.Flag26C and A^.Elastic then begin
   if A^.WasActive then ResetElastic(A);
   UpdateElastic(A,False,Times.DeltaTime);
  end else if A^.Flag26C then begin
   if A^.WasActive then ResetFree(A);
   UpdateFree(A,False,Times.DeltaTime);
  end else if A^.MarkedObject<>nil then begin
   UpdateMarked(A,Times.DeltaTime);UpdateFree(A,True,Times.DeltaTime);
  end else Exit;
  if not A^.SkipHeight then begin
   if A^.Moving then begin
    if A^.Elastic then ClampHeight(A,False,5 in A^.Flags29C)
    else ClampHeight(A,6 in A^.Flags29C,False);
   end else if A^.Flag114 then ClampHeight(A,True,True);
  end;
  if A^.DynamicFocal or A^.DynamicFactor or A^.Moving or A^.Flag114 then ApplyFocalAndFactors(A);
  SetPosition(A^.Transform,A^.SmoothRelative);
  SetPosition(A^.TargetObject^.Transform,A^.SmoothTarget);
 end;
end;
procedure StartOtherMovement(A:PCameraFrame;Value:Boolean);
var Height:Single;TS,TD:TVector3;
begin
 if Value then begin
  A^.Moving:=False;SetMode1C9(A,False);SetMode1CA(A,False);SetMode1CB(A,False);
  TS:=Vector3(A^.OtherStartX,A^.SmoothTarget.Y,A^.OtherStartZ);
  TD:=Vector3(A^.OtherDestX,A^.SmoothTarget.Y,A^.OtherDestZ);
  PrepareInterpolation(A,TS,TD,A^.SmoothRelative,A^.SmoothRelative);
 end else if A^.Elastic then begin
  Height:=TerrainHeight(A,A^.SmoothTarget.X,A^.SmoothTarget.Z);A^.Value3AC:=Height+A^.MinTargetHeight;
  if A^.Value3AC>A^.SmoothTarget.Y then begin
   A^.Value3B0:=A^.Value3AC;SetElasticHeight(A,A^.SmoothTarget.Y-Height);
   A^.Height320:=(A^.Height294-A^.MaxTargetHeight)/(A^.MinTargetHeight-A^.MaxTargetHeight);
  end else begin
   A^.Value3B0:=A^.SmoothTarget.Y;SetElasticHeight(A,A^.MinTargetHeight);A^.Height320:=1;
  end;
 end;
 A^.Flag114:=Value;A^.OtherElapsed:=0;
 A^.OtherStartX:=PTransformData(A^.TargetObject^.Transform)^.Vector.X;
 A^.OtherStartZ:=PTransformData(A^.TargetObject^.Transform)^.Vector.Z;
 A^.Flags29C:=A^.Flags29C-[0,1,2];
end;
function RelativeCameraHeight(A:PCameraFrame;X,Z:Single):Single;
begin
 Result:=(Sin(VectorLength2(X,Z)*(Pi/2)/A^.MinTargetHeight-(Pi/2))+1)*A^.MinRelativeHeight;
end;
function CameraHeight(A:PCameraFrame;const V:TVector3):Single;
var Y,Height:Single;
begin
 if V.Y>A^.Value3B0 then Result:=1 else begin
  Height:=TerrainHeight(A,V.X,V.Z);Y:=V.Y-Height;
  Result:=(Y-A^.MaxTargetHeight)/(A^.Value3B0-A^.MaxTargetHeight-Height);
  Result:=Clamp(Result,0,1);
 end;
end;
procedure NormalizePresetElastic(A:PCameraFrame;Value:PCameraPreset);
var Height,Y,BaseHeight:Single;T,R:TVector3;Hit:TVector4;
begin
 if Value<>nil then begin
  T:=Vector3(Value^.Target.X,Value^.Target.Y,Value^.Target.Z);
  R:=Vector3(Value^.RelativePosition.X,Value^.RelativePosition.Y,Value^.RelativePosition.Z);
  if 7 in A^.Flags29C then begin
   if T.X+R.X<A^.Value1F0 then T.X:=A^.Value1F0-R.X;
   if T.X+R.X>A^.Value1F4 then T.X:=A^.Value1F4-R.X;
   if T.Z+R.Z<A^.Value1F8 then T.Z:=A^.Value1F8-R.Z;
   if T.Z+R.Z>A^.Value1FC then T.Z:=A^.Value1FC-R.Z;
  end;
  if 5 in A^.Flags29C then begin
   Height:=TerrainHeight(A,T.X,T.Z);Y:=Height+A^.HeightOffset+A^.Value28C;T.Y:=Y;
   if Height+A^.Value200>T.Y then T.Y:=Height+A^.Value200;
  end;
  BaseHeight:=RelativeCameraHeight(A,R.X,R.Z);
  if 6 in A^.Flags29C then begin
   Height:=TerrainHeight(A,T.X+R.X,T.Z+R.Z)-T.Y;
   Y:=Height+BaseHeight+A^.Value290;R.Y:=Y;
   if Height+A^.MaxRelativeHeight>R.Y then R.Y:=Height+A^.MaxRelativeHeight
   else if Height+A^.MinRelativeHeight<R.Y then R.Y:=Height+A^.MinRelativeHeight;
   if GroundProbe(A,Height,Hit,T.X+R.X,T.Z+R.Z) then begin
    Height:=Height+1;if T.Y+R.Y<Height then R.Y:=Height-T.Y;
   end;
  end else R.Y:=BaseHeight;
  Value^.Target.X:=T.X;Value^.Target.Y:=T.Y;Value^.Target.Z:=T.Z;
  Value^.RelativePosition.X:=R.X;Value^.RelativePosition.Y:=R.Y;Value^.RelativePosition.Z:=R.Z;
 end;
end;
procedure NormalizePresetFree(A:PCameraFrame;Value:PCameraPreset);
var Height:Single;T,R:TVector3;
begin
 if Value<>nil then begin
  T:=Vector3(Value^.Target.X,Value^.Target.Y,Value^.Target.Z);
  R:=Vector3(Value^.RelativePosition.X,Value^.RelativePosition.Y,Value^.RelativePosition.Z);
  NormalizeRelative(A,T,R);
  if 7 in A^.Flags29C then begin
   if T.X+R.X<A^.Value1F0 then T.X:=A^.Value1F0-R.X;
   if T.X+R.X>A^.Value1F4 then T.X:=A^.Value1F4-R.X;
   if T.Z+R.Z<A^.Value1F8 then T.Z:=A^.Value1F8-R.Z;
   if T.Z+R.Z>A^.Value1FC then T.Z:=A^.Value1FC-R.Z;
  end;
  if 5 in A^.Flags29C then begin
   Height:=TerrainHeight(A,T.X,T.Z);if Height+A^.Value200>T.Y then T.Y:=Height+A^.Value200;
  end;
  Value^.Target.X:=T.X;Value^.Target.Y:=T.Y;Value^.Target.Z:=T.Z;
  Value^.RelativePosition.X:=R.X;Value^.RelativePosition.Y:=R.Y;Value^.RelativePosition.Z:=R.Z;
 end;
end;
end.
