unit GB008CE9A4;
interface
type
TV008CE9A4 = class;
TV008CE9A4 = class(TObject)
  procedure sub_008CE9A4;
end;
var dep_00905C18: Integer;
procedure dep_0048BB64(P0: Integer; P1: TObject);
implementation
procedure dep_0048BB64(P0: Integer; P1: TObject);
begin end;
procedure TV008CE9A4.sub_008CE9A4;
begin
  if Pointer(dep_00905C18) = nil then Exit;
  dep_0048BB64(dep_00905C18, Self);
end;
end.
