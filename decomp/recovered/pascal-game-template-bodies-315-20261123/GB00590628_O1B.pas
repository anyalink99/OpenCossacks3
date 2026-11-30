unit GB00590628_O1B;

{ XClouds.TXCloud.DoRender (VMT slot 38 of TOSWBaseSceneObject, the GLScene DoRender port):
  the cloud billboard quad, coloured by the clouds block's colour table and faded out
  towards the block's horizon. }

interface
uses Classes, GC00590628_O1B;
const
  GL_QUADS = 7;
type
  TAffineVector = GC00590628_O1B.TAffineVector;
  TVector = array[0..3] of Single;
  TColorVector = TVector;
  PMatrix = Pointer;
  TGLSize = record
    cx, cy: Longint;
  end;

  THmgPlane = TVector;
  TFrustum = record
    pLeft, pTop, pRight, pBottom, pNear, pFar: THmgPlane;
  end;
  { GLScene TRenderContextClippingInfo }
  TRenderContextClippingInfo = record
    origin: TVector;
    clippingDirection: TVector;
    viewPortRadius: Single;
    farClippingDistance: Single;
    frustum: TFrustum;
  end;

  { OSWRender.TRenderContextInfo, the port of GLScene's render context record; the OSW port adds
    guiRenderIndex ($5C: the OSWGui DoRender 00869330 sets it to 1 and increments it per control)
    and renderPass ($60: the pass a render callback is in, tested for 1..3 by the shadow, horizon
    and space-partition renderers) before GLStates ($64, the state cache object) }
  PRenderContextInfo = ^TRenderContextInfo;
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
    GLStates: TObject;                  // 64
    rcci: TRenderContextClippingInfo;   // 68
    sceneAmbientColor: TColorVector;    // F0
    bufferFaceCull: Boolean;            // 100
    proxySubObject: Boolean;            // 101
    ignoreMaterials: Boolean;           // 102
  end;

  { OSWMisc.TOSWUpdateAbleObject (VMT 0x890110, instance size $18): GLScene TGLUpdateAbleObject;
    the OSW port has one more dword at $0C (its use is not identified: Create 00890780 stores the
    owner at $04, BeginUpdate/EndUpdate count at $08, NotifyChange 008907BC calls the event at $10) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;              // 04
    FUpdating: Integer;               // 08
    F0C: Integer;                     // 0C
    FOnNotifyChange: TNotifyEvent;    // 10
  end;

  { OSWMisc.TOSWCoordinates (GLScene TGLCoordinates) }
  TOSWCoordinates = class(TOSWUpdateAbleObject)
  private
    FStyle: Byte;                     // 18
    FCoords: TVector;                 // 1C
    FPDefaultCoords: PMatrix;         // 2C
  public
    property DirectX: Single read FCoords[0];
    property DirectY: Single read FCoords[1];
    property DirectZ: Single read FCoords[2];
    function dep_00890D28: TAffineVector;   // GetAsAffineVector
    property AsAffineVector: TAffineVector read dep_00890D28;
  end;

  { OSWMisc.TOSWCadenceAbleComponent / TOSWUpdateAbleComponent (VMT 0x8901C0 / 0x890290) }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure dep_00890850; virtual;  // slot 12, DoProgress
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure dep_00890854; virtual;  // slot 13, NotifyChange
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
procedure dep_004CC3A4; virtual;   // slot 14 (+38h)
    procedure dep_004CC3B0; virtual;   // slot 15 (+3Ch)
    procedure dep_004C99A8; virtual;   // slot 16 (+40h)
    procedure dep_004CAB0C; virtual;   // slot 17 (+44h)
    procedure dep_004C99EC; virtual;   // slot 18 (+48h)
    procedure dep_004C9928; virtual;   // slot 19 (+4Ch)
    procedure dep_004CA590; virtual;   // slot 20 (+50h)
    procedure dep_004CA690; virtual;   // slot 21 (+54h)
    procedure dep_004CA6AC; virtual;   // slot 22 (+58h)
    procedure dep_004CA740; virtual;   // slot 23 (+5Ch)
    procedure dep_004CA884; virtual;   // slot 24 (+60h)
    procedure dep_004CA8F4; virtual;   // slot 25 (+64h)
    procedure dep_004CA980; virtual;   // slot 26 (+68h)
    procedure dep_004C9EE4; virtual;   // slot 27 (+6Ch)
    procedure dep_004C9F04; virtual;   // slot 28 (+70h)
    procedure dep_004C9E8C; virtual;   // slot 29 (+74h)
    procedure dep_004C9A64; virtual;   // slot 30 (+78h)
    procedure dep_004CBBA0; virtual;   // slot 31 (+7Ch)
    procedure dep_004CBC20; virtual;   // slot 32 (+80h)
    procedure dep_004CB90C; virtual;   // slot 33 (+84h)
    procedure dep_004C99F0; virtual;   // slot 34 (+88h)
    procedure dep_004C99F4; virtual;   // slot 35 (+8Ch)
    procedure dep_004C9A0C; virtual;   // slot 36 (+90h)
    procedure dep_004CBD30; virtual;   // slot 37 (+94h)
    procedure DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); virtual;   // slot 38 (+98h)
    procedure dep_004CBFB4; virtual;   // slot 39 (+9Ch)
    procedure dep_004CB85C; virtual;   // slot 40 (+A0h)
    procedure dep_004CB948; virtual;   // slot 41 (+A4h)
    procedure dep_004CB8DC; virtual;   // slot 42 (+A8h)
    procedure dep_004CC514; virtual;   // slot 43 (+ACh)
    property Position: TOSWCoordinates read FPosition;
    property Direction: TOSWCoordinates read FDirection;
    property Parent: TOSWBaseSceneObject read FParent;
    property Visible: Boolean read FVisible;
  end;

  { OSWTexture.TOSWMaterial (VMT 0x4E8AC4): GLScene TGLMaterial, its methods in MAP order
    0x4EEE8C..0x4EFAFC (the fields are not used here) }
  TOSWMaterial = class(TOSWUpdateAbleObject)
  public
    procedure dep_004EEE8C;
    procedure dep_004EF0F0(Values: TOSWUpdateAbleObject);   // SetBackProperties
    function dep_004EF108: TOSWUpdateAbleObject;            // GetBackProperties
    procedure dep_004EF128(Values: TOSWUpdateAbleObject);   // SetFrontProperties
    procedure dep_004EF134(const Val: Byte);                // SetBlendingMode
    procedure dep_004EF140(const Val: Byte);                // SetMaterialOptions
    function dep_004EF158: TOSWUpdateAbleObject;            // GetTexture
    procedure dep_004EF184(ATexture: TOSWUpdateAbleObject); // SetTexture
    procedure dep_004EF1B0(const Val: TObject);             // SetTextureLibrary
    function dep_004EF1DC: TObject;                         // GetTextureLibrary
    procedure dep_004EF1F0(const Val: AnsiString);          // SetLibTextureName
    procedure dep_004EF24C(const Val: TObject);             // SetLibTexture
    procedure dep_004EF2A0(const Val: Byte);                // SetFaceCulling
    procedure dep_004EF2AC(const Val: TObject);             // SetMaterialLibrary
    procedure dep_004EF2C0(const Val: AnsiString);          // SetLibMaterialName
    procedure dep_004EF32C(const Val: TObject);             // SetLibMaterial
    function dep_004EF398: TObject;                         // GetTextureEx
    procedure dep_004EF3B8(const Val: TObject);             // SetTextureEx
    function dep_004EF3DC: Boolean;                         // IsStoredTextureEx
    procedure dep_004EF3FC;
    procedure dep_004EF41C;
    function dep_004EF42C: Boolean;                         // IsStoredBackProperties
    procedure dep_004EF438;
    procedure dep_004EF468;
    procedure dep_004EF554;
    procedure dep_004EF7A0;
    procedure dep_004EF810(var rci: TRenderContextInfo);           // Apply
    function dep_004EFAFC(var rci: TRenderContextInfo): Boolean;   // UnApply
  end;

  { OSWScene.TOSWCustomSceneObject (VMT 0x4C6DF8, size 0xA8; GLScene TGLCustomSceneObject) }
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWMaterial;                  // A0
    FHint: string;                            // A4
  public
    property Material: TOSWMaterial read FMaterial;
  end;

  { _Unit255.TXColorTableInterface: the sky colour of the current time of day }
  TXColorTableInterface = class(TComponent)
  public
    function dep_00588CD8: TColorVector;   // the sky colour of the current day time
  end;

  { XClouds.TXCloudsBlock (VMT 0x58FB68), named by its vmtSelfPtr slot (TC0058FB1C) for the checked
    VMT binding of `is`; its published fields up to the colour table }
  TC0058FB1C = class(TOSWBaseSceneObject)
  private
    FActive: Boolean;                         // A0
    FHorizont: Single;                        // A4
    FHeight: Single;                          // A8
    FFogDensity: Single;                      // AC
    FSpeedFactor: Single;                     // B0
    FMaterialLibraryInterface: TObject;       // B4
    FCloudsCollection: TCollection;           // B8
    FAir: TObject;                            // BC
    FDateTimeManager: TObject;                // C0
    FColorTableInterface: TXColorTableInterface; // C4
  public
    property Horizont: Single read FHorizont;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface;
  end;
  TXCloudsBlock = TC0058FB1C;

  { XClouds.TXCloud (VMT 0x58F928, size 0xC4): setters 0x5909D4..0x590A0C }
  TXCloud = class(TOSWCustomSceneObject)
  private
    FActive: Boolean;                         // A8
    FHDispersion: Single;                     // AC
    FBillboardFactor: Single;                 // B0
    FAlphaLerpDistance: Single;               // B4
    FSpeedFactor: Single;                     // B8
    FWidth: Single;                           // BC
    FHeight: Single;                          // C0
  public
    procedure DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); override;
  end;

