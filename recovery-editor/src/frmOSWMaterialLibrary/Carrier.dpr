library Carrier;

uses
  frmOSWMaterialLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormOSWMaterialLibrary;
    1: Result := @FormOSWMaterialLibrary;
    2: Result := @ReleaseFormOSWMaterialLibrary;
  end;
end;

procedure Use(Form: TFormOSWMaterialLibrary); stdcall;
begin
  Form.ClassMaterialLibrary := nil;
end;

exports
  Keep, Use;

begin
end.
