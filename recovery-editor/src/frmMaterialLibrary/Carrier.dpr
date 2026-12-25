library Carrier;

uses
  Buttons, StdCtrls, Spin, XGameObject, frmMaterialLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormMaterialLibrary;
    1: Result := TBitBtn;
    2: Result := TButton;
    3: Result := TCheckBox;
    4: Result := TComboBox;
    5: Result := TEdit;
    6: Result := TLabel;
    7: Result := TMemo;
    8: Result := TSpeedButton;
    9: Result := TSpinEdit;
    10: Result := TStaticText;
    11: Result := TXGameObject;
    12: Result := @TFormMaterialLibrary.SelectByName;
    13: Result := @FormMaterialLibrary;
    14: Result := @ReleaseFormMaterialLibrary;
  end;
end;

exports
  Keep;

begin
end.
