unit GB0086E588;
interface
type
TX = class(TObject)
  Pad: array[0..$8-5] of Byte;
  F8: AnsiString;
  Pad2: array[0..$38-$C-1] of Byte;
  F38: AnsiString;
  F3C: AnsiString;
  procedure sub_0086E588(const A, B: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0086E588(const A, B: AnsiString);
begin
  F38 := B;
  F3C := A;
  if dep_0040BE30(A, B) then F8 := B
  else F8 := A + '<->' + B;
end;
end.
