unit GB00845DB8;
interface
type
TV00845DB8 = class;
TV00845DB8 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845DB8(A: Integer);
end;
var dep_0083894C: TClass;
implementation
function TV00845DB8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845DB8.sub_00845DB8(A: Integer);
begin
  F50 := dep_008460C8(dep_0083894C, F50, A);
end;
end.
