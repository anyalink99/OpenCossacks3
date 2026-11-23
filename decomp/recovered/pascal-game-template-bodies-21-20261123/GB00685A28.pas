unit GB00685A28;
interface
type
TW00685A28_0 = class;
TW00685A28_1 = class;
TW00685A28_2 = class;
TW00685A28_0 = class(TObject)
  procedure dep_00733CA0(P0: Integer; P1: Byte);
end;
TW00685A28_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW00685A28_0;
end;
TW00685A28_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00685A28_1;
end;
function dep_00705944: TW00685A28_2;
procedure sub_00685A28(S0: Integer); stdcall;
implementation
procedure TW00685A28_0.dep_00733CA0(P0: Integer; P1: Byte);
begin end;
function dep_00705944: TW00685A28_2;
begin Result := nil; end;
procedure sub_00685A28(S0: Integer); stdcall;
begin
  dep_00705944.F4C.F6C.dep_00733CA0(S0, 1);
end;
end.
