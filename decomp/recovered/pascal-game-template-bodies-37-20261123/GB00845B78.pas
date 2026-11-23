unit GB00845B78;
interface
type
TV00845B78 = class;
TV00845B78 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845B78(A: Integer);
end;
var dep_00836C14: TClass;
implementation
function TV00845B78.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845B78.sub_00845B78(A: Integer);
begin
  F8 := dep_008460C8(dep_00836C14, F8, A);
end;
end.
