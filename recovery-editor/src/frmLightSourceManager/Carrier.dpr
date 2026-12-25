library Carrier;

uses
  frmLightSourceManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TLightSourceManagerForm;
    1: Result := @LightSourceManagerForm;
    2: Result := @ReleaseLightSourceManagerForm;
  end;
end;

procedure KeepProperties(Form: TLightSourceManagerForm); stdcall;
begin
  Form.LightSourceManager := Form.LightSourceManager;
end;

exports
  Keep, KeepProperties;

begin
end.
