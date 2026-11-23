unit GB00845C38;
interface
type
TV00845C38 = class;
TV00845C38 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845C38(A: Integer);
end;
var dep_008375F8: TClass;
implementation
function TV00845C38.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845C38.sub_00845C38(A: Integer);
begin
  F20 := dep_008460C8(dep_008375F8, F20, A);
end;
end.
