unit GB00621A60;
interface
type
TW00621A60_0 = class;
TV00621A60 = class;
TW00621A60_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00621A60 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_00621A60(A: TW00621A60_0; var B: AnsiString);
end;
implementation
function TW00621A60_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00621A60.sub_00621A60(A: TW00621A60_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
