unit GB00834EB4;
interface
type
TEv = procedure(P: Pointer) of object;
TP = class(TObject)
  procedure dep_00426120(P: Pointer; B: Boolean);
end;
TXSoundCollection = class(TP)
  Pad0: array[0..$18-5] of Byte;
  F18: TEv;
  F20: TEv;
  procedure sub_00834EB4(P: Pointer; B: Boolean);
end;
implementation
procedure TP.dep_00426120(P: Pointer; B: Boolean); begin end;
procedure TXSoundCollection.sub_00834EB4(P: Pointer; B: Boolean);
begin
  if B and Assigned(F18) then F18(P);
  dep_00426120(P, B);
  if not B and Assigned(F20) then F20(P);
end;
end.