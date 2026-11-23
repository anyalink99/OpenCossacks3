unit GB00845CF8;
interface
type
TV00845CF8 = class;
TV00845CF8 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845CF8(A: Integer);
end;
var dep_00837F70: TClass;
implementation
function TV00845CF8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845CF8.sub_00845CF8(A: Integer);
begin
  F38 := dep_008460C8(dep_00837F70, F38, A);
end;
end.
