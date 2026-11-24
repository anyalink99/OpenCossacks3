unit GB006265E0;
interface
type
TW006265E0_0 = class;
TV006265E0 = class;
TW006265E0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006265E0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_006265E0(A: TW006265E0_0; var B: AnsiString);
end;
implementation
function TW006265E0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006265E0.sub_006265E0(A: TW006265E0_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
