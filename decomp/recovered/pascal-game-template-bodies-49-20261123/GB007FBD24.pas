unit GB007FBD24;
interface
type
TW007FBD24_0 = class;
TW007FBD24_1 = class;
TW007FBD24_2 = class;
TV007FBD24 = class;
TW007FBD24_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW007FBD24_1 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
end;
TW007FBD24_2 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW007FBD24_1;
end;
TV007FBD24 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007FBD24_2;
  Pad1: array[0..3] of Byte;
  F1C: AnsiString;
  Pad2: array[0..7] of Byte;
  F28: AnsiString;
  procedure sub_007FBD24(A: TW007FBD24_0; var B: AnsiString);
end;
implementation
function TW007FBD24_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV007FBD24.sub_007FBD24(A: TW007FBD24_0; var B: AnsiString);
begin
  if A.dep_0040BE30('LibMaterialName') then begin
B := F14.FA0.F3C;
end else begin
if A.dep_0040BE30('OnEndTimeState') then begin
B := F1C;
end else begin
if A.dep_0040BE30('AnimNameOnly') then begin
B := F28;
end else begin
B := '';
end;
end;
end;
end;
end.
