unit GB006D8204;
interface
type
TW006D8204_0 = class;
TV006D8204 = class;
TW006D8204_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D8204 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  procedure sub_006D8204(A: TW006D8204_0; B: Integer);
end;
implementation
function TW006D8204_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D8204.sub_006D8204(A: TW006D8204_0; B: Integer);
begin
  if A.dep_0040BE30('MaterialIndex') then begin
F14 := B;
end else begin
if not A.dep_0040BE30('HighlightRender') then Exit;
F10 := B;
end;
end;
end.
