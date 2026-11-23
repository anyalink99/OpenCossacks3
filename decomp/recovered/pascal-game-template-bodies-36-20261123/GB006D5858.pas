unit GB006D5858;
interface
type
TV006D5858 = class;
TV006D5858 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Boolean;
  procedure dep_006D4C78(P0: Integer);
  procedure sub_006D5858(A: Integer; B: Integer);
end;
implementation
procedure TV006D5858.dep_006D4C78(P0: Integer);
begin end;
procedure TV006D5858.sub_006D5858(A: Integer; B: Integer);
begin
  if not F10 then Exit;
  dep_006D4C78(B);
end;
end.
