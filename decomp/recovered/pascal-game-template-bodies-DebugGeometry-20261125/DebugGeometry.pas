unit DebugGeometry;
interface

type
  TVector = record X, Y, Z: Single end;
procedure Segment(const Name: AnsiString; const A, B: TVector; Red, Green, Blue: Single); stdcall;
procedure DebugDrawBox(const Name: AnsiString; X,Y,Z,Size,Red,Green,Blue: Single); stdcall;
procedure DebugDrawAxis(const Name: AnsiString; X,Y,Z,NX,NY,NZ,Red,Green,Blue: Single); stdcall;
implementation

procedure DebugDrawLine(const Name: AnsiString; X,Y,Z,XX,YY,ZZ,Red,Green,Blue: Single); stdcall;
begin end;
function Vector(X,Y,Z: Single): TVector;
begin end;
function Offset(const Center, Direction: TVector; Scale: Single): TVector;
begin end;
function LengthOf(const V: TVector): Single;
begin end;
procedure Normalize(var V: TVector);
begin end;

procedure Segment(const Name: AnsiString; const A, B: TVector; Red, Green, Blue: Single); stdcall;
begin
  DebugDrawLine(Name,A.X,A.Y,A.Z,B.X,B.Y,B.Z,Red,Green,Blue);
end;

procedure DebugDrawBox(const Name: AnsiString; X,Y,Z,Size,Red,Green,Blue: Single); stdcall;
var Center: TVector;
begin
  Center.X := X;
  Center.Y := Y;
  Center.Z := Z;
  Segment(Name, Offset(Center, Vector(-1, -1, -1), Size),
    Offset(Center, Vector(1, -1, -1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(-1, -1, 1), Size),
    Offset(Center, Vector(1, -1, 1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(-1, 1, -1), Size),
    Offset(Center, Vector(1, 1, -1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(-1, 1, 1), Size),
    Offset(Center, Vector(1, 1, 1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(-1, -1, -1), Size),
    Offset(Center, Vector(-1, 1, -1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(1, -1, -1), Size),
    Offset(Center, Vector(1, 1, -1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(-1, -1, 1), Size),
    Offset(Center, Vector(-1, 1, 1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(1, -1, 1), Size),
    Offset(Center, Vector(1, 1, 1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(-1, -1, -1), Size),
    Offset(Center, Vector(-1, -1, 1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(-1, 1, -1), Size),
    Offset(Center, Vector(-1, 1, 1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(1, -1, -1), Size),
    Offset(Center, Vector(1, -1, 1), Size), Red, Green, Blue);
  Segment(Name, Offset(Center, Vector(1, 1, -1), Size),
    Offset(Center, Vector(1, 1, 1), Size), Red, Green, Blue);

end;

procedure DebugDrawAxis(const Name: AnsiString; X,Y,Z,NX,NY,NZ,Red,Green,Blue: Single); stdcall;
var Axis: TVector;
begin
  Axis := Vector(NX, NY, NZ);
  if LengthOf(Axis) > 1E-6 then
  begin
    Normalize(Axis);
    DebugDrawBox(Name,X,Y,Z,0.005,Red,Green,Blue);
    DebugDrawLine(Name,X,Y,Z,X+Axis.X,Y+Axis.Y,Z+Axis.Z,Red,Green,Blue);
  end;
end;
end.
