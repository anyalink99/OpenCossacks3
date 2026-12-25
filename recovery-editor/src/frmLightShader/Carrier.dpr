library Carrier;

uses
  frmLightShader;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TLightShaderForm;
    1: Result := @LightShaderForm;
    2: Result := @ReleaseLightShaderForm;
  end;
end;

procedure Use(Form: TLightShaderForm); stdcall;
begin
  Form.LightShader := nil;
end;

exports
  Keep, Use;

begin
end.
