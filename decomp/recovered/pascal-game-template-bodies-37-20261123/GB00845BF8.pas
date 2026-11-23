unit GB00845BF8;
interface
type
TV00845BF8 = class;
TV00845BF8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845BF8(A: Integer);
end;
var dep_00837198: TClass;
implementation
function TV00845BF8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845BF8.sub_00845BF8(A: Integer);
begin
  F18 := dep_008460C8(dep_00837198, F18, A);
end;
end.
