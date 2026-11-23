unit GB00845E18;
interface
type
TV00845E18 = class;
TV00845E18 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845E18(A: Integer);
end;
var dep_00838E20: TClass;
implementation
function TV00845E18.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845E18.sub_00845E18(A: Integer);
begin
  F5C := dep_008460C8(dep_00838E20, F5C, A);
end;
end.
