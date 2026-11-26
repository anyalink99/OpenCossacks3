unit GB00508298;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TD = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
end;
TC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TD;
end;
TB = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TC;
end;
TX = class(TObject)
  F4: Integer;
  F8: TB;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: TL;
  Pad1: array[0..$28-$20-1] of Byte;
  F28: TL;
  procedure dep_00506E60(P: Integer; X: Integer; L: TL; C: Integer; A: Integer; B: Integer);
  procedure sub_00508298(P: Integer; C: Integer; A: Integer; B: Integer);
end;
implementation
procedure TX.dep_00506E60(P: Integer; X: Integer; L: TL; C: Integer; A: Integer; B: Integer); begin end;
procedure TX.sub_00508298(P: Integer; C: Integer; A: Integer; B: Integer);
begin
  if F28.F8 > 0 then dep_00506E60(P, F8.F1C.F34.F24, F28, C, A, B)
  else dep_00506E60(P, F8.F1C.F34.F24, F1C, C, A, B);
end;
end.