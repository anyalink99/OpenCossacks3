unit GB007CCE70;
interface
type TMP007CCE70_110 = procedure(P0: Integer) of object;
type
TV007CCE70 = class;
TW007CCE70_1 = class;
TW007CCE70_2 = class;
TW007CCE70_3 = class;
TW007CCE70_4 = class;
TV007CCE70 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CCE70_4;
  Pad1: array[0..67] of Byte;
  F110: TMP007CCE70_110;
  Pad2: array[0..15] of Byte;
  F128: TW007CCE70_1;
  Pad3: array[0..7] of Byte;
  F134: Integer;
  procedure dep_007CA4F8(P0: Integer);
  procedure sub_007CCE70(A: Integer);
end;
TW007CCE70_1 = class(TObject)
  function dep_004056C0: Integer;
end;
TW007CCE70_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007CCE70_3;
end;
TW007CCE70_3 = class(TObject)
  function dep_00863C3C(P0: TObject): Integer;
end;
TW007CCE70_4 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW007CCE70_2;
end;
implementation
procedure TV007CCE70.dep_007CA4F8(P0: Integer);
begin end;
function TW007CCE70_1.dep_004056C0: Integer;
begin Result := 0; end;
function TW007CCE70_3.dep_00863C3C(P0: TObject): Integer;
begin Result := 0; end;
procedure TV007CCE70.sub_007CCE70(A: Integer);
begin
  if F128.dep_004056C0 > 0 then begin
if F134 < 0 then begin
F134 := FC8.F28.F10.dep_00863C3C(F128);
end;
dep_007CA4F8(F134);
end;
  if not Assigned(F110) then Exit;
  F110(A);
end;
end.
