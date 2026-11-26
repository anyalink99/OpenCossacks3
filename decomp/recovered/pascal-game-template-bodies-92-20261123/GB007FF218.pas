// symbol=GB007FF218.sub_007FF218 keep=@Outer
unit GB007FF218;
interface
type
  TVec4 = record A, B, C, D: Single; end;
  PVec4 = ^TVec4;
  T32 = record A: array[0..7] of Single; end;
  TObj = class(TObject)
    Pad0: array[0..$B8-4-1] of Byte;
    FB8: Single;
    FBC: Single;
  end;
var dep_008FC98C: PVec4; dep_008FCC94: PVec4;
function dep_004A257C(const A: TVec4; const B: T32): TVec4;
function dep_004A34A0(const A: TVec4): TVec4;
function dep_004A76EC(const A: T32; const B: TVec4; var C: TVec4; D: Single; var E, F: TVec4): Integer;
procedure Outer;
implementation
function dep_004A257C(const A: TVec4; const B: T32): TVec4; begin Result := A; end;
function dep_004A34A0(const A: TVec4): TVec4; begin Result := A; end;
function dep_004A76EC(const A: T32; const B: TVec4; var C: TVec4; D: Single; var E, F: TVec4): Integer; begin Result := 0; end;
procedure Outer;
var X: Integer; XA: Pointer absolute X; O: TObj; PL: T32;
  function dep_007FF020(const A, B: TVec4): TVec4;
  begin
    if O = nil then Result := A else Result := B;
  end;
  function sub_007FF218(var P: TVec4; B: Boolean): TVec4;
  var L10, L20, L30, L40, L50: TVec4;
  begin

    L50 := dep_004A34A0(dep_004A257C(P, PL));
    if dep_004A76EC(PL, L50, dep_008FC98C^, O.FBC, L10, L20) > 1 then
    begin
      if B and (dep_004A76EC(PL, L50, dep_008FC98C^, O.FB8, L30, L40) > 0) then
        Result := dep_007FF020(L10, L30)
      else
        Result := dep_007FF020(L10, L20);
      P := L10;
    end
    else
      Result := dep_008FCC94^;
  end;
var V: TVec4;
begin
  sub_007FF218(V, False);
end;
end.
