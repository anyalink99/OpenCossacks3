unit GB00516FC4;
interface
type TMP00516FC4_40 = procedure(P0: TObject) of object;
type
TV00516FC4 = class;
TV00516FC4 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TMP00516FC4_40;
  procedure sub_00516FC4;
end;
implementation
procedure TV00516FC4.sub_00516FC4;
begin
  if not Assigned(F40) then Exit;
  F40(Self);
end;
end.
