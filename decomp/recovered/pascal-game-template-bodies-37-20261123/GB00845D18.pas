unit GB00845D18;
interface
type
TV00845D18 = class;
TV00845D18 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845D18(A: Integer);
end;
var dep_0083823C: TClass;
implementation
function TV00845D18.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845D18.sub_00845D18(A: Integer);
begin
  F3C := dep_008460C8(dep_0083823C, F3C, A);
end;
end.
