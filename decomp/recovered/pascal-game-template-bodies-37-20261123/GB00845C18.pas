unit GB00845C18;
interface
type
TV00845C18 = class;
TV00845C18 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845C18(A: Integer);
end;
var dep_0083751C: TClass;
implementation
function TV00845C18.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845C18.sub_00845C18(A: Integer);
begin
  F1C := dep_008460C8(dep_0083751C, F1C, A);
end;
end.
