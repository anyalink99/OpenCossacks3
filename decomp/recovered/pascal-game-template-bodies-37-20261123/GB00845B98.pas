unit GB00845B98;
interface
type
TV00845B98 = class;
TV00845B98 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845B98(A: Integer);
end;
var dep_00836E34: TClass;
implementation
function TV00845B98.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845B98.sub_00845B98(A: Integer);
begin
  FC := dep_008460C8(dep_00836E34, FC, A);
end;
end.
