library Carrier;

uses
  frmAir;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TAirForm;
    1: Result := @AirForm;
    2: Result := @ReleaseAirForm;
  end;
end;

procedure Use(Form: TAirForm); stdcall;
begin
  Form.Air := nil;
end;

exports
  Keep, Use;

begin
end.
