unit XObjectEffect;

interface

uses Classes, OSWParents;

type
  TXUseLifeColor = (ulcAmbient, ulcDiffuse, ulcEmission, ulcSpecular, ulcAlphaChannel, ulcShininess,
    ulcTexOffset, ulcTexScale, ulcShaderID, ulcIgnoreFog, ulcNoLighting, ulcBlendMode, ulcColor,
    ulcJustColorIfNoLight, ulcCullFace);
  TXUseLifeColors = set of TXUseLifeColor;
  TXUseLifeFace = (ulfFront, ulfBack);
  TXUseLifeFaces = set of TXUseLifeFace;

  TXAlphaFadeAnimationEffect = class(TOSWObjectPrePostEffect)
  public
    FOnInStartReachedState: AnsiString;
    FOnInEndReachedState: AnsiString;
    FOnOutStartReachedState: AnsiString;
    FOnOutEndReachedState: AnsiString;
    FOnInEndReachedDisable: Boolean;
    FOnInEndReachedFreeEffect: Boolean;
    FOnInEndReachedFreeOwner: Boolean;
    FOnOutEndReachedDisable: Boolean;
    FOnOutEndReachedFreeEffect: Boolean;
    FOnOutEndReachedFreeOwner: Boolean;
    FOnInEndReachedInvisible: Boolean;
    FOnOutEndReachedInvisible: Boolean;
    FInEnabled: Boolean;
    FOutEnabled: Boolean;
    FInStartTime: Single;
    FInEndTime: Single;
    FInStartAlpha: Single;
    FInEndAlpha: Single;
    FOutStartTime: Single;
    FOutEndTime: Single;
    FOutStartAlpha: Single;
    FOutEndAlpha: Single;
    FIgnoreFrameBlend: Boolean;
    FAnimNameOnly: AnsiString;
    FAnimIndOnly: Integer;
    FAnimStartFrame: Integer;
    FAnimEndFrame: Integer;
    FUseZWrite: Boolean;
    FUseBlend: Boolean;
    FUseAlpha: Boolean;
    FUseColor: Boolean;
    FUseCull: Boolean;
    FUseOwnerAlpha: Boolean;
    FColor: TVector;
    FSavedZWrite: ByteBool;
    FSavedBlend: Boolean;
    FField0728: Boolean;
    FField0717: Boolean;
    FSavedBlendSource: TBlendFunction;
    FSavedBlendDest: TDstBlendFunction;
    FField0715: TComparisonFunction;
    FField0716: Single;
    FSavedColorMaterial: Boolean;
    FField0727: Cardinal;
    FField0726: Cardinal;
    FSavedColor: TVector;
    FField0733: Single;
    FField0718: Single;
    FField0216: Boolean;
    FField0182: Boolean;
    FField0125: Boolean;
    FField0102: Boolean;
    FField0171: Boolean;
  end;

  TXLifeColorEffect = class(TOSWObjectPrePostEffect)
  public
    FDeltaTime: Single;
    FDeltaSleep: Single;
    FColors: TObject;
    FField0467: TXUseLifeColors;
    FField0266: TXUseLifeFaces;
    FShaderID: Integer;
    FBlendingMode: TBlendingMode;
    FFaceCulling: TFaceCulling;
    FCurrIndex: Integer;
    FEnable: Boolean;
    FLoop: Boolean;
    FLoopBackward: Boolean;
    FBounceBackward: Boolean;
    FZWrite: Boolean;
    FZTest: Boolean;
    FTexScrollOffset: TAffineVector;
    FTexScrollCurrent: TAffineVector;
    FTexScrollTime: Single;
    FTexScrollDelta: Single;
    FOnStartReachedState: AnsiString;
    FOnEndReachedState: AnsiString;
    FOnEndReachedDisable: Boolean;
    FOnEndReachedFreeEffect: Boolean;
    FOnEndReachedFreeOwner: Boolean;
    FOnEndReachedInvisible: Boolean;
    FOnChangeReachedState: AnsiString;
    FOnReachedObject: TObject;
    FSavedZWrite: ByteBool;
    FSavedZTest: ByteBool;
    FSavedColorMaterial: Boolean;
    FSavedFog: Boolean;
    FSavedBlend: Boolean;
    FField0728: Boolean;
    FField0717: Boolean;
    FSavedBlendSource: TBlendFunction;
    FSavedBlendDest: TDstBlendFunction;
    FField0719: TComparisonFunction;
    FField0720: Single;
    FField0724: TComparisonFunction;
    FField0731: TComparisonFunction;
    FField0722: TComparisonFunction;
    FField0727: Cardinal;
    FField0726: Cardinal;
    FSavedColor: TVector;
    FField0725: Single;
    FField0732: Single;
    FField0723: Single;
    FField0464: Boolean;
    FField0734: array[0..1] of TDeclType1224;
    FField0738: array[0..1] of Integer;
    FField0735: TObject;
    FField0737: TXShaderTarget;
    FField0736: Integer;
    FFreeCallbacks: array of TNotifyEvent;
    FField0275: TOSWBaseSceneObject;
    FUseOwnerAlpha: Boolean;
  end;

  TXSecMaterialEffect = class(TOSWObjectPrePostEffect)
  public
    FMultitexture: Boolean;
    FMapTexCoordMode: TMapTexCoordMode;
    FLibMaterialName: AnsiString;
    FLibMaterial: TObject;
    FAmbient: TVector;
    FDiffuse: TVector;
    FEmission: TVector;
    FSpecular: TVector;
    FAlphaChannel: Single;
    FShininess: Integer;
    FColor: TVector;
    FBlendingMode: TBlendingMode;
    FFaceCulling: TFaceCulling;
    FUseAmbient: Boolean;
    FUseDiffuse: Boolean;
    FUseEmission: Boolean;
    FUseSpecular: Boolean;
    FUseAlphaChannel: Boolean;
    FUseShininess: Boolean;
    FUseBlendMode: Boolean;
    FUseColor: Boolean;
    FUseJustColorIfNoLight: Boolean;
    FUseFrontFace: Boolean;
    FUseBackFace: Boolean;
    FUseIgnoreFog: Boolean;
    FUseNoLighting: Boolean;
    FUseCullFace: Boolean;
    FField0464: Boolean;
    FField0728: Boolean;
    FSavedBlend: Boolean;
    FField0717: Boolean;
    FSavedBlendSource: TBlendFunction;
    FSavedBlendDest: TDstBlendFunction;
    FField0719: TComparisonFunction;
    FField0724: TComparisonFunction;
    FField0731: TComparisonFunction;
    FField0722: TComparisonFunction;
    FField0720: Single;
    FField0725: Single;
    FField0732: Single;
    FField0723: Single;
    FSavedFog: Boolean;
    FField0734: array[0..1] of TDeclType1224;
    FField0738: array[0..1] of Integer;
    FSavedColorMaterial: Boolean;
    FField0727: Cardinal;
    FField0726: Cardinal;
    FSavedColor: TVector;
    FSavedDepthFunc: Cardinal;
  end;

implementation

end.
