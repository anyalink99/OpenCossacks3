unit GB00845DF8;
interface
type
TV00845DF8 = class;
TV00845DF8 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845DF8(A: Integer);
end;
var dep_00838CBC: TClass;
implementation
function TV00845DF8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845DF8.sub_00845DF8(A: Integer);
begin
  F58 := dep_008460C8(dep_00838CBC, F58, A);
end;
end.
