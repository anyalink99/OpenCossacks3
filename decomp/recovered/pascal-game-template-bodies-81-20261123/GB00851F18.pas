unit GB00851F18;
interface
type
TD00853390 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  constructor dep_00853390;
end;
TD00853390C = class of TD00853390;
TD0085637C = class(TObject)
  constructor dep_0085637C(AOwner: TObject);
  procedure dep_00855B10(A: Integer);
end;
TD0085637CC = class of TD0085637C;
TX = class(TObject)
  F4: Integer;
  F8: TD00853390;
  FC: Integer;
  F10: TD0085637C;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  procedure dep_00851D04(P: Pointer);
  constructor Create;
end;
var dep_00851B04: TD00853390C; dep_0085371C: TD0085637CC;
implementation
constructor TD00853390.dep_00853390; begin end;
constructor TD0085637C.dep_0085637C(AOwner: TObject); begin end;
procedure TD0085637C.dep_00855B10(A: Integer); begin end;
procedure TX.dep_00851D04(P: Pointer); begin end;
constructor TX.Create;
begin
  F8 := dep_00851B04.dep_00853390;
  FC := 0;
  F10 := dep_0085371C.dep_0085637C(nil);
  F10.dep_00855B10(F8.F8);
  F14 := 0;
  F18 := 0;
  dep_00851D04(nil);
  F1C := -1;
end;
end.
