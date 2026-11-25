unit GB007445E8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TW007445E8_1 = class(TObject)
  Pad0: array[0..235] of Byte;
  FF0: TVec4;
end;
TW007445E8_0 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW007445E8_1;
end;
TV007445E8 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW007445E8_0;
  Pad1: array[0..211] of Byte;
  F134: TVec3;
  F140: TVec3;
  procedure sub_007445E8(X, Y: Integer);
end;
function dep_004D1868(O: TW007445E8_1): Integer;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
function dep_004D1B60(O: TW007445E8_1; const A: TVec4): TVec4;
function dep_004A215C(const A: TVec4): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3308(const A: TVec3): TVec3;
implementation
function dep_004D1868(O: TW007445E8_1): Integer;
begin Result := 0; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
begin end;
function dep_004D1B60(O: TW007445E8_1; const A: TVec4): TVec4;
begin end;
function dep_004A215C(const A: TVec4): TVec3;
begin end;
function dep_004A2504(const A, B: TVec3): TVec3;
begin end;
function dep_004A3308(const A: TVec3): TVec3;
begin end;
procedure TV007445E8.sub_007445E8(X, Y: Integer);
begin
  if (F5C <> nil) and (F5C.F50 <> nil) then begin
    F140 := dep_004A215C(dep_004D1B60(F5C.F50, dep_004A21E8(X, dep_004D1868(F5C.F50) - Y, 0, 0)));
    F134 := dep_004A215C(F5C.F50.FF0);
    F140 := dep_004A3308(dep_004A2504(F140, F134));
  end;
end;
end.
