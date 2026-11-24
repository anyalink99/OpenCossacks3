unit GB0089EDE8;
interface
type TMP0089EDE8_318 = procedure(P0: TObject) of object;
type
TV0089EDE8 = class;
TV0089EDE8 = class(TObject)
  Pad0: array[0..787] of Byte;
  F318: TMP0089EDE8_318;
  procedure sub_0089EDE8;
end;
implementation
procedure TV0089EDE8.sub_0089EDE8;
begin
  if not Assigned(F318) then Exit;
  F318(Self);
end;
end.
