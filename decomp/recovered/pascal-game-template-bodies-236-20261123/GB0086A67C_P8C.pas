unit GB0086A67C_P8C;
{ SYM TC0086724C.MouseDown }
{ KEEPCLASS TC0086724C }
{$A4}
interface
uses Classes;
type
  TMouseButton = (mbLeft, mbRight, mbMiddle);   // Controls.TMouseButton
  TMouseButtons = set of TMouseButton;
  TGuiControlFlags = set of 0..7;
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TColorVector = TVector;
  PMatrix = Pointer;
  TGLSize = record
    cx, cy: Longint;
  end;

  PRenderContextInfo = ^TRenderContextInfo;
  { OSWRender.TRenderContextInfo, the port of GLScene's render context record }
  TRenderContextInfo = record
    scene: TObject;                   // 00
    buffer: TObject;                  // 04
    cameraPosition: TVector;          // 08
    cameraDirection, cameraUp: TVector; // 18, 28
    modelViewMatrix: PMatrix;         // 38
    viewPortSize: TGLSize;            // 3C
    renderDPI: Integer;               // 44
    materialLibrary: TObject;         // 48
    lightmapLibrary: TObject;         // 4C
    fogDisabledCounter: Integer;      // 50
    lightingDisabledCounter: Integer; // 54
    drawState: Byte;                  // 58
    objectsSorting: Byte;             // 59
    visibilityCulling: Byte;          // 5A
    F5C, F60: Integer;                // 5C, 60 (not identified)
    GLStates: TObject;                // 64
    rcciOrigin, rcciClippingDirection: TVector; // 68, 78
    rcciViewPortRadius, rcciFarClippingDistance: Single; // 88, 8C
    rcciFrustum: array[0..5] of TVector; // 90
    sceneAmbientColor: TColorVector;  // F0
    bufferFaceCull: Boolean;          // 100
    proxySubObject: Boolean;          // 101
    ignoreMaterials: Boolean;         // 102
  end;

  { OSWMisc.TOSWUpdateAbleObject (VMT 0x890110, size 0x18) }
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
    FGLBehaviours: TObject;           // 88
    FGLObjectEffects: TObject;        // 8C
    FOnPicked: TNotifyEvent;          // 90
    F98, F9C: Integer;                // 98, 9C (not identified)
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
    procedure dep_004CBF58; virtual;   // slot 38 (+98h)
    procedure dep_004CBFB4; virtual;   // slot 39 (+9Ch)
    procedure dep_004CB85C; virtual;   // slot 40 (+A0h)
    procedure dep_004CB948; virtual;   // slot 41 (+A4h)
    procedure dep_004CB8DC; virtual;   // slot 42 (+A8h)
    procedure dep_004CC514; virtual;   // slot 43 (+ACh)
    function dep_004C9D90: Integer;                                // GetCount
    function dep_004C9D70(Index: Integer): TOSWBaseSceneObject;    // GetChildren
    property Count: Integer read dep_004C9D90;
    property Children[Index: Integer]: TOSWBaseSceneObject read dep_004C9D70; default;
    property Position: TOSWCoordinates read FPosition;
    property Direction: TOSWCoordinates read FDirection;
    property Parent: TOSWBaseSceneObject read FParent;
    property Visible: Boolean read FVisible;
  end;

  { OSWTexture.TOSWColor / TOSWFaceProperties (GLScene TGLColor / TGLFaceProperties) }
  TOSWColor = class(TOSWUpdateAbleObject)
  private
    FColor: TColorVector;             // 18
  public
    property Color: TColorVector read FColor;
  end;
  TOSWFaceProperties = class(TOSWUpdateAbleObject)
  private
    FAmbient: TOSWColor;              // 18
    FDiffuse: TOSWColor;              // 1C
    FEmission: TOSWColor;             // 20
    FSpecular: TOSWColor;             // 24
  public
    property Diffuse: TOSWColor read FDiffuse;
  end;
  TOSWLibMaterial = class;

  { OSWTexture.TOSWMaterial (VMT 0x4E8AC4, size 0x4C): fields from Create 0x4EED98 }
  TOSWMaterial = class(TOSWUpdateAbleObject)
  private
    FFrontProperties: TOSWFaceProperties; // 18
    FBackProperties: TOSWFaceProperties;  // 1C
    FBlendingMode: Byte;                  // 20
    FTexture: TObject;                    // 24
    FLibTextureName: AnsiString;          // 28
    F2C, F30, F34, F38: TObject;          // 2C..38
    FLibMaterialName: AnsiString;         // 3C
    FMaterialOptions: Byte;               // 40
    FFaceCulling: Byte;                   // 41
    FCurrentLibMaterial: TOSWLibMaterial; // 44
    F48: Boolean;                         // 48
    F49: Boolean;                         // 49
  public
    property FrontProperties: TOSWFaceProperties read FFrontProperties;
  end;

  { OSWTexture.TOSWLibMaterial (GLScene TGLLibMaterial) }
  TOSWLibMaterial = class(TCollectionItem)
  private
    FUserList: TList;                     // 0C
    FName: string;                        // 10
    FNameHashKey: Integer;                // 14
    FMaterial: TOSWMaterial;              // 18
  public
    property Material: TOSWMaterial read FMaterial;
  end;

  { OSWGui.TOSWBaseGui (VMT 0x867120, size 0x114): fields from Create 0x868038 }
  TOSWBaseGui = class(TOSWBaseSceneObject)
  private
    FWidth: Integer;                      // A0
    FHeight: Integer;                     // A4
    FA8, FAC, FB0, FB4, FB8, FBC, FC0: Integer; // A8..C0 (B0 cleared by Create; B8/BC absolute left/top)
    FC4, FC5, FC6: Boolean;               // C4..C6 (True, True, False in Create)
    FC8, FCC, FD0: Integer;               // C8..D0 (not identified)
    FD4: Byte;                            // D4
    FAlpha: Single;                       // D8 (1.0)
    FDC: Single;                          // DC (1.0)
    FUseColor: Boolean;                   // E0
    FColor: TColorVector;                 // E4 (clrWhite)
    FScaleX, FScaleY: Single;             // F4, F8 (1.0)
    FFC: string;                          // FC
    F100, F101: Boolean;                  // 100, 101
    F104, F108, F10C, F110: Integer;      // 104..110 (not identified)
  public
procedure dep_008687C0; virtual;   // slot 44 (+B0h)
    procedure dep_008687C8; virtual;   // slot 45 (+B4h)
    procedure dep_008691C0; virtual;   // slot 46 (+B8h)
    procedure dep_00869258; virtual;   // slot 47 (+BCh)
    procedure dep_0086925C; virtual;   // slot 48 (+C0h)
    procedure dep_00869260; virtual;   // slot 49 (+C4h)
    procedure dep_00869254; virtual;   // slot 50 (+C8h)
    procedure dep_008688B8; virtual;   // slot 51 (+CCh)
    procedure dep_00868D54; virtual;   // slot 52 (+D0h)
    procedure dep_008689D0; virtual;   // slot 53 (+D4h)
    procedure dep_00868E68; virtual;   // slot 54 (+D8h)
    procedure dep_00868580; virtual;   // slot 55 (+DCh)
    procedure dep_00868674; virtual;   // slot 56 (+E0h)
    procedure dep_00869ACC; virtual;   // slot 57 (+E4h)
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

  { OSWGui.TOSWBaseGuiControl (VMT 0x867298, size 0x188): fields from Create 0x869B14; the class is
    named by its VMT-76 slot (TC0086724C) for the checked VMT binding of `is` }
  TC0086724C = class;
  TOSWBaseGuiControl = TC0086724C;
  TC0086724C = class(TOSWBaseGui)
  private
    F114: Integer;                        // 114
    FOnMouseDown, FOnMouseUp, FOnMouseMove, FOnKeyDown,
    FOnKeyUp, FOnKeyPress, FOnClick, FOnDblClick: TNotifyEvent; // 118..150
    F158, F15C, F160, F164, F168, F16C: Integer; // 158..16C (not identified)
    FFlags: TGuiControlFlags;             // 170
    FMouseButtons: TMouseButtons;         // 171
    F174, F178, F17C: string;             // 174..17C
    F180: Integer;                        // 180 (-1)
    F184: Integer;                        // 184
  public
    procedure dep_00869F38(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); virtual;   // slot 58, DoMouseDown
    procedure dep_0086A018; virtual;   // slot 59 (+ECh)
    procedure dep_00869FE8; virtual;   // slot 60 (+F0h)
    procedure dep_00869F6C(Shift: TShiftState; X, Y: Integer); virtual;   // slot 61
    procedure dep_00869FBC(Shift: TShiftState; X, Y: Integer); virtual;   // slot 62
    procedure dep_00869EF0; virtual;   // slot 63 (+FCh)
    procedure dep_00869EA0; virtual;   // slot 64 (+100h)
    procedure dep_00869EC8; virtual;   // slot 65 (+104h)
    procedure dep_00869F10; virtual;   // slot 66 (+108h)
    procedure dep_0086A124; virtual;   // slot 67 (+10Ch)
    procedure dep_0086A18C; virtual;   // slot 68 (+110h)
    procedure dep_0086A1AC; virtual;   // slot 69 (+114h)
    procedure dep_00869E9C; virtual;   // slot 70 (+118h)
    function MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean; virtual;   // slot 71
    procedure dep_0086AA7C; virtual;   // slot 72 (+120h)
    procedure dep_0086A8DC; virtual;   // slot 73 (+124h)
    procedure dep_0086A0AC; virtual;   // slot 74 (+128h)
    procedure dep_0086A07C; virtual;   // slot 75 (+12Ch)
    procedure dep_0086A04C; virtual;   // slot 76 (+130h)
    procedure dep_0086A0D0; virtual;   // slot 77 (+134h)
    function dep_0086A5B4(X, Y: Integer): Boolean;   // HitTest
    procedure dep_0086A1D8(Value: Boolean);          // SetFocused
  end;

var
  { OSWGui globals: the control holding the mouse capture / focus and the drag offsets }
  dep_0090527C: TOSWBaseGuiControl;   // captured control
  dep_00905280: TOSWBaseGuiControl;   // focused control
  dep_009052A0, dep_009052A4: Integer; // drag offset
  dep_009052A8: Boolean;              // dragging

implementation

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
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
function TOSWBaseSceneObject.dep_004C9D90: Integer; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004C9D70(Index: Integer): TOSWBaseSceneObject; begin Result := nil; end;

procedure TOSWBaseGui.dep_008687C0; begin end;
procedure TOSWBaseGui.dep_008687C8; begin end;
procedure TOSWBaseGui.dep_008691C0; begin end;
procedure TOSWBaseGui.dep_00869258; begin end;
procedure TOSWBaseGui.dep_0086925C; begin end;
procedure TOSWBaseGui.dep_00869260; begin end;
procedure TOSWBaseGui.dep_00869254; begin end;
procedure TOSWBaseGui.dep_008688B8; begin end;
procedure TOSWBaseGui.dep_00868D54; begin end;
procedure TOSWBaseGui.dep_008689D0; begin end;
procedure TOSWBaseGui.dep_00868E68; begin end;
procedure TOSWBaseGui.dep_00868580; begin end;
procedure TOSWBaseGui.dep_00868674; begin end;
procedure TOSWBaseGui.dep_00869ACC; begin end;
procedure TOSWBaseGuiControl.dep_00869F38(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); begin end;
procedure TOSWBaseGuiControl.dep_0086A018; begin end;
procedure TOSWBaseGuiControl.dep_00869FE8; begin end;
procedure TOSWBaseGuiControl.dep_00869F6C(Shift: TShiftState; X, Y: Integer); begin end;
procedure TOSWBaseGuiControl.dep_00869FBC(Shift: TShiftState; X, Y: Integer); begin end;
procedure TOSWBaseGuiControl.dep_00869EF0; begin end;
procedure TOSWBaseGuiControl.dep_00869EA0; begin end;
procedure TOSWBaseGuiControl.dep_00869EC8; begin end;
procedure TOSWBaseGuiControl.dep_00869F10; begin end;
procedure TOSWBaseGuiControl.dep_0086A124; begin end;
procedure TOSWBaseGuiControl.dep_0086A18C; begin end;
procedure TOSWBaseGuiControl.dep_0086A1AC; begin end;
procedure TOSWBaseGuiControl.dep_00869E9C; begin end;
procedure TOSWBaseGuiControl.dep_0086AA7C; begin end;
procedure TOSWBaseGuiControl.dep_0086A8DC; begin end;
procedure TOSWBaseGuiControl.dep_0086A0AC; begin end;
procedure TOSWBaseGuiControl.dep_0086A07C; begin end;
procedure TOSWBaseGuiControl.dep_0086A04C; begin end;
procedure TOSWBaseGuiControl.dep_0086A0D0; begin end;
function TOSWBaseGuiControl.dep_0086A5B4(X, Y: Integer): Boolean; begin Result := False; end;
procedure TOSWBaseGuiControl.dep_0086A1D8(Value: Boolean); begin end;


{ Mouse button pressed over the control: children first (topmost last), then the control
  itself when the button is enabled for it and the point hits it; starts a drag or passes the
  press to DoMouseDown. }
function TOSWBaseGuiControl.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer): Boolean;
var
  Buttons: TShiftState;
  I: Integer;
