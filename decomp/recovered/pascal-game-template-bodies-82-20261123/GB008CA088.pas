unit GB008CA088;
interface
type
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$22E-5] of Byte;
  F22E: Boolean;
  Pad1: array[0..$350-$22F-1] of Byte;
  F350: TEv;
  procedure dep_008C9988(Sender: TObject);
  procedure dep_008C996C(Sender: TObject);
  procedure sub_008CA088(Value: TEv);
end;
implementation
procedure TX.dep_008C9988(Sender: TObject); begin end;
procedure TX.dep_008C996C(Sender: TObject); begin end;
procedure TX.sub_008CA088(Value: TEv);
begin
  if not Assigned(Value) then dep_008C9988(Self);
  F350 := Value;
  if F22E then dep_008C996C(Self);
end;
end.
