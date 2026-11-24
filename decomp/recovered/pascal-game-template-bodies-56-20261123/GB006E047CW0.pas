unit GB006E047CW0;
interface
type
TW006E047C_0 = class;
TW006E047C_1 = class;
TW006E047C_2 = class;
TW006E047C_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW006E047C_1;
end;
TW006E047C_1 = class(TObject)
  procedure dep_00885940;
end;
TW006E047C_2 = class(TObject)

end;
TV006E047C = class(TObject) procedure sub_006E047C(A: Integer; B: Integer; S0: TW006E047C_2); end;
function dep_006D875C(P0: TObject): TW006E047C_0;
implementation
procedure TW006E047C_1.dep_00885940;
begin end;
function dep_006D875C(P0: TObject): TW006E047C_0;
begin Result := nil; end;
procedure TV006E047C.sub_006E047C(A: Integer; B: Integer; S0: TW006E047C_2);
var T0: TW006E047C_0;
begin
  T0 := dep_006D875C(S0);
  if T0 = nil then Exit;
  if T0.F10 = nil then Exit;
with TW006E047C_0(T0) do begin
  F10.dep_00885940;
end;
end;
end.
