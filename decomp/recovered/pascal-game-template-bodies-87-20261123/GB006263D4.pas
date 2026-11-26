unit GB006263D4;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  Pad1: array[0..$38-$10-1] of Byte;
  F38: Single;
  procedure sub_006263D4(const S: AnsiString; V: Single);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_006263D4(const S: AnsiString; V: Single);
begin
  if dep_0040BE30('Radius', S) then FC := V
  else if dep_0040BE30('angle', S) then F38 := V;
end;
end.
