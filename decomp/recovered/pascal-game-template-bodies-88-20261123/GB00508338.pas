unit GB00508338;
interface
type
T34 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
end;
T1C = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
end;
TF8 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: T1C;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TF8;
  Pad1: array[0..$1C-$C-1] of Byte;
  F1C: TL;
  Pad2: array[0..$28-$20-1] of Byte;
  F28: TL;
  procedure dep_00507300(P, Q: Integer; R: TL; C, A, B: Integer);
  procedure sub_00508338(P, C, A, B: Integer);
end;
implementation
procedure TX.dep_00507300(P, Q: Integer; R: TL; C, A, B: Integer); begin end;
procedure TX.sub_00508338(P, C, A, B: Integer);
begin
  if F28.F8 > 0 then
    dep_00507300(P, F8.F1C.F34.F24, F28, C, A, B)
  else
    dep_00507300(P, F8.F1C.F34.F24, F1C, C, A, B);
end;
end.
