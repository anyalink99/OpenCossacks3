unit GB0062B620;
interface
type
TV0062B620 = class;
TW0062B620 = class;
TV0062B620 = class(TObject) Pad0: array[0..7] of Byte; FL: TW0062B620; function dep_0062B77C: Integer; procedure sub_0062B620(I: Integer); end;
TW0062B620 = class(TObject)  procedure dep_0089E128(I: Integer); end;
implementation
function TV0062B620.dep_0062B77C: Integer;
begin Result := 0; end;
procedure TW0062B620.dep_0089E128(I: Integer);
begin end;
procedure TV0062B620.sub_0062B620(I: Integer);
begin if (I >= 0) and (I < dep_0062B77C) then FL.dep_0089E128(I); end;
end.
