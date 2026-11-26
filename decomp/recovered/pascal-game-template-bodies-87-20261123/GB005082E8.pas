unit GB005082E8;
interface
type
T24 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
T10 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
end;
T1C = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
end;
T8 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: T1C;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: T24;
  Pad1: array[0..$24-$20-1] of Byte;
  F24: T24;
  procedure dep_00506E60(A: Integer; Q: Integer; L: T24; B, C, D: Integer);
  procedure M(A, B, C, D: Integer);
end;
implementation
procedure TX.dep_00506E60(A: Integer; Q: Integer; L: T24; B, C, D: Integer); begin end;
procedure TX.M(A, B, C, D: Integer);
begin
  if F24.F8 > 0 then dep_00506E60(A, F8.F1C.F10.F24, F24, B, C, D)
  else dep_00506E60(A, F8.F1C.F10.F24, F1C, B, C, D);
end;
end.
