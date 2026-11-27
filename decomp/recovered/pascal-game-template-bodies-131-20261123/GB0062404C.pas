unit GB0062404C;
interface
type
TVec3 = record X, Y, Z: Single; end;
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
  Pad10: array[$10..$3B] of Byte;
  F3C: Single;
  Pad40: array[$40..$5B] of Byte;
  F5C: TVec3;
  function dep_004CC5C8: T4C;
  procedure sub_0062404C;
end;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A64E4(A: Single): Single;
implementation
function T44.dep_00890D28: TVec3; begin end;
function TX.dep_004CC5C8: T4C; begin Result := nil; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
procedure TX.sub_0062404C;
var A, Ang, V, D, H, Z: Single; I: Integer;
  procedure dep_00623F84(B: Single); begin if Self = nil then Exit; FC := FC; F3C := F3C; F5C.X := 0; end;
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
