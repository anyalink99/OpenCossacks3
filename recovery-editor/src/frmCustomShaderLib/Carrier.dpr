library Carrier;

uses
  frmCustomShaderLib;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCustomShaderLibForm;
    1: Result := @CustomShaderLibForm;
    2: Result := @ReleaseCustomShaderLibForm;
  end;
end;

procedure Use(Form: TCustomShaderLibForm); stdcall;
begin
  Form.CustomShaderLibrary := nil;
end;

exports
  Keep, Use;

begin
end.
