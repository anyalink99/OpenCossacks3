unit GB00845D58;
interface
type
TV00845D58 = class;
TV00845D58 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845D58(A: Integer);
end;
var dep_00838578: TClass;
implementation
function TV00845D58.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845D58.sub_00845D58(A: Integer);
begin
  F44 := dep_008460C8(dep_00838578, F44, A);
end;
end.
