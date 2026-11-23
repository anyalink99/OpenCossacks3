unit GB006C3288;
interface
type
TW006C3288_0 = class;
TW006C3288_1 = class;
TW006C3288_0 = class(TObject)
  procedure dep_00864210(P0: Integer; P1: Integer);
end;
TW006C3288_1 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006C3288_0;
end;
function dep_00705944: TW006C3288_1;
procedure sub_006C3288(S0: Integer; S1: Integer); stdcall;
implementation
procedure TW006C3288_0.dep_00864210(P0: Integer; P1: Integer);
begin end;
function dep_00705944: TW006C3288_1;
begin Result := nil; end;
procedure sub_006C3288(S0: Integer; S1: Integer); stdcall;
begin
  dep_00705944.F50.dep_00864210(S1, S0);
end;
end.
