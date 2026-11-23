unit GB00578BC4;
{$G+}
interface
uses GC00578BC4;
type
TV00578BC4 = class;
TV00578BC4 = class(TObject)
  Pad0: array[0..48] of Byte;
  F35: Boolean;
  Pad1: array[0..29] of Byte;
  F54: Integer;
  procedure sub_00578BC4;
end;
implementation
procedure TV00578BC4.sub_00578BC4;
begin
  if F54 = 0 then Exit;
  if (F35) and (dep_00901BF5 <> 0) then begin
dep_00902140(F54, 8359);
end else begin
dep_00902140(F54, 8323);
end;
end;
end.
