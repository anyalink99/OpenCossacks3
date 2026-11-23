unit GB00845DD8;
interface
type
TV00845DD8 = class;
TV00845DD8 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845DD8(A: Integer);
end;
var dep_00838A48: TClass;
implementation
function TV00845DD8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845DD8.sub_00845DD8(A: Integer);
begin
  F54 := dep_008460C8(dep_00838A48, F54, A);
end;
end.
