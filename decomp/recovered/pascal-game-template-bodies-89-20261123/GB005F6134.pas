unit GB005F6134;
interface
type
TL = class(TObject)
  F4, F8, FC: Integer;
  procedure dep_0089E128(V: Cardinal);
end;
TX = class(TObject)
  Pad0: array[0..$2B0-5] of Byte;
  F2B0: TL;
  procedure sub_005F6134(V: Cardinal);
end;
implementation
procedure TL.dep_0089E128(V: Cardinal); begin end;
procedure TX.sub_005F6134(V: Cardinal);
begin
  if V < F2B0.FC then F2B0.dep_0089E128(V);
end;
end.
