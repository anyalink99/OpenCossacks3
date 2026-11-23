unit GB00685A0C;
interface
type
TW00685A0C_0 = class;
TW00685A0C_1 = class;
TW00685A0C_2 = class;
TW00685A0C_0 = class(TObject)
  procedure dep_00733CA0(P0: Integer; P1: Integer);
end;
TW00685A0C_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW00685A0C_0;
end;
TW00685A0C_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00685A0C_1;
end;
function dep_00705944: TW00685A0C_2;
procedure sub_00685A0C(S0: Integer); stdcall;
implementation
procedure TW00685A0C_0.dep_00733CA0(P0: Integer; P1: Integer);
begin end;
function dep_00705944: TW00685A0C_2;
begin Result := nil; end;
procedure sub_00685A0C(S0: Integer); stdcall;
begin
  dep_00705944.F4C.F6C.dep_00733CA0(S0, 0);
end;
end.
