unit GB00845C58;
interface
type
TV00845C58 = class;
TV00845C58 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845C58(A: Integer);
end;
var dep_00837834: TClass;
implementation
function TV00845C58.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845C58.sub_00845C58(A: Integer);
begin
  F24 := dep_008460C8(dep_00837834, F24, A);
end;
end.