begin
  Result := Visible;
  if not Result then Exit;
  Buttons := Shift - [ssShift, ssAlt, ssCtrl, ssDouble];
  case Button of
    mbLeft: Buttons := Buttons - [ssLeft];
    mbRight: Buttons := Buttons - [ssRight];
    mbMiddle: Buttons := Buttons - [ssMiddle];
  end;
  if (dep_0090527C <> nil) and (Buttons <> []) then Exit;
  for I := Count - 1 downto 0 do
    if Children[I] is TOSWBaseGuiControl then
      if TOSWBaseGuiControl(Children[I]).MouseDown(Sender, Button, Shift, X, Y) then Exit;
  if Button in FMouseButtons then
  begin
    if Button = mbLeft then
      Result := [0, 3] * FFlags <> []
    else
      Result := 0 in FFlags;
    Result := Result and dep_0086A5B4(X, Y);
  end
  else
    Result := False;
  if Result then
  begin
    if (Self <> dep_00905280) and (dep_00905280 <> nil) then
      dep_00905280.dep_0086A1D8(False);
    if 2 in FFlags then
      dep_0086A1D8(True);
    dep_009052A8 := (Button = mbLeft) and (3 in FFlags);
    if dep_009052A8 then
    begin
      if (dep_0090527C <> nil) and (Self <> dep_0090527C) then
        dep_0090527C.dep_00869FBC(Shift, X, Y);
      dep_0090527C := Self;
      dep_009052A0 := X - FB8;
      dep_009052A4 := Y - FBC;
      dep_009052A8 := True;
    end
    else
    begin
      if Self <> dep_0090527C then
        dep_00869F6C(Shift, X, Y);
      dep_00869F38(Shift, Button, X, Y);
    end;
  end
  else
  begin
    dep_009052A8 := False;
    if Self = dep_0090527C then
      dep_00869FBC(Shift, X, Y);
  end;
end;

end.
