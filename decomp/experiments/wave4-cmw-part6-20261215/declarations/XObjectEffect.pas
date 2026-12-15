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
    FSavedCull: Boolean;
    FSavedAlphaTest: Boolean;
    FSavedBlendSource: TBlendFunction;
    FSavedBlendDest: TDstBlendFunction;
    FSavedAlphaFunc: TComparisonFunction;
    FSavedAlphaRef: Single;
    FSavedColorMaterial: Boolean;
    FSavedColorMode: Cardinal;
    FSavedColorFace: Cardinal;
    FSavedColor: TVector;
    FSavedFrontAlpha: Single;
    FSavedBackAlpha: Single;
    FDepthApplied: Boolean;
    FCullApplied: Boolean;
    FBlendApplied: Boolean;
    FAlphaApplied: Boolean;
    FColorApplied: Boolean;
  end;

  TXLifeColorEffect = class(TOSWObjectPrePostEffect)
  public
    FDeltaTime: Single;
    FDeltaSleep: Single;
    FColors: TObject;
    FMaterialFlags: TXUseLifeColors;
    FFaceFlags: TXUseLifeFaces;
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
    FSavedCull: Boolean;
    FSavedAlphaTest: Boolean;
    FSavedBlendSource: TBlendFunction;
    FSavedBlendDest: TDstBlendFunction;
    FSavedBlendAlphaFunc: TComparisonFunction;
    FSavedBlendAlphaRef: Single;
    FSavedColorAlphaFunc: TComparisonFunction;
    FSavedDiffuseAlphaFunc: TComparisonFunction;
    FSavedChannelAlphaFunc: TComparisonFunction;
    FSavedColorMode: Cardinal;
    FSavedColorFace: Cardinal;
    FSavedColor: TVector;
    FSavedColorAlphaRef: Single;
    FSavedDiffuseAlphaRef: Single;
    FSavedChannelAlphaRef: Single;
    FMaterialApplied: Boolean;
    FSavedMaterials: array[0..1] of TOSWMaterialColors;
    FSavedShininess: array[0..1] of Integer;
    FSavedShader: TObject;
    FSavedShaderTarget: TXShaderTarget;
    FSavedShaderID: Integer;
    FFreeCallbacks: array of TNotifyEvent;
    FFadeOwner: TOSWBaseSceneObject;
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
    FMaterialApplied: Boolean;
    FSavedCull: Boolean;
    FSavedBlend: Boolean;
    FSavedAlphaTest: Boolean;
    FSavedBlendSource: TBlendFunction;
    FSavedBlendDest: TDstBlendFunction;
    FSavedBlendAlphaFunc: TComparisonFunction;
    FSavedColorAlphaFunc: TComparisonFunction;
    FSavedDiffuseAlphaFunc: TComparisonFunction;
    FSavedChannelAlphaFunc: TComparisonFunction;
    FSavedBlendAlphaRef: Single;
    FSavedColorAlphaRef: Single;
    FSavedDiffuseAlphaRef: Single;
    FSavedChannelAlphaRef: Single;
    FSavedFog: Boolean;
    FSavedMaterials: array[0..1] of TOSWMaterialColors;
    FSavedShininess: array[0..1] of Integer;
    FSavedColorMaterial: Boolean;
    FSavedColorMode: Cardinal;
    FSavedColorFace: Cardinal;
    FSavedColor: TVector;
    FSavedDepthFunc: Cardinal;
  end;

implementation

end.
