unit GB006256A0;
interface
type
TW006256A0_0 = class;
TV006256A0 = class;
TW006256A0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006256A0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_006256A0(A: TW006256A0_0; var B: AnsiString);
end;
implementation
function TW006256A0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006256A0.sub_006256A0(A: TW006256A0_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
