unit GB006D64F8;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TL;
  procedure dep_006D6770(I: Integer);
  procedure sub_006D64F8;
end;
implementation
procedure TX.dep_006D6770(I: Integer); begin end;
procedure TX.sub_006D64F8;
begin
  while F5C.FC > 0 do dep_006D6770(0);
end;
end.
