unit GB00624398;
interface
type
TVec3 = record X, Y, Z: Single; end;
T44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TOb = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Single;
  F14: Single;
  Pad1: array[0..$1C-$18-1] of Byte;
  F1C: Single;
  Pad2: array[0..$28-$20-1] of Byte;
  F28: TVec3;
  Pad3: array[0..$3C-$34-1] of Byte;
  F3C: Single;
  Pad4: array[0..$50-$40-1] of Byte;
  F50: Single;
  F54: Single;
  Pad5: array[0..$5C-$58-1] of Byte;
  F5C: TVec3;
  function dep_004CC5C8: TOb;
  function sub_00624398: Boolean;
end;
{$A8}
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
implementation
function T44.dep_00890D28: TVec3; begin end;
function TX.dep_004CC5C8: TOb; begin Result := nil; end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function TX.sub_00624398: Boolean;
var T, D, A, B: Single; V: TVec3;
begin
  Result := False;
  V := dep_004CC5C8.F44.dep_00890D28;
  D := dep_005103E0(V, F5C);
  if (D > 0) and (F50 > 0) then
  begin
    T := D / F50;
    A := V.Y;
    B := F5C.Y;
    F14 := (Sqr(T) * F3C / 2 + (B - A)) / T;
    F10 := 0;
    F54 := 0;
    F1C := 0;
    F28 := dep_004A2504(F5C, V);
    F28.Y := D * F14 / F50;
    dep_004A328C(F28);
    Result := True;
  end;
end;
end.
