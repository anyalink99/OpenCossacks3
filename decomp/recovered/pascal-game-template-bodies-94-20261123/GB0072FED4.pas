unit GB0072FED4;
interface
type
TE = (e0, e1, e2, e3);
TR = record A: Integer; S: AnsiString; end;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Single;
  F18: array[TE] of TR;
  constructor Create;
end;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
var I: TE;
begin
  inherited Create;
  FC := 0;
  F10 := 0;
  F14 := 1;
  for I := Low(TE) to High(TE) do begin
    F18[I].A := -1;
    F18[I].S := '';
  end;
end;
end.
