unit GB006859F0;
interface
type
TW006859F0_0 = class;
TW006859F0_1 = class;
TW006859F0_2 = class;
TW006859F0_0 = class(TObject)
  procedure dep_00733C28(P0: Integer; P1: Byte);
end;
TW006859F0_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006859F0_0;
end;
TW006859F0_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006859F0_1;
end;
function dep_00705944: TW006859F0_2;
procedure sub_006859F0(S0: Integer); stdcall;
implementation
procedure TW006859F0_0.dep_00733C28(P0: Integer; P1: Byte);
begin end;
function dep_00705944: TW006859F0_2;
begin Result := nil; end;
procedure sub_006859F0(S0: Integer); stdcall;
begin
  dep_00705944.F4C.F6C.dep_00733C28(S0, 1);
end;
end.
