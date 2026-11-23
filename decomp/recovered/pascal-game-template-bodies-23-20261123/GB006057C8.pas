unit GB006057C8;
interface
type
TV006057C8 = class;
TV006057C8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
  Pad1: array[0..19] of Byte;
  F34: Byte;
  procedure dep_006056D8(P0: Byte);
  procedure sub_006057C8(A: Byte; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV006057C8.dep_006056D8(P0: Byte);
begin end;
procedure TV006057C8.sub_006057C8(A: Byte; B: Integer; S0: Integer; S1: Integer);
begin
  if A = F34 then Exit;
  F18 := S1;
  F1C := S0;
  dep_006056D8(A);
end;
end.
