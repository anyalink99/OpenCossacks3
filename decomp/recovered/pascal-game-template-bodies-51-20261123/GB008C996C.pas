unit GB008C996C;
interface
type TMP008C996C_350 = procedure of object;
type
TV008C996C = class;
TV008C996C = class(TObject)
  Pad0: array[0..843] of Byte;
  F350: TMP008C996C_350;
  procedure sub_008C996C;
end;
implementation
procedure TV008C996C.sub_008C996C;
begin
  if not Assigned(F350) then Exit;
  F350;
end;
end.
