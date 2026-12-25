library Carrier;

uses
  OSWWin32Viewer, FRMaterialPreview;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TRMaterialPreview;
    1: Result := @TRMaterialPreview.SetHandle;
  end;
end;

procedure Use(Form: TRMaterialPreview); stdcall;
begin
  Form.OSWMaterial := Form.OSWMaterial;
end;

// A class that is reached only through class methods or "is" is linked as nil
function KeepClass(Index: Integer): TClass; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWSceneViewer;
  end;
end;

exports
  Keep, Use, KeepClass;

begin
end.
