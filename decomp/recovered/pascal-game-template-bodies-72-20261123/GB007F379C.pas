unit GB007F379C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TK = class(TObject)
  procedure dep_00890CA4(X, Y, Z: Single);
  procedure dep_00890C10(X, Y, Z: Single);
end;
TS = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TK;
  F48: TK;
  F4C: TK;
  F50: TK;
  Pad1: array[0..$138-$54-1] of Byte;
  F138: TVec3;
  F144: TVec3;
  Pad2: array[0..$1C0-$150-1] of Byte;
  F1C0: TVec3;
end;
TV007F379C = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TS;
  procedure sub_007F379C(const Name: AnsiString; X, Y, Z: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
procedure TK.dep_00890CA4(X, Y, Z: Single); begin end;
procedure TK.dep_00890C10(X, Y, Z: Single); begin end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TV007F379C.sub_007F379C(const Name: AnsiString; X, Y, Z: Single);
begin
  if dep_0040BE30(Name, 'Position') then
    F14.F44.dep_00890CA4(X, Y, Z)
  else if dep_0040BE30(Name, 'Scale') then
    F14.F50.dep_00890C10(X, Y, Z)
  else if dep_0040BE30(Name, 'Direction') then
    F14.F48.dep_00890C10(X, Y, Z)
  else if dep_0040BE30(Name, 'Up') then
    F14.F4C.dep_00890C10(X, Y, Z)
  else if dep_0040BE30(Name, 'StartPosition') then
    F14.F138 := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'EndPosition') then
    F14.F144 := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'AxisAlignedToCamRot') then
    F14.F1C0 := dep_004A2144(X, Y, Z);
end;
end.
