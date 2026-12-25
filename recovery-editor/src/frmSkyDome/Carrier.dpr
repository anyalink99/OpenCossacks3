library Carrier;

uses
  frmSkyDome;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TSkyDomeForm;
    1: Result := @SkyDomeForm;
    2: Result := @ReleaseSkyDomeForm;
  end;
end;

procedure Use(Form: TSkyDomeForm); stdcall;
begin
  Form.SkyDome := nil;
end;

exports
  Keep, Use;

begin
end.
