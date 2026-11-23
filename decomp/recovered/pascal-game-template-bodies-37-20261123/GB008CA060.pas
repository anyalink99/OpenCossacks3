unit GB008CA060;
interface
type
TW008CA060_0 = class;
TV008CA060 = class;
TW008CA060_0 = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Boolean;
end;
TV008CA060 = class(TObject)
  Pad0: array[0..751] of Byte;
  F2F4: Byte;
  Pad1: array[0..50] of Byte;
  F328: TW008CA060_0;
  procedure dep_004768D4(P0: Byte);
  procedure sub_008CA060;
end;
procedure dep_004768D4(P0: Integer);
implementation
procedure TV008CA060.dep_004768D4(P0: Byte);
begin end;
procedure dep_004768D4(P0: Integer);
begin end;
procedure TV008CA060.sub_008CA060;
begin
  if (F328.F170) and ((F2F4 and 8) = 0) then begin
dep_004768D4(3);
Exit;
end;
  dep_004768D4(0);
end;
end.
