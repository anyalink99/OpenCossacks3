unit GB005BD7DC;
interface
type
TV005BD7DC = class;
TW005BD7DC = class;
TV005BD7DC = class(TObject) Pad0: array[0..67] of Byte; FX: TW005BD7DC; function sub_005BD7DC: Boolean; end;
TW005BD7DC = class(TObject)  procedure dep_004C0F6C; end;
implementation
procedure TW005BD7DC.dep_004C0F6C;
begin end;
function TV005BD7DC.sub_005BD7DC: Boolean;
begin Result := False; FX.dep_004C0F6C; end;
end.
