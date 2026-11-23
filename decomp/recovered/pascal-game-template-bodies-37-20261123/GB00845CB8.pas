unit GB00845CB8;
interface
type
TV00845CB8 = class;
TV00845CB8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845CB8(A: Integer);
end;
var dep_00837D60: TClass;
implementation
function TV00845CB8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845CB8.sub_00845CB8(A: Integer);
begin
  F30 := dep_008460C8(dep_00837D60, F30, A);
end;
end.
