library Carrier;

uses
  Buttons, StdCtrls, OSWAnimatedSprite, OSWAtmosphere, OSWFireFX, OSWFountainFX, OSWSpriteFX, OSWThorFX, OSWTrail,
  OSWScene, OSWParticleFX, Spin, XGameObject, XTracerFX, frmPFXSourceEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXSourceEditor;
    1: Result := TBitBtn;
    2: Result := TButton;
    3: Result := TCheckBox;
    4: Result := TComboBox;
    5: Result := TEdit;
    6: Result := TLabel;
    7: Result := TMemo;
    8: Result := TOSWBAnimatedSpriteFX;
    9: Result := TOSWBAtmosphereFX;
    10: Result := TOSWBFireFX;
    11: Result := TOSWBFountainFX;
    12: Result := TOSWBSpriteFX;
    13: Result := TOSWBThorFX;
    14: Result := TOSWBTrailFX;
    15: Result := TOSWBaseBehaviour;
    16: Result := TOSWSourcePFXEffect;
    17: Result := TSpeedButton;
    18: Result := TSpinEdit;
    19: Result := TStaticText;
    20: Result := TXGameObject;
    21: Result := TXTracerFX;
    22: Result := @FormPFXSourceEditor;
    23: Result := @ReleaseFormPFXSourceEditor;
  end;
end;

exports
  Keep;

begin
end.
