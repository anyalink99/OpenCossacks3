unit GB00840864;
interface
type
TV00840864 = class;
TP00840864 = class(TObject) constructor Create; end;
TV00840864 = class(TP00840864)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
  constructor Create;
end;
implementation
constructor TP00840864.Create;
begin end;
constructor TV00840864.Create;
begin
  inherited Create;
  FC := '';
  F10 := '';
  F14 := 1065353216;
  F18 := 1065353216;
end;
end.
