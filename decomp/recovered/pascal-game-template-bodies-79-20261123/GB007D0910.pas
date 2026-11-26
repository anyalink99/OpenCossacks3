unit GB007D0910;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuat = record X, Y, Z, W: Single; end;
{$A1}
TJ = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TQuat;
end;
T70 = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: TJ;
  F4C: TJ;
  Pad1: array[0..$70-$50-1] of Byte;
  F70: T70;
  Pad2: array[0..$10C-$74-1] of Byte;
  F10C: Boolean;
  function dep_004CA558: TQuat;
end;
TX = class(TObject)
  F4: Integer;
  F8: TOb;
  procedure sub_007D0910(A: Single);
end;
{$A8}
function dep_004A64E4(S: Single): Extended;
function dep_004A3B68(const Q1, Q2: TQuat; T: Single): TQuat;
function dep_004A31C8(X, Y, Z: Single): Extended;
function dep_004A6838(S: Single): Extended;
function dep_004A6520(S: Single): Extended;
implementation
function TOb.dep_004CA558: TQuat; begin end;
function dep_004A64E4(S: Single): Extended; begin end;
function dep_004A3B68(const Q1, Q2: TQuat; T: Single): TQuat; begin end;
function dep_004A31C8(X, Y, Z: Single): Extended; begin end;
function dep_004A6838(S: Single): Extended; begin end;
function dep_004A6520(S: Single): Extended; begin end;
procedure TX.sub_007D0910(A: Single);
var O: TOb; L: TQuat; V: Single;
begin
  A := dep_004A64E4(A);
  O := F8;
  O.F4C.F1C := dep_004A3B68(O.F4C.F1C, O.F48.F1C, A);
  L := O.dep_004CA558;
  V := -dep_004A6520(dep_004A6838(dep_004A31C8(L.Y, L.X, L.Z)));
  if L.X < 0.0 then
  begin
    if L.Y < 0.0 then V := 180.0 - V
    else V := -180.0 - V;
  end;
  O.F70.F24 := V;
  O.F10C := True;
end;
end.
