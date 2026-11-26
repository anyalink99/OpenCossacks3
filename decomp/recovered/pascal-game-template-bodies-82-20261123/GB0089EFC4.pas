unit GB0089EFC4;
interface
type
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$22E-5] of Byte;
  F22E: Boolean;
  Pad1: array[0..$328-$22F-1] of Byte;
  F328: TEv;
  procedure dep_0089EF04(O: TObject);
  procedure sub_0089EFC4(Value: TEv);
end;
implementation
procedure TX.dep_0089EF04(O: TObject); begin end;
procedure TX.sub_0089EFC4(Value: TEv);
begin
  if not Assigned(Value) then dep_0089EF04(Self);
  F328 := Value;
  if not F22E then dep_0089EF04(Self);
end;
end.
