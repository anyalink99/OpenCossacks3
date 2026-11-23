unit GB0073EB6C;
interface
type
TV0073EB6C = class;
TV0073EB6C = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Integer;
  F68: Integer;
  procedure dep_0073DBDC(P0: Byte);
  procedure sub_0073EB6C(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV0073EB6C.dep_0073DBDC(P0: Byte);
begin end;
procedure TV0073EB6C.sub_0073EB6C(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_0073DBDC(6);
  F64 := S0;
  F68 := S1;
end;
end.
