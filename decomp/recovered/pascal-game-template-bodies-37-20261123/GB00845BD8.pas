unit GB00845BD8;
interface
type
TV00845BD8 = class;
TV00845BD8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845BD8(A: Integer);
end;
var dep_00837038: TClass;
implementation
function TV00845BD8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845BD8.sub_00845BD8(A: Integer);
begin
  F14 := dep_008460C8(dep_00837038, F14, A);
end;
end.
