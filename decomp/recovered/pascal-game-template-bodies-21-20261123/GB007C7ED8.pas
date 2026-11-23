unit GB007C7ED8;
interface
type
TV007C7ED8 = class;
TW007C7ED8_1 = class;
TW007C7ED8_2 = class;
TW007C7ED8_3 = class;
TV007C7ED8 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW007C7ED8_3;
  Pad1: array[0..3] of Byte;
  FA0: Boolean;
  Pad2: array[0..35] of Byte;
  FC8: TW007C7ED8_1;
  procedure sub_007C7ED8(A: Byte);
end;
TW007C7ED8_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007C7ED8_2;
end;
TW007C7ED8_2 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Byte;
end;
TW007C7ED8_3 = class(TObject)
  procedure dep_0081FAA0(P0: Byte);
  procedure dep_008202A0;
end;
function dep_00846764(P0: TObject; P1: TObject): Boolean;
implementation
procedure TW007C7ED8_3.dep_0081FAA0(P0: Byte);
begin end;
procedure TW007C7ED8_3.dep_008202A0;
begin end;
function dep_00846764(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV007C7ED8.sub_007C7ED8(A: Byte);
var L0: TW007C7ED8_1;
begin
  L0 := FC8;
  if dep_00846764(L0, L0.F8) then Exit;
  if A = FC8.F8.F24 then Exit;
  if FA0 then begin
F98.dep_0081FAA0(1);
end;
  FC8.F8.F24 := A;
  if not FA0 then Exit;
  F98.dep_008202A0;
end;
end.
