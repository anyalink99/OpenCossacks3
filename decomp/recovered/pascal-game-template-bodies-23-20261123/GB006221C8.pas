unit GB006221C8;
interface
type
TW006221C8_0 = class;
TV006221C8 = class;
TW006221C8_2 = class;
TW006221C8_0 = class(TObject)
  function dep_0089DF38: Integer;
  procedure dep_0089DE54(P0: Integer);
end;
TV006221C8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW006221C8_0;
  F10: TW006221C8_2;
  Pad1: array[0..3] of Byte;
  F18: Integer;
  procedure sub_006221C8;
end;
TW006221C8_2 = class(TObject)
  procedure dep_004A96E8(P0: Integer);
end;
implementation
function TW006221C8_0.dep_0089DF38: Integer;
begin Result := 0; end;
procedure TW006221C8_0.dep_0089DE54(P0: Integer);
begin end;
procedure TW006221C8_2.dep_004A96E8(P0: Integer);
begin end;
procedure TV006221C8.sub_006221C8;
var L0: Integer;
begin
  L0 := FC.dep_0089DF38;
  if L0 <> -1 then begin
FC.dep_0089DE54(L0);
F10.dep_004A96E8(L0);
end;
  F18 := -1;
end;
end.
