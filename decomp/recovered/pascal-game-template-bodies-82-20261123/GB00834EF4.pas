unit GB00834EF4;
interface
type
TP = class(TObject)
  constructor Create(C: TClass);
end;
TX = class(TP)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Pointer;
  F24: Pointer;
  constructor Create;
end;
var dep_008331FC: TClass;
implementation
constructor TP.Create(C: TClass); begin end;
constructor TX.Create;
begin
  inherited Create(dep_008331FC);
  F18 := 0;
  F1C := F18;
  F20 := nil;
  F24 := F20;
end;
end.
