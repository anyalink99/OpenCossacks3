unit GB004F00CC;
interface
type
TV004F00CC = class;
TW004F00CC = class;
TV004F00CC = class(TObject) Pad0: array[0..19] of Byte; FX: TW004F00CC; function sub_004F00CC: Boolean; end;
TW004F00CC = class(TObject)  procedure dep_004EF7A0; end;
implementation
procedure TW004F00CC.dep_004EF7A0;
begin end;
function TV004F00CC.sub_004F00CC: Boolean;
begin Result := False; FX.dep_004EF7A0; end;
end.
