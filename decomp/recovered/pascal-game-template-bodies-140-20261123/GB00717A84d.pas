unit GB00717A84d;
interface
type
TB = class;
TD = class(TObject)
  procedure dep_0076B884(P: Integer);
end;
TC = class(TObject)
  Pad: array[4..$CB] of Byte;
  FCC: TD;
end;
TB = class(TObject)
  Pad: array[4..$33] of Byte;
  F34: TC;
end;
TX = class(TObject)
  Pad: array[4..$57] of Byte;
  F58: TB;
  procedure sub_00717A84(P: Integer);
end;
implementation
procedure TD.dep_0076B884(P: Integer); begin end;
procedure TX.sub_00717A84(P: Integer);
var L: TC;
begin
  if (F58 <> nil) and (F58.F34 <> nil) and (F58.F34.FCC <> nil) then F58.F34.FCC.dep_0076B884(P);
end;
end.
