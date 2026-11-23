unit GB005BC8DC;
interface
type
TV005BC8DC = class;
TW005BC8DC = class;
TV005BC8DC = class(TObject) Pad0: array[0..67] of Byte; FX: TW005BC8DC; function sub_005BC8DC: Boolean; end;
TW005BC8DC = class(TObject)  procedure dep_004C0F6C; end;
implementation
procedure TW005BC8DC.dep_004C0F6C;
begin end;
function TV005BC8DC.sub_005BC8DC: Boolean;
begin Result := False; FX.dep_004C0F6C; end;
end.
