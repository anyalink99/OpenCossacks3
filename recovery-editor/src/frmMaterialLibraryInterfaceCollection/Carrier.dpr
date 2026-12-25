library Carrier;

uses
  frmMaterialLibraryInterfaceCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormMaterialLibraryInterfaceCollection;
    1: Result := @frmMaterialLibraryInterfaceCollection.FormMaterialLibraryInterfaceCollection;
    2: Result := @ReleaseFormMaterialLibraryInterfaceCollection;
  end;
end;

exports
  Keep;

begin
end.
