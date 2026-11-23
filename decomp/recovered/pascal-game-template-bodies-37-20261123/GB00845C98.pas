unit GB00845C98;
interface
type
TV00845C98 = class;
TV00845C98 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845C98(A: Integer);
end;
var dep_00837CB8: TClass;
implementation
function TV00845C98.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845C98.sub_00845C98(A: Integer);
begin
  F2C := dep_008460C8(dep_00837CB8, F2C, A);
end;
end.
