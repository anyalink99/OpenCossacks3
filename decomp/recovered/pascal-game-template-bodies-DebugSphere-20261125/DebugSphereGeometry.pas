unit DebugSphereGeometry;
interface
procedure DebugDrawSphere(const Name: AnsiString; X,Y,Z,Radius: Single; Slices,Stacks: Integer; Red,Green,Blue: Single); stdcall;
implementation

type TVector = record X,Y,Z: Single end;
procedure Segment(const Name: AnsiString; const A,B: TVector; Red,Green,Blue: Single); stdcall;
begin end;
function DegreesToRadians(Angle: Extended): Extended;
begin end;
procedure SinCos(Angle: Extended; var Sine, Cosine: Extended);
begin end;

procedure DebugDrawSphere(const Name: AnsiString; X,Y,Z,Radius: Single; Slices,Stacks: Integer; Red,Green,Blue: Single); stdcall;
var
  Top, Bottom, StartLongitude, EndLongitude, LatitudeStep, LongitudeStep: Extended;
  SinTop, CosTop, SinBottom, CosBottom, SinLon, CosLon: Extended;
  Latitude, NextLatitude, Longitude: Extended;
  Stack, Slice: Integer;
  Upper, Lower, Previous: TVector;
begin
  Top := DegreesToRadians(90);
  Bottom := DegreesToRadians(-90);
  StartLongitude := DegreesToRadians(0);
  EndLongitude := DegreesToRadians(360);
  LongitudeStep := (EndLongitude - StartLongitude) / Slices;
  LatitudeStep := (Top - Bottom) / Stacks;
  Latitude := Top;
  NextLatitude := Latitude - LatitudeStep;
  for Stack := 0 to Stacks - 1 do
  begin
    Longitude := StartLongitude;
    SinCos(Latitude, SinTop, CosTop);
    SinCos(NextLatitude, SinBottom, CosBottom);
    SinCos(Longitude, SinLon, CosLon);
    Upper.X := CosTop * SinLon * Radius + X;
    Upper.Y := SinTop * Radius + Y;
    Upper.Z := CosTop * CosLon * Radius + Z;
    Lower.Y := SinBottom * Radius + Y;
    Previous := Upper;
    for Slice := 0 to Slices do
    begin
      SinCos(Longitude, SinLon, CosLon);
      Upper.X := CosTop * SinLon * Radius + X;
      Upper.Z := CosTop * CosLon * Radius + Z;
      Lower.X := CosBottom * SinLon * Radius + X;
      Lower.Z := CosBottom * CosLon * Radius + Z;
      Longitude := Longitude + LongitudeStep;
      Segment(Name, Previous, Upper, Red, Green, Blue);
      Segment(Name, Upper, Lower, Red, Green, Blue);
      Previous := Lower;
    end;
    Latitude := NextLatitude;
    NextLatitude := NextLatitude - LatitudeStep;
  end;
end;
end.
