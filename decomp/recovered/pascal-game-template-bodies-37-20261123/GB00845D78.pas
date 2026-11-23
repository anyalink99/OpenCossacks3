unit GB00845D78;
interface
type
TV00845D78 = class;
TV00845D78 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845D78(A: Integer);
end;
var dep_00838630: TClass;
implementation
function TV00845D78.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845D78.sub_00845D78(A: Integer);
begin
  F48 := dep_008460C8(dep_00838630, F48, A);
end;
end.
