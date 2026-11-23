unit GB00685858;
interface
type
TW00685858_0 = class;
TW00685858_1 = class;
TW00685858_2 = class;
TW00685858_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00685858_1;
  F50: Integer;
end;
TW00685858_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW00685858_2;
end;
TW00685858_2 = class(TObject)
  procedure dep_00733828(P0: Integer);
end;
TV00685858 = class(TObject) procedure sub_00685858; end;
function dep_00705944: TW00685858_0;
implementation
procedure TW00685858_2.dep_00733828(P0: Integer);
begin end;
function dep_00705944: TW00685858_0;
begin Result := nil; end;
procedure TV00685858.sub_00685858;
begin
  dep_00705944.F4C.F6C.dep_00733828(dep_00705944.F50);
end;
end.