function dep_004A2A60(const V1, V2: TAffineVector): TAffineVector;    // VectorCrossProduct
function dep_004A368C(const V: TAffineVector; Factor: Single): TAffineVector; // VectorScale
function dep_004A2338(const V1, V2: TAffineVector): TAffineVector;    // VectorAdd
function dep_004A2504(const V1, V2: TAffineVector): TAffineVector;    // VectorSubtract
function dep_004A225C(X, Y, Z, W: Single): TVector;                   // VectorMake
function dep_004A6E64(const AValue, AMin, AMax: Single): Single;      // ClampValue
procedure dep_004AFCA4(v: Pointer); stdcall;                          // glColor4fv
procedure dep_004AFC6C(mode: Cardinal); stdcall;                      // glBegin
procedure dep_004AFDFC(s, t: Single); stdcall;                        // glTexCoord2f
procedure dep_004AFE9C(v: Pointer); stdcall;                          // glVertex3fv
procedure dep_004AFCD4; stdcall;                                      // glEnd

implementation

function dep_004A2A60(const V1, V2: TAffineVector): TAffineVector; begin end;
function dep_004A368C(const V: TAffineVector; Factor: Single): TAffineVector; begin end;
function dep_004A2338(const V1, V2: TAffineVector): TAffineVector; begin end;
function dep_004A2504(const V1, V2: TAffineVector): TAffineVector; begin end;
function dep_004A225C(X, Y, Z, W: Single): TVector; begin end;
function dep_004A6E64(const AValue, AMin, AMax: Single): Single; begin Result := AValue; end;
procedure dep_004AFCA4(v: Pointer); stdcall; begin end;
procedure dep_004AFC6C(mode: Cardinal); stdcall; begin end;
procedure dep_004AFDFC(s, t: Single); stdcall; begin end;
procedure dep_004AFE9C(v: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TOSWMaterial.dep_004EEE8C; begin end;
procedure TOSWMaterial.dep_004EF0F0(Values: TOSWUpdateAbleObject); begin end;
function TOSWMaterial.dep_004EF108: TOSWUpdateAbleObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF128(Values: TOSWUpdateAbleObject); begin end;
procedure TOSWMaterial.dep_004EF134(const Val: Byte); begin end;
procedure TOSWMaterial.dep_004EF140(const Val: Byte); begin end;
function TOSWMaterial.dep_004EF158: TOSWUpdateAbleObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF184(ATexture: TOSWUpdateAbleObject); begin end;
procedure TOSWMaterial.dep_004EF1B0(const Val: TObject); begin end;
function TOSWMaterial.dep_004EF1DC: TObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF1F0(const Val: AnsiString); begin end;
procedure TOSWMaterial.dep_004EF24C(const Val: TObject); begin end;
procedure TOSWMaterial.dep_004EF2A0(const Val: Byte); begin end;
procedure TOSWMaterial.dep_004EF2AC(const Val: TObject); begin end;
procedure TOSWMaterial.dep_004EF2C0(const Val: AnsiString); begin end;
procedure TOSWMaterial.dep_004EF32C(const Val: TObject); begin end;
function TOSWMaterial.dep_004EF398: TObject; begin Result := nil; end;
procedure TOSWMaterial.dep_004EF3B8(const Val: TObject); begin end;
function TOSWMaterial.dep_004EF3DC: Boolean; begin Result := False; end;
procedure TOSWMaterial.dep_004EF3FC; begin end;
procedure TOSWMaterial.dep_004EF41C; begin end;
function TOSWMaterial.dep_004EF42C: Boolean; begin Result := False; end;
procedure TOSWMaterial.dep_004EF438; begin end;
procedure TOSWMaterial.dep_004EF468; begin end;
procedure TOSWMaterial.dep_004EF554; begin end;
procedure TOSWMaterial.dep_004EF7A0; begin end;
procedure TOSWMaterial.dep_004EF810(var rci: TRenderContextInfo); begin end;
function TOSWMaterial.dep_004EFAFC(var rci: TRenderContextInfo): Boolean; begin Result := False; end;
function TXColorTableInterface.dep_00588CD8: TColorVector; begin end;
function TOSWCoordinates.dep_00890D28: TAffineVector; begin end;
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;

{ Draws the cloud as one quad of Width x Height around its position, spanned by
  Direction x Y and Direction x (Direction x Y); the colour comes from the block's colour
  table and fades out between AlphaLerpDistance and the block's horizon. }
procedure TXCloud.DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean);
var
  Color: TColorVector;
  Up, Right: TAffineVector;
  P1, P2, P3, P4: TAffineVector;
begin
  if not Visible then Exit;
  Right := dep_004A2A60(Direction.AsAffineVector, dep_008F4A68);
  Up := dep_004A2A60(Direction.AsAffineVector, Right);
  Right := dep_004A368C(Right, FWidth / 2);
  Up := dep_004A368C(Up, FHeight / 2);
  P1 := dep_004A2338(Position.AsAffineVector, Right);
  P1 := dep_004A2338(P1, Up);
  P2 := dep_004A2338(Position.AsAffineVector, Right);
  P2 := dep_004A2504(P2, Up);
  P3 := dep_004A2504(Position.AsAffineVector, Right);
  P3 := dep_004A2504(P3, Up);
  P4 := dep_004A2504(Position.AsAffineVector, Right);
  P4 := dep_004A2338(P4, Up);
  Color := dep_004A225C(1, 1, 1, 1);
  if Parent is TXCloudsBlock then
    if TXCloudsBlock(Parent).ColorTableInterface <> nil then
      Color := TXCloudsBlock(Parent).ColorTableInterface.dep_00588CD8;
  if Parent is TXCloudsBlock then
    if Sqrt(Sqr(Position.DirectX) + Sqr(Position.DirectZ)) > FAlphaLerpDistance then
      Color[3] := dep_004A6E64(1 - (Sqrt(Sqr(Position.DirectX) + Sqr(Position.DirectZ)) - FAlphaLerpDistance) /
        (TXCloudsBlock(Parent).Horizont - FAlphaLerpDistance), 0, 1) - 0.1;
  if renderSelf and not rci.ignoreMaterials then
  begin
    Material.dep_004EF810(rci);
    dep_004AFCA4(@Color);
    repeat
      dep_004AFC6C(GL_QUADS);
      dep_004AFDFC(0, 0);
      dep_004AFE9C(@P1);
      dep_004AFDFC(1, 0);
      dep_004AFE9C(@P2);
      dep_004AFDFC(1, 1);
      dep_004AFE9C(@P3);
      dep_004AFDFC(0, 1);
      dep_004AFE9C(@P4);
      dep_004AFCD4;
    until not Material.dep_004EFAFC(rci);
  end;
end;

end.
