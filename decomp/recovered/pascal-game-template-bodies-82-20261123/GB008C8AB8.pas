unit GB008C8AB8;
interface
type
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$22E-5] of Byte;
  F22E: Boolean;
  Pad1: array[0..$4F0-$22F-1] of Byte;
  F4F0: TEv;
  procedure dep_008C8A5C(O: TObject);
  procedure sub_008C8AB8(Value: TEv);
end;
implementation
procedure TX.dep_008C8A5C(O: TObject); begin end;
procedure TX.sub_008C8AB8(Value: TEv);
begin
  if not Assigned(Value) then dep_008C8A5C(Self);
  F4F0 := Value;
  if not F22E then dep_008C8A5C(Self);
end;
end.
