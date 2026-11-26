unit GB0051FA14;
//M TX.Create
//B TP.Create=404544
interface
type
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  F4: AnsiString;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  constructor Create(const N: AnsiString; A, B: Integer);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
constructor TP.Create; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
constructor TX.Create(const N: AnsiString; A, B: Integer);
begin
  if N = '' then F4 := 'unnamed' + dep_0040C758(Integer(Self))
  else F4 := N;
  F10 := A;
  F8 := B;
  FC := 0;
  inherited Create;
end;
end.
