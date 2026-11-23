unit GB00742600;
interface
type
TV00742600 = class;
TV00742600 = class(TObject)
  Pad0: array[0..287] of Byte;
  F124: Integer;
  F128: Boolean;
  procedure dep_00741C90;
  procedure sub_00742600;
end;
implementation
procedure TV00742600.dep_00741C90;
begin end;
procedure TV00742600.sub_00742600;
begin
  if F124 <= 0 then Exit;
  F124 := (F124 - 1);
  if F124 <> 0 then Exit;
  if not F128 then Exit;
  dep_00741C90;
end;
end.
