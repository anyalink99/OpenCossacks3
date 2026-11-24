unit GB00546A88;
interface
type
TV00546A88 = class;
TW00546A88_1 = class;
TV00546A88 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Byte;
  F29: Byte;
  Pad1: array[0..1] of Byte;
  F2C: Integer;
  F30: Integer;
  procedure dep_00546B10;
  function dep_00546B28: Integer;
  procedure sub_00546A88(A: TW00546A88_1);
end;
TW00546A88_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Byte;
  F29: Byte;
  Pad1: array[0..1] of Byte;
  F2C: Integer;
  F30: Integer;
  function dep_00546B4C: Integer;
  function dep_00546B1C(P0: Integer): Integer;
end;
procedure dep_00546670(P0: Integer; P1: Integer);
implementation
procedure TV00546A88.dep_00546B10;
begin end;
function TV00546A88.dep_00546B28: Integer;
begin Result := 0; end;
function TW00546A88_1.dep_00546B4C: Integer;
begin Result := 0; end;
function TW00546A88_1.dep_00546B1C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00546670(P0: Integer; P1: Integer);
begin end;
procedure TV00546A88.sub_00546A88(A: TW00546A88_1);
var L0: Integer; I1: Integer;
begin
  dep_00546B10;
  L0 := A.dep_00546B4C;
  for I1 := 0 to (L0 - 1) do begin
dep_00546670(dep_00546B28, A.dep_00546B1C(I1));
end;
  F8 := A.F8;
  FC := A.FC;
  F10 := A.F10;
  F14 := A.F14;
  F18 := A.F18;
  F1C := A.F1C;
  F20 := A.F20;
  F24 := A.F24;
  F28 := A.F28;
  F29 := A.F29;
  F2C := A.F2C;
  F30 := A.F30;
end;
end.
