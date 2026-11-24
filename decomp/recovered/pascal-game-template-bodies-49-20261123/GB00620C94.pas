unit GB00620C94;
interface
type
TW00620C94_0 = class;
TV00620C94 = class;
TW00620C94_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00620C94 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_00620C94(A: TW00620C94_0; var B: AnsiString);
end;
implementation
function TW00620C94_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00620C94.sub_00620C94(A: TW00620C94_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
