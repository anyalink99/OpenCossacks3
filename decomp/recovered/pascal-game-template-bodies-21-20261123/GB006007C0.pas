unit GB006007C0;
interface
type
TW006007C0_0 = class;
TW006007C0_1 = class;
TW006007C0_2 = class;
TW006007C0_0 = class(TObject)
  procedure dep_00753B38(P0: Integer);
end;
TW006007C0_1 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006007C0_0;
end;
TW006007C0_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006007C0_1;
end;
function dep_00705944: TW006007C0_2;
procedure sub_006007C0(S0: Integer); stdcall;
implementation
procedure TW006007C0_0.dep_00753B38(P0: Integer);
begin end;
function dep_00705944: TW006007C0_2;
begin Result := nil; end;
procedure sub_006007C0(S0: Integer); stdcall;
begin
  dep_00705944.F4C.F50.dep_00753B38(S0);
end;
end.
