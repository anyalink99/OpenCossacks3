library Carrier;

uses
  frmGammaShader;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TGammaShaderForm;
    1: Result := @GammaShaderForm;
    2: Result := @ReleaseGammaShaderForm;
  end;
end;

procedure Use(Form: TGammaShaderForm); stdcall;
begin
  Form.EditingPHDRItem := nil;
end;

exports
  Keep, Use;

begin
end.
