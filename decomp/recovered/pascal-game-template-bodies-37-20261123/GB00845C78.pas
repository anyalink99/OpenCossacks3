unit GB00845C78;
interface
type
TV00845C78 = class;
TV00845C78 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845C78(A: Integer);
end;
var dep_00837910: TClass;
implementation
function TV00845C78.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845C78.sub_00845C78(A: Integer);
begin
  F28 := dep_008460C8(dep_00837910, F28, A);
end;
end.
