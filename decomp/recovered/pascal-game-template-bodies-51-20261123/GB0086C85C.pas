unit GB0086C85C;
interface
type TMP0086C85C_228 = procedure(P0: TObject) of object;
type
TV0086C85C = class;
TV0086C85C = class(TObject)
  Pad0: array[0..547] of Byte;
  F228: TMP0086C85C_228;
  procedure sub_0086C85C;
end;
implementation
procedure TV0086C85C.sub_0086C85C;
begin
  if not Assigned(F228) then Exit;
  F228(Self);
end;
end.
