unit GB008C8128;
interface
type
TW008C8128_0 = class;
TV008C8128 = class;
TW008C8128_0 = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Boolean;
end;
TV008C8128 = class(TObject)
  Pad0: array[0..751] of Byte;
  F2F4: Byte;
  Pad1: array[0..330] of Byte;
  F440: TW008C8128_0;
  procedure dep_004768D4(P0: Byte);
  procedure sub_008C8128;
end;
procedure dep_004768D4(P0: Integer);
implementation
procedure TV008C8128.dep_004768D4(P0: Byte);
begin end;
procedure dep_004768D4(P0: Integer);
begin end;
procedure TV008C8128.sub_008C8128;
begin
  if (F440.F170) and ((F2F4 and 8) = 0) then begin
dep_004768D4(3);
Exit;
end;
  dep_004768D4(0);
end;
end.
