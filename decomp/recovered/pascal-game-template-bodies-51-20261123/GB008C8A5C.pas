unit GB008C8A5C;
interface
type TMP008C8A5C_4F0 = procedure of object;
type
TV008C8A5C = class;
TV008C8A5C = class(TObject)
  Pad0: array[0..1259] of Byte;
  F4F0: TMP008C8A5C_4F0;
  procedure sub_008C8A5C;
end;
implementation
procedure TV008C8A5C.sub_008C8A5C;
begin
  if not Assigned(F4F0) then Exit;
  F4F0;
end;
end.
