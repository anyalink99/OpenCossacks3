unit GB00893024;
interface
type
TV00893024 = class;
TV00893024 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Int64;
  F10: Integer;
  procedure sub_00893024;
end;
procedure dep_0089151C(var P0);
implementation
procedure dep_0089151C(var P0);
begin end;
procedure TV00893024.sub_00893024;
begin
  if F10 <> 0 then begin
dep_0089151C(F10);
end;
  F8 := 0;
end;
end.
