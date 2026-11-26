unit GB0057C99C;
interface
type
TA = class(TObject)
  procedure dep_00579FA0(V: TObject);
end;
TB = class(TObject)
  procedure dep_004D2B84(V: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TB;
  F34: TA;
  F38: TB;
  F3C: Byte;
  F40: TObject;
  procedure sub_0057C99C(Value: TObject);
end;
implementation
procedure TA.dep_00579FA0(V: TObject); begin end;
procedure TB.dep_004D2B84(V: TObject); begin end;
procedure TX.sub_0057C99C(Value: TObject);
begin
  F40 := Value;
  F34.dep_00579FA0(nil);
  F30.dep_004D2B84(nil);
  if F3C = 1 then
    F34.dep_00579FA0(F40)
  else if F3C = 2 then
    F30.dep_004D2B84(F40)
  else if F3C = 3 then
    F38.dep_004D2B84(F40);
end;
end.
