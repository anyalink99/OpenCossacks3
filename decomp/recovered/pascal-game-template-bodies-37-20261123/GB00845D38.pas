unit GB00845D38;
interface
type
TV00845D38 = class;
TV00845D38 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845D38(A: Integer);
end;
var dep_008384D0: TClass;
implementation
function TV00845D38.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845D38.sub_00845D38(A: Integer);
begin
  F40 := dep_008460C8(dep_008384D0, F40, A);
end;
end.
