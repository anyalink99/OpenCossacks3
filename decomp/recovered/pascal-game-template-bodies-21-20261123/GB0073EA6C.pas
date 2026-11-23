unit GB0073EA6C;
interface
type
TV0073EA6C = class;
TV0073EA6C = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Byte;
  procedure dep_0073DBDC(P0: Byte; P1: Byte);
  procedure sub_0073EA6C(A: Byte);
end;
implementation
procedure TV0073EA6C.dep_0073DBDC(P0: Byte; P1: Byte);
begin end;
procedure TV0073EA6C.sub_0073EA6C(A: Byte);
begin
  F50 := A;
  if F50 = 3 then Exit;
  dep_0073DBDC(2, F50);
end;
end.
