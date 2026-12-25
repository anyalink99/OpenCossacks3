library Carrier;

uses
  frmEnvironment;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TEnvironmentForm;
    1: Result := @EnvironmentForm;
    2: Result := @ReleaseEnvironmentForm;
  end;
end;

procedure Use(Form: TEnvironmentForm); stdcall;
begin
  Form.Environment := nil;
end;

exports
  Keep, Use;

begin
end.
