unit GB008C8A40;
interface
type TMP008C8A40_4F8 = procedure of object;
type
TV008C8A40 = class;
TV008C8A40 = class(TObject)
  Pad0: array[0..1267] of Byte;
  F4F8: TMP008C8A40_4F8;
  procedure sub_008C8A40;
end;
implementation
procedure TV008C8A40.sub_008C8A40;
begin
  if not Assigned(F4F8) then Exit;
  F4F8;
end;
end.
