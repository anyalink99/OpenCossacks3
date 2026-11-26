unit GB005DD490;
interface
type
TC005DCE18 = class(TObject)
end;
TP = class(TObject)
  constructor dep_00425BD4(C: TClass);
end;
TX = class(TP)
  Pad: array[0..$18-5] of Byte;
  F18: AnsiString;
  constructor Create;
end;
implementation
constructor TP.dep_00425BD4(C: TClass); begin end;
constructor TX.Create;
begin
  inherited dep_00425BD4(TC005DCE18);
  F18 := '';
end;
end.
