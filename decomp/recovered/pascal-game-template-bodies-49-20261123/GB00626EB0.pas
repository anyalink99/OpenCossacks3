unit GB00626EB0;
interface
type
TW00626EB0_0 = class;
TV00626EB0 = class;
TW00626EB0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00626EB0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_00626EB0(A: TW00626EB0_0; var B: AnsiString);
end;
implementation
function TW00626EB0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00626EB0.sub_00626EB0(A: TW00626EB0_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
