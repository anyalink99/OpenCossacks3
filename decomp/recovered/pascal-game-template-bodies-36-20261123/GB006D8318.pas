unit GB006D8318;
interface
type
TW006D8318_0 = class;
TV006D8318 = class;
TW006D8318_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D8318 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  function sub_006D8318(A: TW006D8318_0): Integer;
end;
implementation
function TW006D8318_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV006D8318.sub_006D8318(A: TW006D8318_0): Integer;
begin
  if A.dep_0040BE30('MaterialIndex') then begin
Result := F14;
Exit;
end;
  if A.dep_0040BE30('HighlightRender') then begin
Result := F10;
end else begin
Result := 0;
end;
end;
end.
