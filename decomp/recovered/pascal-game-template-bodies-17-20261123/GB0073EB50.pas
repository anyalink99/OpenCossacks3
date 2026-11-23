unit GB0073EB50;
interface
type
TV0073EB50 = class;
TV0073EB50 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
  procedure dep_0073DBDC(P0: Byte);
  procedure sub_0073EB50(A: Integer; B: Integer; S0: Integer);
end;
implementation
procedure TV0073EB50.dep_0073DBDC(P0: Byte);
begin end;
procedure TV0073EB50.sub_0073EB50(A: Integer; B: Integer; S0: Integer);
begin
  dep_0073DBDC(5);
  F60 := S0;
end;
end.
