unit GB006859B8;
interface
type
TW006859B8_0 = class;
TW006859B8_1 = class;
TW006859B8_2 = class;
TW006859B8_0 = class(TObject)
  procedure dep_00733BB4(P0: Integer; P1: Byte);
end;
TW006859B8_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006859B8_0;
end;
TW006859B8_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006859B8_1;
end;
function dep_00705944: TW006859B8_2;
procedure sub_006859B8(S0: Integer); stdcall;
implementation
procedure TW006859B8_0.dep_00733BB4(P0: Integer; P1: Byte);
begin end;
function dep_00705944: TW006859B8_2;
begin Result := nil; end;
procedure sub_006859B8(S0: Integer); stdcall;
begin
  dep_00705944.F4C.F6C.dep_00733BB4(S0, 1);
end;
end.
