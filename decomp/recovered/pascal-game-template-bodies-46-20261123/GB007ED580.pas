unit GB007ED580;
interface
type
TV007ED580 = class;
TW007ED580_1 = class;
TW007ED580_2 = class;
TW007ED580_3 = class;
TV007ED580 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  Pad1: array[0..11] of Byte;
  F24: TW007ED580_2;
  F28: AnsiString;
  Pad2: array[0..11] of Byte;
  F38: TW007ED580_3;
  F3C: Integer;
  F40: Integer;
  procedure dep_004C4490(P0: TObject);
  procedure dep_007ED6C8(P0: Integer);
  procedure dep_007ED6E4(P0: Integer);
  procedure dep_007ED6F4(P0: Integer);
  procedure dep_007ED704(P0: Integer);
  procedure dep_007ED7B0(P0: Integer);
  procedure dep_007ED510(P0: TObject);
  procedure sub_007ED580(A: TW007ED580_1; B: Integer);
end;
TW007ED580_1 = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042AD70: AnsiString;
end;
TW007ED580_2 = class(TObject)
  procedure dep_004C48A4(P0: TObject);
end;
TW007ED580_3 = class(TObject)
  procedure dep_007ED19C(P0: Integer);
  procedure dep_007ED1AC(P0: Integer);
  procedure dep_007ED1BC(P0: Integer);
  procedure dep_007ED1CC(P0: Integer);
end;
implementation
procedure TV007ED580.dep_004C4490(P0: TObject);
begin end;
procedure TV007ED580.dep_007ED6C8(P0: Integer);
begin end;
procedure TV007ED580.dep_007ED6E4(P0: Integer);
begin end;
procedure TV007ED580.dep_007ED6F4(P0: Integer);
begin end;
procedure TV007ED580.dep_007ED704(P0: Integer);
begin end;
procedure TV007ED580.dep_007ED7B0(P0: Integer);
begin end;
procedure TV007ED580.dep_007ED510(P0: TObject);
begin end;
function TW007ED580_1.dep_0042A020: Integer;
begin Result := 0; end;
function TW007ED580_1.dep_0042AD70: AnsiString;
begin Result := ''; end;
procedure TW007ED580_2.dep_004C48A4(P0: TObject);
begin end;
procedure TW007ED580_3.dep_007ED19C(P0: Integer);
begin end;
procedure TW007ED580_3.dep_007ED1AC(P0: Integer);
begin end;
procedure TW007ED580_3.dep_007ED1BC(P0: Integer);
begin end;
procedure TW007ED580_3.dep_007ED1CC(P0: Integer);
begin end;
procedure TV007ED580.sub_007ED580(A: TW007ED580_1; B: Integer);
var L0: Integer;
begin
  dep_004C4490(A);
  L0 := A.dep_0042A020;
  F24.dep_004C48A4(A);
  F28 := A.dep_0042AD70;
  dep_007ED6C8(A.dep_0042A020);
  F10 := A.dep_0042A020;
  F14 := A.dep_0042A020;
  dep_007ED6E4(A.dep_0042A020);
  dep_007ED6F4(A.dep_0042A020);
  dep_007ED704(A.dep_0042A020);
  if L0 >= 1 then begin
dep_007ED7B0(A.dep_0042A020);
end;
  if L0 >= 2 then begin
F38.dep_007ED19C(A.dep_0042A020);
F38.dep_007ED1AC(A.dep_0042A020);
F38.dep_007ED1BC(A.dep_0042A020);
F38.dep_007ED1CC(A.dep_0042A020);
F3C := A.dep_0042A020;
F40 := A.dep_0042A020;
end;
  if L0 < 3 then Exit;
  dep_007ED510(A);
end;
end.
