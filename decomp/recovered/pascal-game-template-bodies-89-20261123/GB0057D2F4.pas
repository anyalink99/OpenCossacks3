unit GB0057D2F4;
interface
type
TW = class(TObject)
  procedure dep_00890820;
end;
TV = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TW;
end;
TB = class(TObject)
  procedure dep_0057A3F0;
end;
TC = class(TObject)
  procedure dep_0057B154;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TC;
  F34: TB;
  F38: TV;
  F3C: Byte;
  procedure sub_0057D2F4;
end;
implementation
procedure TW.dep_00890820; begin end;
procedure TB.dep_0057A3F0; begin end;
procedure TC.dep_0057B154; begin end;
procedure TX.sub_0057D2F4;
begin
  if F3C = 1 then F34.dep_0057A3F0
  else if F3C = 2 then F30.dep_0057B154
  else if F3C = 3 then F38.F30.dep_00890820;
end;
end.
