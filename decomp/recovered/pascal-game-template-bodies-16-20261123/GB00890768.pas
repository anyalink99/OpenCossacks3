unit GB00890768;
interface
type
TV00890768 = class;
TV00890768 = class(TObject)
  procedure sub_00890768;
end;
var dep_009052EC: Integer;
procedure dep_00424EEC(P0: Integer; P1: TObject);
implementation
procedure dep_00424EEC(P0: Integer; P1: TObject);
begin end;
procedure TV00890768.sub_00890768;
begin
  if Pointer(dep_009052EC) = nil then Exit;
  dep_00424EEC(dep_009052EC, Self);
end;
end.
