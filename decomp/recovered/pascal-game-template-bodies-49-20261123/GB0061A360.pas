unit GB0061A360;
interface
type
TW0061A360_0 = class;
TV0061A360 = class;
TW0061A360_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061A360 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure sub_0061A360(A: TW0061A360_0; var B: AnsiString);
end;
implementation
function TW0061A360_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061A360.sub_0061A360(A: TW0061A360_0; var B: AnsiString);
begin
  if A.dep_0040BE30('Name') then begin
B := F8;
end else begin
B := '';
end;
end;
end.
