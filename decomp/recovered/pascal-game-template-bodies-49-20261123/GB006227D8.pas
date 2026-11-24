unit GB006227D8;
interface
type
TW006227D8_0 = class;
TV006227D8 = class;
TW006227D8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006227D8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_006227D8(A: TW006227D8_0; var B: AnsiString);
end;
implementation
function TW006227D8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006227D8.sub_006227D8(A: TW006227D8_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
