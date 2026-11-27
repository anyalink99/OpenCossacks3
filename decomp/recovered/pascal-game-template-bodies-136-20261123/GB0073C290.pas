unit GB0073C290;
interface
type
TD0075DF3C = class(TObject)
  constructor dep_0075DF3C(P: TObject);
end;
TD0075DF3CC = class of TD0075DF3C;
TX = class(TObject)
  F4: TObject;
  Pad0: array[0..$164-9] of Byte;
  F164: TD0075DF3C;
  procedure dep_0073D864;
  constructor Create(P: TObject);
end;
var
  dep_0075DC9C: TD0075DF3CC;
implementation
constructor TD0075DF3C.dep_0075DF3C(P: TObject); begin end;
procedure TX.dep_0073D864; begin end;
constructor TX.Create(P: TObject);
begin
  F4 := P;
  F164 := dep_0075DC9C.dep_0075DF3C(F4);
  dep_0073D864;
end;
end.
