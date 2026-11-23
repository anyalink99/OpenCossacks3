unit GB0068599C;
interface
type
TW0068599C_0 = class;
TW0068599C_1 = class;
TW0068599C_2 = class;
TW0068599C_0 = class(TObject)
  procedure dep_00733BB4(P0: Integer; P1: Integer);
end;
TW0068599C_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW0068599C_0;
end;
TW0068599C_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0068599C_1;
end;
function dep_00705944: TW0068599C_2;
procedure sub_0068599C(S0: Integer); stdcall;
implementation
procedure TW0068599C_0.dep_00733BB4(P0: Integer; P1: Integer);
begin end;
function dep_00705944: TW0068599C_2;
begin Result := nil; end;
procedure sub_0068599C(S0: Integer); stdcall;
begin
  dep_00705944.F4C.F6C.dep_00733BB4(S0, 0);
end;
end.
