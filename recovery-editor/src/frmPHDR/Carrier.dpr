library Carrier;

uses
  frmPHDR;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TPHDRForm;
    1: Result := @PHDRForm;
    2: Result := @ReleasePHDRForm;
  end;
end;

procedure Use(Form: TPHDRForm); stdcall;
begin
  Form.PHDRCollection := nil;
end;

exports
  Keep, Use;

begin
end.
