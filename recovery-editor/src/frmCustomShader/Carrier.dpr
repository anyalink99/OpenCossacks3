library Carrier;

uses
  frmCustomShader;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCustomShaderForm;
    1: Result := @CustomShaderForm;
    2: Result := @ReleaseCustomShaderForm;
    3: Result := @TCustomShaderForm.SetCodeProgram;
  end;
end;

procedure Use(Form: TCustomShaderForm); stdcall;
begin
  Form.CustomShader := nil;
end;

exports
  Keep, Use;

begin
end.
