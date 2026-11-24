unit GB008CFC18;
interface
type
TV008CFC18 = class;
TV008CFC18 = class(TObject)
  Pad0: array[0..843] of Byte;
  F350: Integer;
  procedure sub_008CFC18;
end;
procedure dep_0089151C(var P0);
implementation
procedure dep_0089151C(var P0);
begin end;
procedure TV008CFC18.sub_008CFC18;
begin
  if F350 = 0 then Exit;
  dep_0089151C(F350);
end;
end.
