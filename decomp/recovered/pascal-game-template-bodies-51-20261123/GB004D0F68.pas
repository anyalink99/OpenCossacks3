unit GB004D0F68;
interface
type TMP004D0F68_168 = procedure(P0: TObject) of object;
type
TV004D0F68 = class;
TV004D0F68 = class(TObject)
  Pad0: array[0..355] of Byte;
  F168: TMP004D0F68_168;
  procedure sub_004D0F68;
end;
implementation
procedure TV004D0F68.sub_004D0F68;
begin
  if not Assigned(F168) then Exit;
  F168(Self);
end;
end.
