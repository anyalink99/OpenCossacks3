unit GB004D2914;
interface
type TMP004D2914_158 = procedure(P0: TObject) of object;
type
TV004D2914 = class;
TV004D2914 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Boolean;
  Pad1: array[0..314] of Byte;
  F158: TMP004D2914_158;
  procedure sub_004D2914;
end;
implementation
procedure TV004D2914.sub_004D2914;
begin
  if F1C then Exit;
  if not Assigned(F158) then Exit;
  F158(Self);
end;
end.
