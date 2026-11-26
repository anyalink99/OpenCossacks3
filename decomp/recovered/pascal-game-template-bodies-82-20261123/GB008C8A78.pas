unit GB008C8A78;
interface
type
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$22E-5] of Byte;
  F22E: Boolean;
  Pad1: array[0..$4F8-$22F-1] of Byte;
  F4F8: TEv;
  procedure dep_008C8A5C(Sender: TObject);
  procedure dep_008C8A40(Sender: TObject);
  procedure sub_008C8A78(Value: TEv);
end;
implementation
procedure TX.dep_008C8A5C(Sender: TObject); begin end;
procedure TX.dep_008C8A40(Sender: TObject); begin end;
procedure TX.sub_008C8A78(Value: TEv);
begin
  if not Assigned(Value) then
    dep_008C8A5C(Self);
  F4F8 := Value;
  if F22E then
    dep_008C8A40(Self);
end;
end.
