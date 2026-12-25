library Carrier;

uses
  frmDOFShader;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TDOFShaderForm;
    1: Result := @DOFShaderForm;
    2: Result := @ReleaseDOFShaderForm;
  end;
end;

procedure Use(Form: TDOFShaderForm); stdcall;
begin
  Form.EditingPHDRItem := nil;
end;

exports
  Keep, Use;

begin
end.
