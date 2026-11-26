unit GB00572D5C;
interface
type
TC00572628 = class(TObject)
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  constructor Create(C: TClass);
end;
TX = class(TP)
  F18: TObject;
  F1C: Integer;
  constructor Create(P1: TObject; P2: Integer);
end;
implementation
constructor TP.Create(C: TClass); begin end;
constructor TX.Create(P1: TObject; P2: Integer);
begin
  inherited Create(TC00572628);
  F18 := P1;
  F1C := P2;
end;
end.
