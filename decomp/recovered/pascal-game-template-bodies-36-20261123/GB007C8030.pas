unit GB007C8030;
interface
type
TV007C8030 = class;
TV007C8030 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Boolean;
  procedure dep_007CBD3C;
  procedure dep_004CB8DC;
  procedure sub_007C8030;
end;
implementation
procedure TV007C8030.dep_007CBD3C;
begin end;
procedure TV007C8030.dep_004CB8DC;
begin end;
procedure TV007C8030.sub_007C8030;
begin
  if FA0 then begin
dep_007CBD3C;
end;
  dep_004CB8DC;
end;
end.
