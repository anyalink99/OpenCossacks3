unit GB007E6DF0;
interface
type
TW007E6DF0_0 = class;
TV007E6DF0 = class;
TW007E6DF0_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  function dep_007E6E84: Integer;
  function dep_007E6E98(P0: Integer): Integer;
end;
TV007E6DF0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  procedure dep_007E6E8C;
  function dep_007E6E58: Integer;
  procedure sub_007E6DF0(A: TW007E6DF0_0);
end;
procedure dep_007E6B24(P0: Integer; P1: Integer);
implementation
function TW007E6DF0_0.dep_007E6E84: Integer;
begin Result := 0; end;
function TW007E6DF0_0.dep_007E6E98(P0: Integer): Integer;
begin Result := 0; end;
procedure TV007E6DF0.dep_007E6E8C;
begin end;
function TV007E6DF0.dep_007E6E58: Integer;
begin Result := 0; end;
procedure dep_007E6B24(P0: Integer; P1: Integer);
begin end;
procedure TV007E6DF0.sub_007E6DF0(A: TW007E6DF0_0);
var L0: Integer; I1: Integer; S0: Integer;
begin
  if A = nil then Exit;
  dep_007E6E8C;
  L0 := A.dep_007E6E84;
  for I1 := 0 to (L0 - 1) do begin
S0 := A.dep_007E6E98(I1);
dep_007E6B24(dep_007E6E58, S0);
end;
  F8 := A.F8;
  FC := A.FC;
  F10 := A.F10;
  F14 := A.F14;
  F18 := A.F18;
end;
end.
