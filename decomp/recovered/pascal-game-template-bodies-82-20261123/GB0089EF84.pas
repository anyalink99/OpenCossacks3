unit GB0089EF84;
interface
type
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$22E-5] of Byte;
  F22E: Boolean;
  Pad1: array[0..$320-$22F-1] of Byte;
  F320: TEv;
  procedure dep_0089EF04(Sender: TObject);
  procedure dep_0089EEE8(Sender: TObject);
  procedure sub_0089EF84(Value: TEv);
end;
implementation
procedure TX.dep_0089EF04(Sender: TObject); begin end;
procedure TX.dep_0089EEE8(Sender: TObject); begin end;
procedure TX.sub_0089EF84(Value: TEv);
begin
  if not Assigned(Value) then dep_0089EF04(Self);
  F320 := Value;
  if F22E then dep_0089EEE8(Self);
end;
end.
