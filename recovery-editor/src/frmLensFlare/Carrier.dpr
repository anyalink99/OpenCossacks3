library Carrier;

uses
  frmLensFlare;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TLensFlareForm;
    1: Result := @LensFlareForm;
    2: Result := @ReleaseLensFlareForm;
  end;
end;

procedure KeepProperties(Form: TLensFlareForm); stdcall;
begin
  Form.LensFlare := Form.LensFlare;
  Form.TextureLensFlare := Form.TextureLensFlare;
  Form.Environment := Form.Environment;
end;

exports
  Keep, KeepProperties;

begin
end.
