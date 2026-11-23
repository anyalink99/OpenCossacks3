unit GB00845D98;
interface
type
TV00845D98 = class;
TV00845D98 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845D98(A: Integer);
end;
var dep_0083876C: TClass;
implementation
function TV00845D98.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845D98.sub_00845D98(A: Integer);
begin
  F4C := dep_008460C8(dep_0083876C, F4C, A);
end;
end.
