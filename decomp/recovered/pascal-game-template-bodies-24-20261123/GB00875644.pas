unit GB00875644;
interface
type
TV00875644 = class;
TW00875644_1 = class;
TV00875644 = class(TObject)
  Pad0: array[0..180] of Byte;
  FB9: Boolean;
  Pad1: array[0..1] of Byte;
  FBC: TW00875644_1;
  procedure dep_004CB85C;
  procedure sub_00875644;
end;
TW00875644_1 = class(TObject)
  procedure dep_004C0710;
end;
implementation
procedure TV00875644.dep_004CB85C;
begin end;
procedure TW00875644_1.dep_004C0710;
begin end;
procedure TV00875644.sub_00875644;
begin
  if FB9 then begin
FBC.dep_004C0710;
end;
  dep_004CB85C;
end;
end.
