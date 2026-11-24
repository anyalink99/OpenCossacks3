unit GB00869FBC;
interface
type TMP00869FBC_138 = procedure(P0: TObject) of object;
type
TV00869FBC = class;
TV00869FBC = class(TObject)
  Pad0: array[0..307] of Byte;
  F138: TMP00869FBC_138;
  procedure sub_00869FBC(A: Integer; B: Integer; S0: Integer);
end;
var dep_0090527C: Integer;
implementation
procedure TV00869FBC.sub_00869FBC(A: Integer; B: Integer; S0: Integer);
begin
  dep_0090527C := 0;
  if not Assigned(F138) then Exit;
  F138(Self);
end;
end.
