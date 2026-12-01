unit GB00825E34_BOOL;

{ XSpacePartition: the render-pool callback of the impostor pool (registered by XGameObject 0x7CE954 with the
  space partition as Self): renders the impostor of a pool item with the shadow map's light shader switched
  off around the builder pass, then draws every space child of the item through the impostor. }

interface
{$A4}
{$G+}
uses Classes, GC00825E34_BOOL;
type
  TVector = array[0..3] of Single;
  TAffineVector = array[0..2] of Single;
  PVector = ^TVector;
  TColorVector = TVector;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;
  TGLSize = record
    cx, cy: Longint;
  end;
  THmgPlane = TVector;
  TFrustum = record
    pLeft, pTop, pRight, pBottom, pNear, pFar: THmgPlane;
  end;
  TRenderContextClippingInfo = record
    origin: TVector;
    clippingDirection: TVector;
    viewPortRadius: Single;
    farClippingDistance: Single;
    frustum: TFrustum;
  end;

  TOSWLibMaterial = class(TCollectionItem);  { OSWTexture (type reference) }
  TOSWTextureHandle = class(TObject);        { OSWContext (type reference) }
  TOSWVirtualHandle = class(TObject);        { OSWContext (type reference) }
  TOSWColor = class(TPersistent);            { OSWTexture (type reference) }
  TOSWRenderPoint = class(TComponent);       { OSWScene (type reference) }
  TXViewFrustum = class(TObject);            { XViewFrustum (type reference) }
  TXCustomShader = class(TObject);           { XCustomShader (type reference) }
  TXCustomShaderLibrary = class(TObject);    { XCustomShader (type reference) }
  TXCustomShaderEnv = class(TObject);        { XCustomShader (type reference) }

  TOSWStateCache = class;
  { OSWRender.TRenderContextInfo, the OSW port of GLScene's render context record }
  TRenderContextInfo = record
    scene: TObject;                     // 00
    buffer: TObject;                    // 04
    cameraPosition: TVector;            // 08
    cameraDirection, cameraUp: TVector; // 18, 28
    modelViewMatrix: PMatrix;           // 38
    viewPortSize: TGLSize;              // 3C
    renderDPI: Integer;                 // 44
    materialLibrary: TObject;           // 48
    lightmapLibrary: TObject;           // 4C
    fogDisabledCounter: Integer;        // 50
    lightingDisabledCounter: Integer;   // 54
    drawState: Byte;                    // 58
    objectsSorting: Byte;               // 59
    visibilityCulling: Byte;            // 5A
    guiRenderIndex: Integer;            // 5C
    renderPass: Byte;                   // 60
    GLStates: TOSWStateCache;           // 64
    rcci: TRenderContextClippingInfo;   // 68
    sceneAmbientColor: TColorVector;    // F0
    bufferFaceCull: Boolean;            // 100
    proxySubObject: Boolean;            // 101
    ignoreMaterials: Boolean;           // 102
  end;

  { _Unit104.TOSWStateCache (VMT 0x88ED88, size $194): the GL state cache of the render context }
  TOSWStateCache = class(TObject)
  public
    procedure dep_0088F1B8(Shader: TObject; var rci: TRenderContextInfo; Sender: TObject);
    procedure dep_0088F244(Shader: TObject; var rci: TRenderContextInfo);
  end;

  { OSWMisc.TOSWUpdateAbleObject / TOSWCoordinates (GLScene TGLUpdateAbleObject / TGLCoordinates) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;              // 04
    FUpdating: Integer;               // 08
    F0C: Integer;                     // 0C
    FOnNotifyChange: TNotifyEvent;    // 10
  end;
  TOSWCoordinates = class(TOSWUpdateAbleObject)
  private
    FStyle: Byte;                     // 18
    FCoords: TVector;                 // 1C
    FPDefaultCoords: PMatrix;         // 2C
  public
    function dep_00890BF0: Single;    // MaxXYZ
  end;

  { OSWPersistentClasses.TPersistentObject / TPersistentObjectList (GLScene) }
  IPersistentObject = interface
    procedure WriteToFiler(Writer: TObject);
    procedure ReadFromFiler(Reader: TObject);
  end;
  TPersistentObject = class(TPersistent, IPersistentObject)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  public
    procedure WriteToFiler(Writer: TObject);
    procedure ReadFromFiler(Reader: TObject);
  end;
  TPointerObjectList = array[0..MaxInt shr 3] of TObject;
  PPointerObjectList = ^TPointerObjectList;
  TPersistentObjectList = class(TPersistentObject)
  private
    FList: PPointerObjectList;        // 08
    FCount: Integer;                  // 0C
    FCapacity: Integer;               // 10
    FGrowthDelta: Integer;            // 14
  public
    property Count: Integer read FCount;
    property List: PPointerObjectList read FList;
  end;

  { OSWMisc.TOSWCadenceAbleComponent / TOSWUpdateAbleComponent (VMT 0x8901C0 / 0x890290) }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure dep_00890850; virtual;  // DoProgress
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure dep_00890854; virtual;  // NotifyChange
  end;

  TOSWBaseSceneObject = class;

  { OSWScene.TOSWBaseSceneObject (VMT 0x4C659C, size 0xA0), the port of GLScene TGLBaseSceneObject }
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix; // 30, 34
    FLocalMatrix: PMatrix;            // 38
    FObjectStyle: Byte;               // 3C
    FListHandle: TObject;             // 40
    FPosition: TOSWCoordinates;       // 44
    FDirection, FUp: TOSWCoordinates; // 48, 4C
    FScaling: TOSWCoordinates;        // 50
    FChanges: Byte;                   // 54
    FParent: TOSWBaseSceneObject;     // 58
    FScene: TComponent;               // 5C
    FChildren: TObject;               // 60
    FVisible: Boolean;                // 64
    FUpdateCount: Integer;            // 68
    FShowAxes: Boolean;               // 6C
    FRotation: TOSWCoordinates;       // 70
    FIsCalculating: Boolean;          // 74
    FObjectsSorting: Byte;            // 75
    FVisibilityCulling: Byte;         // 76
    FOnProgress: TNotifyEvent;        // 78
    FOnAddedToParent: TNotifyEvent;   // 80
    FOnPicked: TNotifyEvent;          // 88
    FGLBehaviours: TPersistent;       // 90
    FGLObjectEffects: TPersistent;    // 94
    FTagObject: TObject;              // 98
    FTagFloat: Single;                // 9C
  public
    function dep_004CA154: PMatrix;   // AbsoluteMatrixAsAddress
    function dep_004CA480: PVector;   // AbsolutePositionAsAddress
    property Scaling: TOSWCoordinates read FScaling;
    property Parent: TOSWBaseSceneObject read FParent;
  end;

  { OSWTexture.TOSWShader (VMT 0x4E7960, size $48; GLScene TGLShader, ctor 0x4EB580) }
  TOSWShaderStyle = (ssHighLevel, ssLowLevel, ssReplace);
  TOSWShaderFailedInitAction = (fiaSilentDisable, fiaRaiseStandardException, fiaRaiseHandledException,
    fiaReRaiseException);
  TOSWShader = class(TOSWUpdateAbleComponent)
  private
    FEnabled: Boolean;                          // 30
    FLibMatUsers: TList;                        // 34
    FVirtualHandle: TOSWVirtualHandle;          // 38
    FShaderStyle: TOSWShaderStyle;              // 3C
    FUpdateCount: Integer;                      // 40
    FShaderActive: Boolean;                     // 44
    FFailedInitAction: TOSWShaderFailedInitAction; // 45
  end;

  { XLightShader.TXLightShader (VMT 0x8582D4... size $C4): published fields from RTTI }
  TXShaderType = (stNone, stSM20, stSM30);
  TXShaderTarget = (stHF, stDef, stNon, stGrass, stDecal, stDecalCubeMap, stCustom);
  TXLightShader = class(TOSWShader)
  private
    FHFCustomShader20: TXCustomShader;            // 48
    FDefCustomShader20: TXCustomShader;           // 4C
    FNoneCustomShader20: TXCustomShader;          // 50
    FGrassCustomShader20: TXCustomShader;         // 54
    FDecalCustomShader20: TXCustomShader;         // 58
    FDecalCubeMapCustomShader20: TXCustomShader;  // 5C
    FCustomShaderLib20: TXCustomShaderLibrary;    // 60
    FHFCustomShader30: TXCustomShader;            // 64
    FDefCustomShader30: TXCustomShader;           // 68
    FNoneCustomShader30: TXCustomShader;          // 6C
    FGrassCustomShader30: TXCustomShader;         // 70
    FDecalCustomShader30: TXCustomShader;         // 74
    FDecalCubeMapCustomShader30: TXCustomShader;  // 78
    FCustomShaderLib30: TXCustomShaderLibrary;    // 7C
    FShaderLevel: TXShaderType;                   // 80
    FShaderTarget: TXShaderTarget;                // 81
    FShaderID: Integer;                           // 84
    procedure SetShaderTarget(const Value: TXShaderTarget);
    function GetAppliedShader: TXCustomShader;
  public
    property ShaderTarget: TXShaderTarget read FShaderTarget write SetShaderTarget;
    property ShaderID: Integer read FShaderID write FShaderID;
    property AppliedShader: TXCustomShader read GetAppliedShader;
  end;

  { XShadowMap.TXShadowMap (VMT 0x81B028, size $1B0): RTTI fields, the rest from Create 0x81B72C, the
    extension check 0x81BE78, the reset 0x81BF4C and the handle release 0x81C3AC }
  TXShadowMap = class(TOSWBaseSceneObject)
  private
    FShadowed: Boolean;                           // A0
    FDepthTexture: TOSWTextureHandle;             // A4
    FFrameBufferHandle: TOSWTextureHandle;        // A8  released like the depth texture
    FFrameBufferSupported: Boolean;               // AC  set when EXTFrameBufferObject and the FBO check pass
    FRenderBufferHandle: TOSWTextureHandle;       // B0  released like the depth texture
    FDepthTextureWidth: Integer;                  // B4
    FDepthTextureHeight: Integer;                 // B8
    FBlendingShadow: Boolean;                     // BC
    FARBShadowAmbient: Boolean;                   // BD
    FARBShadow: Boolean;                          // BE  GL extension flag
    FARBDepthTexture: Boolean;                    // BF  GL extension flag
    FARBMultitexture: Boolean;                    // C0  GL extension flag
    FEXTFrameBufferObject: Boolean;               // C1
    FMaxTextureUnits: Integer;                    // C4  glGetIntegerv(GL_MAX_TEXTURE_UNITS)
    FSupported: Boolean;                          // C8
    FPolygonOffsetScale: Single;                  // CC
    FPolygonOffsetBias: Single;                   // D0
    FMinShadowedHeight: Single;                   // D4
    FAvShadowedHeight: Single;                    // D8
    FMaxShadowedHeight: Single;                   // DC
    FBlendingDiffuse: TOSWColor;                  // E0
    FLightPosition: TOSWCoordinates;              // E4
    FLightTarget: TOSWCoordinates;                // E8
    FLightUp: TOSWCoordinates;                    // EC
    FLightDepth: Single;                          // F0
    FProjectionMatrix: TMatrix;                   // F4
    FViewMatrix: TMatrix;                         // 134
    FFrustum: TXViewFrustum;                      // 174
    FSpaceMinHeight: Single;                      // 178
    FSpaceMaxHeight: Single;                      // 17C
    FCriticalAltitude: Single;                    // 180
    FCorrectAltitude: Single;                     // 184
    FAddHeight: Single;                           // 188
    FReallocateDepthTextureHandleNeeded: Boolean; // 18C
    FLightShader: TXLightShader;                  // 190
  public
    property LightShader: TXLightShader read FLightShader;
  end;

  { OSWImposter.TOSWImposterBuilder (VMT 0x55BD70, size $74): published fields up to ImposterOptions }
  TImposter = class;
  TImposterOption = (impoBlended, impoAlphaTest, impoPerspectiveCorrection, impoRotated);
  TImposterOptions = set of TImposterOption;
  TOSWImposterBuilder = class(TOSWUpdateAbleComponent)
  private
    FBackColor: TOSWColor;                        // 30
    FBuildOffset: TOSWCoordinates;                // 34
    FImposterRegister: TPersistentObjectList;     // 38
    FRenderPoint: TOSWRenderPoint;                // 3C
    FImposterOptions: TImposterOptions;           // 40
  public
    procedure dep_0055DF54; virtual;
    procedure dep_0055DF64; virtual;
    procedure Render(var rci: TRenderContextInfo; ImpostoredObject: TOSWBaseSceneObject;
      LibMaterial: TOSWLibMaterial; Imposter: TImposter); virtual; abstract;
    procedure dep_0055E0B8; virtual;
    property ImposterOptions: TImposterOptions read FImposterOptions;
  end;

  { OSWImposter.TImposter (VMT 0x55BAEC, size $130, parent TObject, 7 virtual slots: 0x55C600, Create 0x55C4E0,
    0x55C71C, 0x55CBBC, 0x55CD60, Render 0x55D604, RenderMatrix 0x55D85C; Destroy 0x55C598). GLScene TImposter
    extended by OSW: fields from Create/Destroy and the methods 0x55C71C/0x55CBD0/0x55CE08/0x55D070/0x55D604/
    0x55D85C/0x55DAF4/0x55DCAC/0x55DDA4 }
  TImposter = class(TObject)
  private
    FRequestCount: Integer;                       // 04
    FBuilder: TOSWImposterBuilder;                // 08 (Create)
    FTexture: TOSWTextureHandle;                  // 0C (Create, Destroy, 0x55DD98, 0x55DDA4)
    FImpostoredObject: TOSWBaseSceneObject;       // 10 (setter 0x55CE04)
    FLibMaterial: TOSWLibMaterial;                // 14 (0x55D034, 0x55CE08)
    FAspectRatio: Single;                         // 18 (1.0 in Create)
    FModulated: Boolean;                          // 1C
    F20: Int64;                                   // 20 (0 in Create)
    F28: Int64;                                   // 28 (0 in Create)
    F30: TVector;                                 // 30 (distance tests 0x55DCAC)
    F40: TVector;                                 // 40
    F50: TAffineVector;                           // 50
    F5C: TVector;                                 // 5C
    F6C: TVector;                                 // 6C
    F7C: TObject;                                 // 7C (nil in Create, freed in Destroy)
    F80: TObject;                                 // 80
    F84: TObject;                                 // 84
    F88: TOSWTextureHandle;                       // 88 (optional second handle: Create, 0x55DDA4)
    F8C: Boolean;                                 // 8C
    F8D: Byte;                                    // 8D
    F8E: Byte;                                    // 8E
    procedure dep_0055CE04(const Value: TOSWBaseSceneObject);
  protected
    FVx, FVy: TVector;                            // 90, A0
    FStaticOffset: TVector;                       // B0
    FQuad: array[0..3] of TVector;                // C0
    F100: TAffineVector;                          // 100
    FStaticScale: Single;                         // 10C
    F110, F111, F112, F113, F114, F115: Boolean;  // 110..115 (0x55C71C/0x55CD60)
    F118: Integer;                                // 118
    F11C, F11D: Byte;                             // 11C, 11D
    F120: TVector;                                // 120
    procedure dep_0055C600; virtual;
    procedure dep_0055CBD0;
  public
    constructor Create(ABuilder: TOSWImposterBuilder); virtual;
    destructor Destroy; override;
    procedure dep_0055C71C; virtual;
    procedure dep_0055CBBC; virtual;
    procedure dep_0055CD60; virtual;
    procedure dep_0055CE08;
    procedure dep_0055D034;
    procedure dep_0055D070(var rci: TRenderContextInfo; Count: Integer);
    procedure Render(const ObjPos, LocalCameraPos: TVector; Size: Single; Index: Integer); virtual;
    procedure RenderMatrix(var rci: TRenderContextInfo; Matrix: PMatrix; Index: Integer); virtual;
    procedure dep_0055DAF4(var rci: TRenderContextInfo; Count: Integer);
    procedure dep_0055DC74;
    function dep_0055DCAC(var rci: TRenderContextInfo; MinRatio, MaxDistance: Single): Boolean;
    function dep_0055DD98: Boolean;
    procedure dep_0055DDA4;
    property Builder: TOSWImposterBuilder read FBuilder;
    property ImpostoredObject: TOSWBaseSceneObject read FImpostoredObject write dep_0055CE04;
    property LibMaterial: TOSWLibMaterial read FLibMaterial;
  end;

  { _Unit144.TXRenderPoolItem (VMT 0x5459CC, size $34, ctor 0x545BD8) }
  TXRenderPoolItem = class(TObject)
  private
    FList: TPersistentObjectList;                 // 04
    FImposter: TImposter;                         // 08
  public
    property List: TPersistentObjectList read FList;
    property Imposter: TImposter read FImposter;
  end;

  TXSpacePartition = class;
  { XSpacePartition.TXSpaceChild (VMT 0x81ECA4, size $80, ctor 0x81F3EC) }
  TXSpaceChild = class(TObject)
  private
    FOwner: TXSpacePartition;                     // 04
    FSectors: TPersistentObjectList;              // 08
    FObject: TOSWBaseSceneObject;                 // 0C
  public
    property SceneObject: TOSWBaseSceneObject read FObject;
  end;

  { XSpacePartition.TXSpacePartition (VMT 0x81EE2C, size $1E0) }
  TXSpacePartition = class(TOSWBaseSceneObject)
  public
    procedure RenderImposterPool(var rci: TRenderContextInfo; Item: TObject);
  end;

var
  dep_008FA6F4: Integer;   { impostor instances drawn }
  dep_008FA6F8: Integer;   { impostor pool passes }

procedure dep_004A257C(const V1, V2: TVector; var Result: TVector);   // VectorSubtract

implementation

procedure dep_004A257C(const V1, V2: TVector; var Result: TVector); begin end;
procedure TOSWStateCache.dep_0088F1B8(Shader: TObject; var rci: TRenderContextInfo; Sender: TObject); begin end;
procedure TOSWStateCache.dep_0088F244(Shader: TObject; var rci: TRenderContextInfo); begin end;
function TOSWCoordinates.dep_00890BF0: Single; begin Result := 0; end;
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
procedure TPersistentObject.WriteToFiler(Writer: TObject); begin end;
procedure TPersistentObject.ReadFromFiler(Reader: TObject); begin end;
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
function TOSWBaseSceneObject.dep_004CA154: PMatrix; begin Result := nil; end;
function TOSWBaseSceneObject.dep_004CA480: PVector; begin Result := nil; end;
procedure TXLightShader.SetShaderTarget(const Value: TXShaderTarget); begin end;
function TXLightShader.GetAppliedShader: TXCustomShader; begin Result := nil; end;
procedure TOSWImposterBuilder.dep_0055DF54; begin end;
procedure TOSWImposterBuilder.dep_0055DF64; begin end;
procedure TOSWImposterBuilder.dep_0055E0B8; begin end;
procedure TImposter.dep_0055CE04(const Value: TOSWBaseSceneObject); begin end;
procedure TImposter.dep_0055C600; begin end;
procedure TImposter.dep_0055CBD0; begin end;
destructor TImposter.Destroy; begin end;
procedure TImposter.dep_0055CE08; begin end;
procedure TImposter.dep_0055D034; begin end;
procedure TImposter.dep_0055DC74; begin end;
procedure TImposter.dep_0055DDA4; begin end;
constructor TImposter.Create(ABuilder: TOSWImposterBuilder); begin end;
procedure TImposter.dep_0055C71C; begin end;
procedure TImposter.dep_0055CBBC; begin end;
procedure TImposter.dep_0055CD60; begin end;
procedure TImposter.Render(const ObjPos, LocalCameraPos: TVector; Size: Single; Index: Integer); begin end;
procedure TImposter.RenderMatrix(var rci: TRenderContextInfo; Matrix: PMatrix; Index: Integer); begin end;
procedure TImposter.dep_0055D070(var rci: TRenderContextInfo; Count: Integer); begin end;
procedure TImposter.dep_0055DAF4(var rci: TRenderContextInfo; Count: Integer); begin end;
function TImposter.dep_0055DCAC(var rci: TRenderContextInfo; MinRatio, MaxDistance: Single): Boolean; begin Result := False; end;
function TImposter.dep_0055DD98: Boolean; begin Result := False; end;

procedure TXSpacePartition.RenderImposterPool(var rci: TRenderContextInfo; Item: TObject);
var
  Imp: TImposter;
  Applied: TXCustomShader;
  SavedTarget: TXShaderTarget;
  SavedID: Integer;
  LocalCameraPos, ObjPos: TVector;
  I: Integer;
  Obj: TOSWBaseSceneObject;
begin
  Inc(dep_008FA6F8);
  with TXRenderPoolItem(Item) do
  begin
    Imp := Imposter;
    if not (Imp.dep_0055DCAC(rci, 0.2, 4000) and Imp.dep_0055DD98) then
    begin
      Applied := TXShadowMap(Parent).LightShader.AppliedShader;
      SavedID := TXShadowMap(Parent).LightShader.ShaderID;
      SavedTarget := TXShadowMap(Parent).LightShader.ShaderTarget;
      if Applied <> nil then
        rci.GLStates.dep_0088F244(TXShadowMap(Parent).LightShader, rci);
      Imp.Builder.Render(rci, Imp.ImpostoredObject, Imp.LibMaterial, Imp);
      if Applied <> nil then
      begin
        TXShadowMap(Parent).LightShader.ShaderID := SavedID;
        TXShadowMap(Parent).LightShader.ShaderTarget := SavedTarget;
        rci.GLStates.dep_0088F1B8(TXShadowMap(Parent).LightShader, rci, Self);
      end;
    end;
    Imp.dep_0055D070(rci, List.Count);
    for I := List.Count - 1 downto 0 do
    begin
      Obj := TXSpaceChild(List.List[I]).SceneObject;
      ObjPos := Obj.dep_004CA480^;
      dep_004A257C(rci.cameraPosition, ObjPos, LocalCameraPos);
      if impoRotated in Imp.Builder.ImposterOptions then
        Imp.RenderMatrix(rci, Obj.dep_004CA154, I)
      else
        Imp.Render(ObjPos, LocalCameraPos, Obj.Scaling.dep_00890BF0, I);
    end;
    Inc(dep_008FA6F4, List.Count);
    Inc(dep_008F61FC, List.Count * 2);
    Imp.dep_0055DAF4(rci, List.Count);
  end;
end;

end.
