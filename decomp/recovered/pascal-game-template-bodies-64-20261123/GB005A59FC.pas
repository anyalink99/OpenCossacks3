unit GB005A59FC;
interface
type TS8 = set of 0..7;
type
TV005A59FC = class;
TP005A59FC = class(TObject) constructor Create; end;
TV005A59FC = class(TP005A59FC)
  Pad0: array[0..55] of Byte;
  F3C: Byte;
  Pad1: array[0..322] of Byte;
  F180: Integer;
  F184: Integer;
  procedure dep_00876B7C(P0: Single);
  procedure dep_00876B9C(P0: Single);
  constructor Create;
end;
const dep_005A5A6C: Byte = 9;
implementation
procedure TV005A59FC.dep_00876B7C(P0: Single);
begin end;
procedure TV005A59FC.dep_00876B9C(P0: Single);
begin end;
constructor TP005A59FC.Create;
begin end;
constructor TV005A59FC.Create;
begin
  inherited Create;
  F3C := Byte(TS8(F3C) + TS8(dep_005A5A6C));
  dep_00876B7C(16.0);
  dep_00876B9C(16.0);
  F180 := 1;
  F184 := 1;
end;
end.
