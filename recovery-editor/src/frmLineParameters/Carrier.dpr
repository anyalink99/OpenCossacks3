library Carrier;

uses
  frmLineParameters;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TLineParametersForm;
    1: Result := @LineParametersForm;
    2: Result := @ReleaseLineParametersForm;
  end;
end;

procedure Use(Form: TLineParametersForm); stdcall;
begin
  Form.LineParameters := nil;
end;

exports
  Keep, Use;

begin
end.
