unit GB00845CD8;
interface
type
TV00845CD8 = class;
TV00845CD8 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  function dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
  procedure sub_00845CD8(A: Integer);
end;
var dep_00837E0C: TClass;
implementation
function TV00845CD8.dep_008460C8(P0: TClass; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
procedure TV00845CD8.sub_00845CD8(A: Integer);
begin
  F34 := dep_008460C8(dep_00837E0C, F34, A);
end;
end.
