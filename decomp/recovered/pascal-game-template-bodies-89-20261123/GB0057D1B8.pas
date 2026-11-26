unit GB0057D1B8;
interface
type
TW = class(TObject)
  procedure dep_004D1870;
end;
TV = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TW;
end;
TB = class(TObject)
  procedure dep_0057A2F4;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TV;
  F34: TB;
  F38: TV;
  F3C: Byte;
  procedure sub_0057D1B8;
end;
implementation
procedure TW.dep_004D1870; begin end;
procedure TB.dep_0057A2F4; begin end;
procedure TX.sub_0057D1B8;
begin
  if F3C = 1 then F34.dep_0057A2F4
  else if F3C = 2 then F30.F30.dep_004D1870
  else if F3C = 3 then F38.F30.dep_004D1870;
end;
end.
