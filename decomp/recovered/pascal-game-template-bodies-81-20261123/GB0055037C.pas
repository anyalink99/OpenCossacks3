unit GB0055037C;
//sym TX.Create
interface
type
TF = class(TObject)
  Pad0: array[0..$19-5] of Byte;
  F19: Boolean;
end;
TD004AA0E0 = class(TF) constructor dep_004AA0E0; end;
TD004AA0E0C = class of TD004AA0E0;
TX = class(TObject)
  F4, F8, FC, F10, F14: Single;
  F18: TF;
  F1C, F20: Single;
  constructor Create;
end;
var dep_004A8AAC: TD004AA0E0C;
implementation
constructor TD004AA0E0.dep_004AA0E0; begin end;
constructor TX.Create;
begin
  F4 := 0; F8 := 0; FC := 0; F10 := 0; F14 := 0; F20 := 0; F1C := 0;
  F18 := dep_004A8AAC.dep_004AA0E0;
  F18.F19 := False;
end;
end.
