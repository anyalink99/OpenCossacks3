unit GB00627DD4;
interface
type
TW00627DD4_0 = class;
TV00627DD4 = class;
TW00627DD4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00627DD4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_00627DD4(A: TW00627DD4_0; var B: AnsiString);
end;
implementation
function TW00627DD4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00627DD4.sub_00627DD4(A: TW00627DD4_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
