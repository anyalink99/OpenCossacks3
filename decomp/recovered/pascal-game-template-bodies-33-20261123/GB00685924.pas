unit GB00685924;
interface
type
TW00685924_0 = class;
TW00685924_1 = class;
TW00685924_2 = class;
TW00685924_3 = class;
TW00685924_0 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
end;
TW00685924_1 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW00685924_0;
  Pad1: array[0..11] of Byte;
  F6C: TW00685924_3;
end;
TW00685924_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00685924_1;
end;
TW00685924_3 = class(TObject)
  procedure dep_00733828(P0: Integer);
end;
TV00685924 = class(TObject) procedure sub_00685924; end;
function dep_00705944: TW00685924_2;
implementation
procedure TW00685924_3.dep_00733828(P0: Integer);
begin end;
function dep_00705944: TW00685924_2;
begin Result := nil; end;
procedure TV00685924.sub_00685924;
begin
  dep_00705944.F4C.F6C.dep_00733828(dep_00705944.F4C.F5C.F58);
end;
end.
