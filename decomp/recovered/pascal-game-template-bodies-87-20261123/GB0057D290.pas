unit GB0057D290;
interface
type
TA = class(TObject)
  procedure dep_0057A3E8;
end;
TB = class(TObject)
  procedure dep_0057B150;
end;
TC = class(TObject)
  procedure dep_0089081C;
end;
TD = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TC;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TB;
  F34: TA;
  F38: TD;
  procedure sub_0057D290(K: Byte);
end;
implementation
procedure TA.dep_0057A3E8; begin end;
procedure TB.dep_0057B150; begin end;
procedure TC.dep_0089081C; begin end;
procedure TX.sub_0057D290(K: Byte);
begin
  if K = 1 then F34.dep_0057A3E8
  else if K = 2 then F30.dep_0057B150
  else if K = 3 then F38.F30.dep_0089081C;
end;
end.