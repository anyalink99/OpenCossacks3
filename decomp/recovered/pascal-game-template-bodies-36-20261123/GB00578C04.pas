unit GB00578C04;
{$G+}
interface
uses GC00578C04;
type
TV00578C04 = class;
TV00578C04 = class(TObject)
  Pad0: array[0..48] of Byte;
  F35: Boolean;
  Pad1: array[0..29] of Byte;
  F54: Integer;
  procedure sub_00578C04;
end;
implementation
procedure TV00578C04.sub_00578C04;
begin
  if F54 = 0 then Exit;
  if (F35) and (dep_00901BF5 <> 0) then begin
dep_00902144(F54, 8359);
end else begin
dep_00902144(F54, 8323);
end;
end;
end.
