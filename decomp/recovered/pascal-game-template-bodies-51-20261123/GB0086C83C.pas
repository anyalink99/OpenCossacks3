unit GB0086C83C;
interface
type TMP0086C83C_238 = procedure(P0: TObject) of object;
type
TV0086C83C = class;
TV0086C83C = class(TObject)
  Pad0: array[0..563] of Byte;
  F238: TMP0086C83C_238;
  procedure sub_0086C83C;
end;
implementation
procedure TV0086C83C.sub_0086C83C;
begin
  if not Assigned(F238) then Exit;
  F238(Self);
end;
end.
