unit GB00848484;
interface
function sub_00848484(const S: AnsiString): Boolean;
implementation
function sub_00848484(const S: AnsiString): Boolean;
var P: PChar;
begin
  Result := False;
  P := PChar(S);
  while P^ <> #0 do begin
    if not (P^ in ['0'..'9']) then Exit;
    Inc(P);
  end;
  Result := True;
end;
end.
