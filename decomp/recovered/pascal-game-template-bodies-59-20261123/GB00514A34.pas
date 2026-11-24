unit GB00514A34;
interface
type
TV00514A34 = class;
TP00514A34 = class(TObject) constructor Create; end;
TV00514A34 = class(TP00514A34)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  Pad1: array[0..7] of Byte;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Integer;
  Pad2: array[0..3] of Byte;
  F40: Integer;
  F44: Boolean;
  F45: Boolean;
  constructor Create;
end;
implementation
constructor TP00514A34.Create;
begin end;
constructor TV00514A34.Create;
begin
  inherited Create;
  F20 := 1.0;
  F24 := 1.0;
  F28 := 100.0;
  F2C := 360.0;
  F30 := 360.0;
  F34 := 0.0;
  F14 := 0;
  F44 := False;
  F40 := 0;
  F38 := 1;
  F45 := False;
end;
end.
