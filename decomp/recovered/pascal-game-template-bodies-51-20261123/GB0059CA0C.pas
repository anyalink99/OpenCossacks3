unit GB0059CA0C;
interface
type TMP0059CA0C_18 = procedure(P0: TObject) of object;
type
TV0059CA0C = class;
TV0059CA0C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TMP0059CA0C_18;
  procedure sub_0059CA0C;
end;
implementation
procedure TV0059CA0C.sub_0059CA0C;
begin
  if not Assigned(F18) then Exit;
  F18(Self);
end;
end.
