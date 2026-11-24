unit GB00613CE0;
interface
type
TV00613CE0 = class;
TP00613CE0 = class(TObject) constructor Create; end;
TV00613CE0 = class(TP00613CE0)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  constructor Create;
end;
implementation
constructor TP00613CE0.Create;
begin end;
constructor TV00613CE0.Create;
begin
  inherited Create;
  FC := 0;
  F10 := 'misc';
  F14 := '@pool';
end;
end.
