library Carrier;

uses
  frmArmy;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormArmy;
    1: Result := @FormArmy;
    2: Result := @ReleaseFormArmy;
  end;
end;

procedure Use(Form: TFormArmy); stdcall;
begin
  Form.Armies := nil;
end;

exports
  Keep, Use;

begin
end.
