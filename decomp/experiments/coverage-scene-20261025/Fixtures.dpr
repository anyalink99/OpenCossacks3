program Fixtures;
{$APPTYPE CONSOLE}
uses SysUtils,ScenePrimitives;
type TFixture=class(TTransformView)
  Notifications:Integer;
  procedure Changed(Sender:TObject);override;
end;
var Checks:Integer;
procedure Require(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('fixture assertion failed');end;
procedure TFixture.Changed(Sender:TObject);begin Require(Sender=Self);Inc(Notifications);end;
var A:TFixture;V:TVector3;Q:TVector4;Kind:Integer;
begin
 A:=TFixture.Create;
 try
  A.Coordinates.X:=1;A.Coordinates.Y:=2;A.Coordinates.Z:=3;A.Coordinates.W:=7;
  V.X:=2;V.Y:=-4;V.Z:=5;A.Translate(V);
  Require((A.Coordinates.X=3)and(A.Coordinates.Y=-2)and(A.Coordinates.Z=8)and(A.Coordinates.W=7));Require(A.Notifications=1);
  A.TranslateAffine(V);Require((A.Coordinates.X=5)and(A.Coordinates.Y=-6)and(A.Coordinates.Z=13)and(A.Coordinates.W=7));Require(A.Notifications=2);
  Q.X:=11;Q.Y:=12;Q.Z:=13;Q.W:=14;
  for Kind:=0 to 2 do begin
   A.CoordinateKind:=Kind;A.AssignVector(Q);
   Require((A.Coordinates.X=11)and(A.Coordinates.Y=12)and(A.Coordinates.Z=13));
   if Kind=0 then Require(A.Coordinates.W=1)else if Kind=1 then Require(A.Coordinates.W=0)else Require(A.Coordinates.W=14);
  end;
  A.SetComponent(1,-9);Require(A.Coordinates.Y=-9);Require(A.Notifications=6);
 finally A.Free;end;
 Writeln('fixture checks: ',Checks);
end.
