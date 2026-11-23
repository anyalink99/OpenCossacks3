unit GB00845BB8;
interface
type
TV00845BB8 = class;
TV00845BB8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845BB8(A: Integer);
end;
var dep_00836F34: TClass;
implementation
function TV00845BB8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845BB8.sub_00845BB8(A: Integer);
begin
  F10 := dep_008460C8(dep_00836F34, F10, A);
end;
end.
