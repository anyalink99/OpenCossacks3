unit GB00508388;
interface
type
TL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TC = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TC;
end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TB;
end;
TX = class(TObject)
  F4: Integer;
  F8: TA;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: TL;
  Pad1: array[0..3] of Byte;
  F24: TL;
  procedure dep_00507300(P: Integer; Q: Integer; L: TL; C, A1, A2: Integer);
  procedure sub_00508388(P, C: Integer; A1, A2: Integer);
end;
implementation
procedure TX.dep_00507300(P: Integer; Q: Integer; L: TL; C, A1, A2: Integer); begin end;
procedure TX.sub_00508388(P, C: Integer; A1, A2: Integer);
begin
  if F24.F8 > 0 then
    dep_00507300(P, F8.F1C.F10.F24, F24, C, A1, A2)
  else
    dep_00507300(P, F8.F1C.F10.F24, F1C, C, A1, A2);
end;
end.
