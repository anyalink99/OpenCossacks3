unit GB00629D00;
interface
type
TV00629D00 = class;
TW00629D00 = class;
TV00629D00 = class(TObject) Pad0: array[0..7] of Byte; FL: TW00629D00; function dep_00629F00: Integer; procedure sub_00629D00(I: Integer); end;
TW00629D00 = class(TObject)  procedure dep_0089E128(I: Integer); end;
implementation
function TV00629D00.dep_00629F00: Integer;
begin Result := 0; end;
procedure TW00629D00.dep_0089E128(I: Integer);
begin end;
procedure TV00629D00.sub_00629D00(I: Integer);
begin if (I >= 0) and (I < dep_00629F00) then FL.dep_0089E128(I); end;
end.
