library Carrier;

uses
  XGameObject, XDecal, WinMain;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TMainForm;
    100: Result := TXGameObject;
    101: Result := TXDecal;
    1: Result := @TMainForm.InitEditor;
    2: Result := @TMainForm.LoadFromFileGameMap;
    3: Result := @TMainForm.SaveToFileGameMap;
    4: Result := @TMainForm.FormUpdateMap;
    5: Result := @TMainForm.SetScrollBarZPosition;
    6: Result := @TMainForm.SetScrollBarXPosition;
    7: Result := @TMainForm.GetLastPickedGameObject;
    8: Result := @TMainForm.OnFilterSelection;
    9: Result := @TMainForm.ShowExternMenu;
    10: Result := @TMainForm.RegisterHotKeys;
    11: Result := @TMainForm.UnRegisterHotKeys;
    12: Result := @TMainForm.RefreshAntiAliasingGUI;
    13: Result := @TMainForm.RefreshTextureFilteringQualityGUI;
    14: Result := @TMainForm.RefreshWaterGUI;
    15: Result := @TMainForm.RefreshViewMenuItems;
  end;
end;

exports
  Keep;

begin
end.
