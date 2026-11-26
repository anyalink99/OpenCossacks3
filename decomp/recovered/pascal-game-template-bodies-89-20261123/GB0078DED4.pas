unit GB0078DED4;
//SYM TX.sub_0078DED4
interface
type
TX = class;
TD = class(TObject)
  constructor dep_0078D968(A: TX; B: Pointer);
end;
TDC = class of TD;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Pointer;
  procedure sub_0078DED4(P: Pointer);
end;
var dep_00789A2C: TDC;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
constructor TD.dep_0078D968(A: TX; B: Pointer); begin end;
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
procedure TX.sub_0078DED4(P: Pointer);
begin
  dep_0089DD90(F18, dep_00789A2C.dep_0078D968(Self, P));
end;
end.
