library Carrier;

uses
  frmGameObjectsGrid;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TGameObjectsGridForm;
    1: Result := @frmGameObjectsGrid.GameObjectsGridForm;
    2: Result := @ReleaseGameObjectsGridForm;
    3: Result := @TGameObjectsGridForm.SetGameObjectsGrid;
    4: Result := @TGameObjectsGridForm.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
