//@TS.sub_0057D1EC
unit GB0057D1EC;
interface
type
TR = class(TObject)
  procedure dep_004D1898(X: Integer);
end;
TQ = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: TR;
end;
TV = class(TObject)
  procedure dep_0057A300(X: Integer);
end;
TS = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: TQ;
  F34: TV;
  F38: TQ;
  F3C: Byte;
  procedure sub_0057D1EC(X: Integer);
end;
implementation
procedure TR.dep_004D1898(X: Integer); begin end;
procedure TV.dep_0057A300(X: Integer); begin end;
procedure TS.sub_0057D1EC(X: Integer);
begin
  if F3C = 1 then F34.dep_0057A300(X)
  else if F3C = 2 then F30.F30.dep_004D1898(X)
  else if F3C = 3 then F38.F30.dep_004D1898(X);
end;
end.
