unit OSWParents;

interface

uses Classes, Types, Graphics, Controls;

type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TVector4f = array[0..3] of Single;
  TMatrix2b = array[0..1, 0..1] of Byte;

  TProgressTimes = record
    DeltaTime: Double;
    NewTime: Double;
  end;

  TOSWMaterialColors = record
    Emission: TVector;
    Ambient: TVector;
    Diffuse: TVector;
    Specular: TVector;
  end;

  TXLightPatternData = record
    SkyVisible: Boolean;
    SkyActive: Boolean;
    SkyUpStartAngle: Single;
    SkyUpStopAngle: Single;
    SkyUpStartColor: TVector;
    SkyUpStopColor: TVector;
    SkyUpSlices: Integer;
    SkyUpStacks: Integer;
    SkyUpStartAngleUV: Single;
    SkyUpStopAngleUV: Single;
    SkyDownStartAngle: Single;
    SkyDownStopAngle: Single;
    SkyDownStartColor: TVector;
    SkyDownStopColor: TVector;
    SkyDownSlices: Integer;
    SkyDownStacks: Integer;
    SkyDownStartAngleUV: Single;
    SkyDownStopAngleUV: Single;
    SkyStarsVisible: Boolean;
    SkyStarsActive: Boolean;
    SkyStarsTwinkle: Boolean;
    SkyStarsRadius: Single;
    SkyStarsMaxStarsCount: Integer;
    SkyStarsStartHour: Integer;
    SkyStarsEndHour: Integer;
    SkyScaleFactor: TAffineVector;
    SkyFocalLength: Single;
    SkySceneScaleX: Single;
    SkySceneScaleY: Single;
    Year: Integer;
    Month: Integer;
    Day: Integer;
    Hour: Integer;
    Minute: Integer;
    Second: Integer;
    DateTimeEnable: Boolean;
    CloudsBlockHorizon: Single;
    CloudsBlockHeight: Single;
    CloudsBlockSpeedFactor: Single;
    CloudsBlockFogDensity: Single;
    CloudsBlockVisible: Boolean;
    CloudsBlockActive: Boolean;
    AirActive: Boolean;
    AirWeather: Integer;
    AirWeatherTarget: Integer;
    AirWeatherIntervalTarget: Integer;
    AirWeatherRandom: Boolean;
    AirWeatherRandomStart: Integer;
    AirWeatherRandomEnd: Integer;
    AirWindRandom: Boolean;
    AirWindVector: TVector;
    AirWindVectorTarget: TVector;
    AirWindIntervalTarget: Integer;
  end;

  TXTileInf = record
    Corners: array[0..1, 0..1] of Byte;
    Variant: Byte;
    Color: TVector4f;
  end;

  TXMinMaxQuadInf = record
    MinHeight: Single;
    MaxHeight: Single;
    Valid: Boolean;
  end;

  TXCliffInf = packed record
    Corners: array[0..1, 0..1] of ShortInt;
    Flags: TMatrix2b;
    Level: ShortInt;
    Mode: Byte;
    EdgeX: ShortInt;
    EdgeY: ShortInt;
    NeedsUpdate: Boolean;
  end;

  TActorAnimationReference = (aarMorph, aarSkeleton, aarNone, aarTransform);
  TActorFrameInterpolation = (afpNone, afpLinear, afpSkin, afpLSkin);
  TActorAnimationMode = (aamNone, aamPlayOnce, aamLoop, aamBounceForward, aamBounceBackward, aamLoopBackward, aamExternal);
  TXPoolOption = (poNone, poLibMat, poFull);
  TSpaceTextCharRange = (stcrDefault, stcrAlphaNum, stcrNumbers, stcrAll, stcrCustom);
  TOSWTextAdjust = (taLeft, taCenter, taRight);
  TXWaveSinCos = (wscSin, wscCos);
  TXMovementPathPosition = (mppNone, mppReplace, mppAdd);
  TXMovementPathScale = (mpsNone, mpsReplace, mpsMultiply);
  TXMovementPathRotate = (mprNone, mprReplace, mprAdd);
  TBlendFunction = (bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor, bfOneMinusDstColor, bfSrcAlpha, bfOneMinusSrcAlpha, bfDstAlpha, bfOneMinusDstAlpha, bfSrcAlphaSat);
  TDstBlendFunction = (dbfZero, dbfOne, dbfSrcColor, dbfOneMinusSrcColor, dbfDstColor, dbfOneMinusDstColor, dbfSrcAlpha, dbfOneMinusSrcAlpha, dbfDstAlpha, dbfOneMinusDstAlpha);
  TComparisonFunction = (cfNever, cfAlways, cfLess, cfLEqual, cfEqual, cfGreater, cfNotEqual, cfGEqual);
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100);
  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull);
  TMapTexCoordMode = (mtcmUndefined, mtcmNull, mtcmMain, mtcmDual, mtcmSecond);
  TXShaderTarget = (stNone, stVertex, stFragment, stProgram);
  TOSWGuiEvent = (geNone, geMouseDown, geMouseUp, geMouseMove, geClick, geKeyDown, geKeyUp);
  TXMovementMode = (mmNone, mmMove, mmTurn, mmFollow, mmArrow);
  TXTrackPointStates = (tpsIdle, tpsMoving, tpsTurning, tpsWaiting);
  TXObservationRotatingMode = (ormNone, ormTarget, ormDirection);
  TXTrackPointAction = (tpaNone, tpaStart, tpaMove, tpaStop);
  TXTrackPointActionState = (tpasNone, tpasPending, tpasActive);
  TXAnimationCycleItemAction = (aciaNone, aciaMove, aciaTurn, aciaState);
  TXTracerFXMode = (tfmLine, tfmRibbon, tfmCross);
  TXHMapGenTex = (hmgtHeight, hmgtNormal, hmgtSlope);

  TOSWProgressEvent = procedure(Sender: TObject; const DeltaTime, NewTime: Double) of object;
  TPathTravelStartEvent = procedure(Sender: TObject; Path: TObject) of object;
  TPathTravelStopEvent = procedure(Sender: TObject; Path: TObject; var Looped: Boolean) of object;
  TTerrainDataChangeQuadEvent = procedure(Sender: TObject; X, Y: Integer) of object;
  TXTracerRayCastFunction = procedure(const X, Z: Single; var Y: Single) of object;

  { Real parent hierarchy with exact Delphi 7 sizes and $A8 alignment }

  TOSWUpdateAbleComponent = class(TComponent)
  end; { size $30 (48) — TComponent is 48 bytes in Delphi 7 }

  TOSWCadenceAbleComponent = class(TOSWUpdateAbleComponent)
  end; { size $30 (48) }

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
    FAbsoluteMatrix: Pointer;       { $30 }
    FInvAbsoluteMatrix: Pointer;    { $34 }
    FLocalMatrix: Pointer;          { $38 }
    FObjectStyle: Byte;             { $3C }
    FListHandle: TObject;           { $40 }
    FPosition: TObject;             { $44 }
    FDirection: TObject;            { $48 }
    FUp: TObject;                   { $4C }
    FScaling: TObject;              { $50 }
    FChanges: Byte;                 { $54 }
    FParent: TOSWBaseSceneObject;   { $58 }
    FScene: TObject;                { $5C }
    FChildren: TObject;             { $60 }
    FVisible: Boolean;              { $64 }
    FUpdateCount: Integer;          { $68 }
    FShowAxes: Boolean;             { $6C }
    FRotation: TObject;             { $70 }
    FIsCalculating: Boolean;        { $74 }
    FObjectsSorting: Byte;          { $75 }
    FVisibilityCulling: Byte;       { $76 }
    FOnProgress: TOSWProgressEvent; { $78 (8-byte aligned under $A8!) }
    FOnAddedToParent: TNotifyEvent; { $80 }
    FOnPicked: TNotifyEvent;        { $88 }
    FGLBehaviours: TObject;         { $90 }
    FGLObjectEffects: TObject;      { $94 }
    FTagObject: TObject;            { $98 }
    FTagFloat: Single;              { $9C -> size $A0 (160) }
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FMaterial: TObject;             { $A0 }
    FOnDirectOpenGLRender: TObject; { $A4 -> size $A8 (168) }
  end;

  TOSWSceneObject = class(TOSWCustomSceneObject)
  end; { size $A8 (168) }

  TOSWBaseMesh = class(TOSWSceneObject)
  public
    FNormalsOrientation: Byte;      { $A8 }
    FMaterialLibrary: TObject;      { $AC }
    FLightmapLibrary: TObject;      { $B0 }
    FDimensionsCache: TVector;      { $B4 }
    FUseMeshMaterials: Boolean;     { $C4 }
    FOverlaySkeleton: Boolean;      { $C5 }
    FIgnoreMissingTextures: Boolean;{ $C6 }
    FAutoCentering: Byte;           { $C7 }
    FAutoScaling: TObject;          { $C8 }
    FMaterialCachePrepared: Boolean;{ $CC }
    FConnectivity: TObject;         { $D0 }
    FMeshObjects: TObject;          { $D4 }
    FSkeleton: TObject;             { $D8 -> size $DC (220) }
  end;

  TOSWQuadricObject = class(TOSWCustomSceneObject)
  public
    FNormals: Byte;                 { $A8 }
    FNormalDirection: Byte;         { $A9 -> size $AC (172) }
  end;

  TOSWSphere = class(TOSWQuadricObject)
  public
    FRadius: Single;                { $B0 (aligned to 8 because TOSWBaseSceneObject has 8-byte fields!) }
    FSlices: Integer;               { $B4 }
    FStacks: Integer;               { $B8 }
    FTop: ShortInt;                 { $BC }
    FBottom: ShortInt;              { $BD }
    FStart: Word;                   { $BE }
    FStop: Word;                    { $C0 }
    FTopCap: Byte;                  { $C2 }
    FBottomCap: Byte;               { $C3 -> size $C4 (196) }
  end;

  TOSWProxyObject = class(TOSWBaseSceneObject)
  public
    FMasterObject: TOSWBaseSceneObject; { $A0 }
    FProxyOptions: Byte;                { $A4 }
    FOnProgressProxy: TObject;          { $A8 }
    FMasterLibMaterial: TObject;        { $AC -> size $B0 (176) }
  end;

  TOSWBehaviour = class(TObject)
  public
    FOwner: TObject;                { $04 }
    FName: String;                  { $08 -> size $0C (12) }
  end;

  TOSWMovement = class(TOSWBehaviour)
  public
    FPaths: TObject;                                { $0C }
    FAutoStartNextPath: Boolean;                    { $10 }
    FActivePathIndex: Integer;                      { $14 }
    FOnAllPathTravelledOver: TNotifyEvent;          { $18 }
    FOnPathTravelStart: TPathTravelStartEvent;      { $20 }
    FOnPathTravelStop: TPathTravelStopEvent;        { $28 -> size $30 (48) }
  end;

  TOSWObjectPrePostEffect = class(TOSWBehaviour)
  public
    FDeferred: Boolean;             { $0C -> size $10 (16) }
  end;

  TOSWShader = class(TOSWUpdateAbleComponent)
  public
    FEnabled: Boolean;              { $30 }
    FLibMatUsers: TList;            { $34 }
    FVirtualHandle: TObject;        { $38 }
    FShaderStyle: Byte;             { $3C }
    FUpdateCount: Integer;          { $40 }
    FShaderActive: Boolean;         { $44 }
    FShaderInitialized: Boolean;    { $45 -> size $48 (72) }
  end;

  TOSWHAlign = (halLeft, halRight, halMiddle, halRightWidth, halParentLeft, halParentRight, halParentMiddle, halParentRightWidth);
  TOSWVAlign = (valTop, valBottom, valMiddle, valBottomHeight, valParentTop, valParentBottom, valParentMiddle, valParentBottomHeight);
  TOSWGuiBlinkState = (gbsBlinkHide, gbsBlinkColor, gbsBlinkPhase);
  TOSWGuiBlinkStates = set of TOSWGuiBlinkState;
  TOSWControlEvent = (ceMouse, ceKeyPress, ceFocuseAble, ceDrag);
  TOSWControlEvents = set of TOSWControlEvent;
  TOSWGuiMouseButton = (gmbLeft, gmbRight, gmbMiddle);
  TOSWGuiMouseButtons = set of TOSWGuiMouseButton;
  TOSWFadeOption = (foIn, foOut, foFreeze);
  TOSWFadeOptions = set of TOSWFadeOption;
  TOSWGuiMouseAction = procedure(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer) of object;
  TOSWGuiMouseMoveAction = procedure(Sender: TObject; Shift: TShiftState; X, Y: Integer) of object;
  TOSWGuiKeyAction = procedure(Sender: TObject; var Key: Word; Shift: TShiftState) of object;
  TOSWGuiKeyPressAction = procedure(Sender: TObject; var Key: Char) of object;

  TOSWBaseGui = class(TOSWBaseSceneObject)
  public
    FWidth: Integer;
    FHeight: Integer;
    FLogicWidth: Integer;
    FLogicHeight: Integer;
    FCursor: Integer;
    FVAlign: TOSWVAlign;
    FHAlign: TOSWHAlign;
    FPositionX: Integer;
    FPositionY: Integer;
    FRotation: Single;
    FNoZWrite: Boolean;
    FAllowScroll: Boolean;
    FNoScreenRect: Boolean;
    FBlinkTime: Single;
    FBlinkCount: Integer;
    FBlinkInterval: Single;
    FBlinkState: TOSWGuiBlinkStates;
    FAbsoluteBlend: Single;
    FUserBlend: Single;
    FUseColor: Boolean;
    FColor: TVector;
    FAbsoluteScaleX: Single;
    FAbsoluteScaleY: Single;
    FStringTag: String;
    FUpdateBeforeRender: Boolean;
    FIgnoreParentScale: Boolean;
    FScreenRect: TRect;
  end;

  TOSWBaseGuiControl = class(TOSWBaseGui)
  public
    FOnMouseDown: TOSWGuiMouseAction;
    FOnMouseMove: TOSWGuiMouseMoveAction;
    FOnMouseUp: TOSWGuiMouseAction;
    FOnMouseEnter: TNotifyEvent;
    FOnMouseLeave: TNotifyEvent;
    FOnKeyDown: TOSWGuiKeyAction;
    FOnKeyRepeat: TOSWGuiKeyAction;
    FOnKeyPress: TOSWGuiKeyPressAction;
    FOnKeyUp: TOSWGuiKeyAction;
    FOnFocusLost: TNotifyEvent;
    FOnFocusGot: TNotifyEvent;
    FEvents: TOSWControlEvents;
    FMouseButtons: TOSWGuiMouseButtons;
    FGuiName: String;
    FInherited: String;
    FHint: String;
    FTabOrder: Integer;
    FHitMask: TObject;
  end;

  TOSWBaseGuiTextControl = class(TOSWBaseGuiControl)
  public
    FTextVAlign: TOSWVAlign;
    FTextHAlign: TOSWHAlign;
    FTextOffsetX: Integer;
    FTextOffsetY: Integer;
    FBitmapFont: TOSWUpdateAbleComponent;
    FSpaceText: TObject;
    FTextColor: TVector;
    FTextBlinkColor: TVector;
    FFontName: String;
    FCaption: String;
    FCaptionW: WideString;
    FUseCaptionW: Boolean;
    FFormatted: Boolean;
    FFormatColAtt: TVector;
    FFormatColInf: TVector;
    FFormatColExt: TVector;
    FFormatColWar: TVector;
  end;

  TOSWImageGuiControl = class(TOSWBaseGuiTextControl)
  public
    FMaterial: TObject;
    FFadeOptions: TOSWFadeOptions;
    FFadeTime: Single;
    FFadeAutoDestroy: Boolean;
    FFadeFreezeTime: Single;
    FFadeCount: Integer;
    FOnFadeInEnd: TNotifyEvent;
    FOnFadeOutEnd: TNotifyEvent;
    FOnFreezeEnd: TNotifyEvent;
    FFadePhase: TOSWFadeOption;
    FFadeAlpha: Single;
    FFadeStarted: Boolean;
    FTileOffsetX: Integer;
    FTileOffsetY: Integer;
    FTileScaleX: Single;
    FTileScaleY: Single;
    FMatOffsetX: Integer;
    FMatOffsetY: Integer;
  end;

  TXGuiLayer = class(TOSWImageGuiControl)
  public
    FButtons: TObject;              { $268 (8-byte aligned!) }
    FFonts: TObject;                { $26C }
    FWideFonts: TObject;            { $270 }
    FDefaultCursorIndex: Integer;   { $274 }
    FScrollEnabled: Boolean;        { $278 -> size $27C (636) }
  end;

  TXStretchLogicBase = class(TObject)
  public
    RowSpacing: Single;             { $04 }
    MinimumSpan: Single;            { $08 }
    MaximumSpan: Single;            { $0C }
    Direction: TAffineVector;       { $10 }
    UseDirection: Boolean;          { $1C }
    UseCollision: Boolean;          { $1D -> size $20 (32) }
  end;

  TXAnimationCycleItem = class(TObject)
  public
    Owner: TObject;                 { $04 }
    FAnimationName: AnsiString;     { $08 }
    FNumberCycle: Integer;          { $0C }
    FAnimationIndex: Integer;       { $10 }
    FAction: TXAnimationCycleItemAction; { $14 }
    FTrackPointMoveStep: Single;    { $18 }
    FTrackPointTurnStep: Single;    { $1C }
    FTrackPointIdleName: AnsiString;   { $20 }
    FTrackPointPresetName: AnsiString; { $24 }
    CachedPreset: TObject;          { $28 }
    FExecuteStateName: AnsiString;  { $2C }
    StateIndex: Integer;            { $30 }
    FTrackPointMode: TXMovementMode;{ $34 -> size $38 (56) }
  end;

implementation

end.
