unit GB0061F9EC;
interface
type
TW0061F9EC_0 = class;
TV0061F9EC = class;
TW0061F9EC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F9EC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_0061F9EC(A: TW0061F9EC_0; var B: AnsiString);
end;
implementation
function TW0061F9EC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061F9EC.sub_0061F9EC(A: TW0061F9EC_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
