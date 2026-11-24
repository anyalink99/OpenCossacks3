unit GB005DD140;
interface
type
TV005DD140 = class;
TP005DD140 = class(TObject) constructor Create; end;
TV005DD140 = class(TP005DD140)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
  constructor Create;
end;
implementation
constructor TP005DD140.Create;
begin end;
constructor TV005DD140.Create;
begin
  inherited Create;
  FC := '';
  F10 := 0;
end;
end.
