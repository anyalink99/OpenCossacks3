unit GB00703C90;
interface
type
TV00703C90 = class;
TV00703C90 = class(TObject)
  procedure sub_00703C90;
end;
var dep_0090512C: Integer;
procedure dep_00703CD0(P0: Integer; P1: TObject);
implementation
procedure dep_00703CD0(P0: Integer; P1: TObject);
begin end;
procedure TV00703C90.sub_00703C90;
begin
  if Pointer(dep_0090512C) = nil then Exit;
  dep_00703CD0(dep_0090512C, Self);
end;
end.
