unit GB0057BBE8;
interface
type
TV0057BBE8 = class;
TV0057BBE8 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Boolean;
  F5C: Integer;
  procedure sub_0057BBE8;
end;
procedure dep_0089151C(var P0);
implementation
procedure dep_0089151C(var P0);
begin end;
procedure TV0057BBE8.sub_0057BBE8;
begin
  if not F58 then Exit;
  if F5C = 0 then Exit;
  dep_0089151C(F5C);
  F58 := False;
end;
end.
