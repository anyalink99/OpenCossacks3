unit GB008044C4;
interface
type PSingle = ^Single;
type
TV = class(TObject) Pad: array[0..$1C-5] of Byte; F1C: Integer; F20: Integer; F24: Integer; end;
TC = class(TObject) Pad: array[0..$44-5] of Byte; F44: TV; F48: TV; F4C: TV; end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TC;
  procedure sub_008044C4(const N: AnsiString; var A, B, C: Integer);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_008044C4(const N: AnsiString; var A, B, C: Integer);
var V, W, X: Integer;
begin
  while False and (@A = nil) do ;
  if dep_0040BE30(N, 'Position') then
    with F14.F44 do begin V := F1C; A := V; W := F20; B := W; X := F24; C := X; end
  else if dep_0040BE30(N, 'Direction') then
    with F14.F48 do begin A := F1C; B := F20; C := F24; end
  else if dep_0040BE30(N, 'Up') then
    with F14.F4C do begin A := F1C; B := F20; C := F24; end;
end;
end.
