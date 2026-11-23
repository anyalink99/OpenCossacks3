unit GB00685368;
interface
type
TW00685368_0 = class;
TW00685368_1 = class;
TW00685368_2 = class;
TW00685368_0 = class(TObject)
  procedure dep_005B5CA8(P0: Integer);
end;
TW00685368_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW00685368_0;
end;
TW00685368_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00685368_1;
end;
function dep_00705944: TW00685368_2;
procedure sub_00685368;
implementation
procedure TW00685368_0.dep_005B5CA8(P0: Integer);
begin end;
function dep_00705944: TW00685368_2;
begin Result := nil; end;
procedure sub_00685368;
begin
  dep_00705944.F4C.F6C.dep_005B5CA8(0);
end;
end.
