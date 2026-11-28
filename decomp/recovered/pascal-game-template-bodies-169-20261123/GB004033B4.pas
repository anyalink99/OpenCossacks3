unit GB004033B4;
interface
procedure _SetLength(s: PShortString; newLength: Byte);
implementation
procedure       _SetLength(s: PShortString; newLength: Byte);
begin
  Byte(s^[0]) := newLength;   // should also fill new space
end;
end.
