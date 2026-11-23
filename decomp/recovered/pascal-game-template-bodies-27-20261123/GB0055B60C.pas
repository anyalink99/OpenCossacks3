unit GB0055B60C;
interface
type TD0055B634 = class(TObject) constructor dep_0055B634(P0: Integer; P1: Integer; P2: Integer); end; TD0055B634C = class of TD0055B634;
type
TV0055B60C = class(TObject) function sub_0055B60C: Integer; end;
var dep_0055B4BC: TD0055B634C;
var dep_009030BC: Integer;
implementation
constructor TD0055B634.dep_0055B634(P0: Integer; P1: Integer; P2: Integer);
begin end;
function TV0055B60C.sub_0055B60C: Integer;
begin
  if dep_009030BC = 0 then begin
dep_009030BC := Integer(dep_0055B4BC.dep_0055B634(0, 0, 0));
end;
  Result := dep_009030BC;
end;
end.
