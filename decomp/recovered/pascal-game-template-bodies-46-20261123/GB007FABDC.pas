unit GB007FABDC;
interface
type
TW007FABDC_0 = class;
TW007FABDC_1 = class;
TW007FABDC_2 = class;
TV007FABDC = class;
TW007FABDC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW007FABDC_1 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW007FABDC_2;
end;
TW007FABDC_2 = class(TObject)
  procedure dep_004EF2C0(const P0: AnsiString);
end;
TV007FABDC = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007FABDC_1;
  Pad1: array[0..3] of Byte;
  F1C: AnsiString;
  Pad2: array[0..7] of Byte;
  F28: AnsiString;
  procedure sub_007FABDC(A: TW007FABDC_0; B: AnsiString);
end;
implementation
function TW007FABDC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW007FABDC_2.dep_004EF2C0(const P0: AnsiString);
begin end;
procedure TV007FABDC.sub_007FABDC(A: TW007FABDC_0; B: AnsiString);
begin
  if A.dep_0040BE30('LibMaterialName') then begin
F14.FA0.dep_004EF2C0(B);
end else begin
if A.dep_0040BE30('OnEndTimeState') then begin
F1C := B;
end else begin
if not A.dep_0040BE30('AnimNameOnly') then Exit;
F28 := B;
end;
end;
end;
end.
