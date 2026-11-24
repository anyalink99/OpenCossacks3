unit GB0086C87C;
interface
type TMP0086C87C_230 = procedure(P0: TObject) of object;
type
TV0086C87C = class;
TV0086C87C = class(TObject)
  Pad0: array[0..555] of Byte;
  F230: TMP0086C87C_230;
  procedure sub_0086C87C;
end;
implementation
procedure TV0086C87C.sub_0086C87C;
begin
  if not Assigned(F230) then Exit;
  F230(Self);
end;
end.
