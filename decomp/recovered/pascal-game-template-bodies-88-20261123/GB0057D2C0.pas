unit GB0057D2C0;
interface
type
TA = class(TObject)
  procedure dep_0057B150;
end;
TB = class(TObject)
  procedure dep_0057A3E8;
end;
TD = class(TObject)
  procedure dep_0089081C;
end;
TC = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TD;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TB;
  F38: TC;
  F3C: Byte;
  procedure sub_0057D2C0;
end;
implementation
procedure TA.dep_0057B150; begin end;
procedure TB.dep_0057A3E8; begin end;
procedure TD.dep_0089081C; begin end;
procedure TX.sub_0057D2C0;
begin
  if F3C = 1 then
    F34.dep_0057A3E8
  else if F3C = 2 then
    F30.dep_0057B150
  else if F3C = 3 then
    F38.F30.dep_0089081C;
end;
end.
