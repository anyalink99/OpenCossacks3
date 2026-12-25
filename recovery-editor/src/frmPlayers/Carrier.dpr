library Carrier;

uses
  frmPlayers;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPlayers;
    1: Result := @FormPlayers;
    2: Result := @ReleaseFormPlayers;
  end;
end;

procedure Use(Form: TFormPlayers); stdcall;
begin
  Form.Players := nil;
end;

exports
  Keep, Use;

begin
end.
