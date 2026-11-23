unit GB00875770;
interface
type
TV00875770 = class;
TW00875770_1 = class;
TV00875770 = class(TObject)
  Pad0: array[0..180] of Byte;
  FB9: Boolean;
  Pad1: array[0..1] of Byte;
  FBC: TW00875770_1;
  procedure dep_004CB85C;
  procedure sub_00875770(A: Boolean);
end;
TW00875770_1 = class(TObject)
  procedure dep_004C0710;
end;
implementation
procedure TV00875770.dep_004CB85C;
begin end;
procedure TW00875770_1.dep_004C0710;
begin end;
procedure TV00875770.sub_00875770(A: Boolean);
begin
  if A = FB9 then Exit;
  FB9 := A;
  if not A then begin
FBC.dep_004C0710;
end;
  dep_004CB85C;
end;
end.
