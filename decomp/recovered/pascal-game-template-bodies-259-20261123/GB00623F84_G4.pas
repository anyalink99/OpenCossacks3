unit GB00623F84_G4;
//SYM dep_00623F84
//EXTRA GC00623F84_G4.pas
{ XBehaviours: the nested launch procedure of TXThrowBehaviour's ballistic aim (parent
  0062404C, accepted in round 131; declarations copied from it). It turns the horizontal
  direction to the target up by the launch angle and sets the start velocity:
  Dir := Normalize(Target - Pos with Y = 0), rotated about Dir x YVector by -Angle;
  horizontal speed Cos(Angle) * Speed, vertical speed Sin(Angle) * Speed. }
interface
{$G+}
uses GC00623F84_G4;
type
T44 = class(TObject)
  Pad: array[4..$1F] of Byte;
  F20: Single;
  function dep_00890D28: TVec3;
end;
T4C = class(TObject)
  Pad: array[4..$43] of Byte;
  F44: T44;
end;
TX = class(TObject)
  Pad4: array[4..$B] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  Pad18: array[$18..$1B] of Byte;
  F1C: Single;
  Pad20: array[$20..$27] of Byte;
  F28: TVec3;
  Pad34: array[$34..$3B] of Byte;
  F3C: Single;
  Pad40: array[$40..$4F] of Byte;
  F50: Single;
  F54: Single;
  F58: Boolean;
  F5C: TVec3;
  function dep_004CC5C8: T4C;
  procedure sub_0062404C;
end;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A64E4(A: Single): Single;
function dep_004A2504(const A, B: TVec3): TVec3;                    { VectorSubtract }
procedure dep_004A328C(var V: TVec3);                               { NormalizeVector }
function dep_004A2A60(const A, B: TVec3): TVec3;                    { VectorCrossProduct }
procedure dep_004A3A84(var R: TVec3; const T: TVec3; A: Single);    { RotateVector }
implementation
function T44.dep_00890D28: TVec3; begin end;
function TX.dep_004CC5C8: T4C; begin Result := nil; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A3A84(var R: TVec3; const T: TVec3; A: Single); begin end;
procedure TX.sub_0062404C;
var A, Ang, V, D, H, Z: Single; I: Integer;
  procedure dep_00623F84(Angle: Single);
  var
    Dir, Axis: TVec3;
  begin
    Dir := dep_004A2504(F5C, dep_004CC5C8.F44.dep_00890D28);
    Dir.Y := 0;
    dep_004A328C(Dir);
    Axis := dep_004A2A60(Dir, dep_008F4A74);
    dep_004A3A84(Dir, Axis, -Angle);
    F28 := Dir;
    F50 := Cos(Angle) * FC;
    F14 := Sin(Angle) * FC;
    F54 := 0;
    F1C := Abs(Sin(Angle) * F10);
    F58 := True;
  end;
begin
  D := dep_005103E0(dep_004CC5C8.F44.dep_00890D28, F5C);
  H := F5C.Y - dep_004CC5C8.F44.F20;
  Z := 0;
  for I := -90 to 90 do begin
    Ang := dep_004A64E4(I);
    if Sqr(Cos(Ang) * FC) - 2 * Z * D >= 0 then begin
      V := D / (Cos(Ang) * FC);
      A := Sin(Ang) * (V * FC) - Sqr(V) * F3C / 2;
      if A > H then begin
        dep_00623F84(Ang);
        Exit;
      end;
    end;
  end;
  dep_00623F84(Pi / 4);
end;
end.
