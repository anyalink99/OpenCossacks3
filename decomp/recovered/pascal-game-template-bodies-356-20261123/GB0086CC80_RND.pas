unit GB0086CC80_RND;
{ OSWGui.TOSWImageGuiControl.InternalRender (VMT slot 48, +C0h): draws the control's image as one
  textured quad in window coordinates (y flipped against the viewport height), tinted with the
  control colour or the material's diffuse colour; a fading control scales its alpha every frame.
  Class layouts: the GLScene-derived OSW classes with the fields their constructors and methods
  use (wave 6 OUT5, wave 8 BOOL); fields named by offset are not identified yet. }
{$A4}
interface
uses Classes, GC0086CC80_RND;
type
  TVector = array[0..3] of Single;
  TColorVector = TVector;
  PMatrix = Pointer;
  TGLSize = record
    cx, cy: Longint;
  end;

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
    property X: Single read FCoords[0];
    property Y: Single read FCoords[1];
    property Z: Single read FCoords[2];
  end;

  TOSWCadenceAbleComponent = class(TComponent);
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent);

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
    property Position: TOSWCoordinates read FPosition;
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
    property CurrentLibMaterial: TOSWLibMaterial read FCurrentLibMaterial;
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
    { slots 47..49 (+BCh..+C4h): empty in TOSWBaseGui (0x869258, 0x86925C, 0x869260) }
    procedure RenderHeader(var rci: TRenderContextInfo); virtual;
    procedure InternalRender(var rci: TRenderContextInfo); virtual;
    procedure RenderFooter(var rci: TRenderContextInfo); virtual;
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

  { OSWGui.TOSWBaseGuiControl (VMT 0x867298, size 0x188): fields from Create 0x869B14 }
  TOSWBaseGuiControl = class(TOSWBaseGui)
  private
    F114: Integer;                        // 114
    FOnMouseDown, FOnMouseUp, FOnMouseMove, FOnKeyDown,
    FOnKeyUp, FOnKeyPress, FOnClick, FOnDblClick: TNotifyEvent; // 118..150
    F158, F15C, F160, F164, F168, F16C: Integer; // 158..16C (not identified)
    FFlags: Byte;                         // 170
    FMouseButtons: Byte;                  // 171
    F174, F178, F17C: string;             // 174..17C
    F180: Integer;                        // 180 (-1)
    F184: Integer;                        // 184
  end;

  { OSWGui.TOSWBaseGuiTextControl (VMT 0x867480, size 0x20C): fields from Create 0x86ACB0 and
    the RTTI managed fields (1BC, 1C0 string, 1C4 WideString) }
  TOSWBaseGuiTextControl = class(TOSWBaseGuiControl)
  private
    F188, F18C, F190, F194, F198: Integer; // 188..198 (not identified)
    F19C: TColorVector;                   // 19C (clrWhite)
    F1AC: TColorVector;                   // 1AC
    F1BC, F1C0: string;                   // 1BC, 1C0
    F1C4: WideString;                     // 1C4
    F1C8: Boolean;                        // 1C8
    F1C9: Boolean;                        // 1C9 (False)
    F1CC, F1DC, F1EC, F1FC: TColorVector; // 1CC..1FC (clrWhite)
  end;

  { OSWGui.TOSWImageGuiControl (VMT 0x867850, size 0x264): fields from Create 0x86BF8C }
  TOSWImageGuiControl = class(TOSWBaseGuiTextControl)
  private
    F20C: Integer;                        // 20C (not identified)
    FMaterial: TOSWMaterial;              // 210
    F214: Byte;                           // 214 (set, [] in Create)
    F218: Integer;                        // 218
    F21C: Boolean;                        // 21C
    F220, F224: Integer;                  // 220, 224 (0, 1)
    F228, F230, F238: TNotifyEvent;       // 228..23C
    FFadeMode: Byte;                      // 240
    FFadeFactor: Single;                  // 244
    FFading: Boolean;                     // 248
    FTexLeft, FTexTop: Integer;           // 24C, 250
    FTexWidth, FTexHeight: Single;        // 254, 258 (1.0)
    FLeft, FTop: Integer;                 // 25C, 260
  public
    procedure InternalRender(var rci: TRenderContextInfo); override;
  end;

procedure dep_004AFCA4(v: Pointer); stdcall;        // glColor4fv
procedure dep_004AFDFC(s, t: Single); stdcall;      // glTexCoord2f
procedure dep_004AFE7C(x, y: Single); stdcall;      // glVertex2f

implementation

procedure dep_004AFCA4(v: Pointer); stdcall; begin end;
procedure dep_004AFDFC(s, t: Single); stdcall; begin end;
procedure dep_004AFE7C(x, y: Single); stdcall; begin end;

procedure TOSWBaseGui.RenderHeader(var rci: TRenderContextInfo); begin end;
procedure TOSWBaseGui.InternalRender(var rci: TRenderContextInfo); begin end;
procedure TOSWBaseGui.RenderFooter(var rci: TRenderContextInfo); begin end;

procedure TOSWImageGuiControl.InternalRender(var rci: TRenderContextInfo);
var
  Fading, Fade: Boolean;
  X, Y: Single;
  Color: TColorVector;
begin
  if FUseColor then
    Color := FColor
  else if FMaterial.CurrentLibMaterial <> nil then
    Color := FMaterial.CurrentLibMaterial.Material.FrontProperties.Diffuse.Color
  else
    Color := FMaterial.FrontProperties.Diffuse.Color;
  Fading := FFading and (FFadeMode <> 2);
  Fade := Fading;
  if Fade or (1 - dep_008F4BD4 > FAlpha) then
  begin
    if Fade then
      FAlpha := FAlpha * FFadeFactor;
    Color[3] := Color[3] * FAlpha;
  end;
  case Fading of
    True: ; { Empty branch (owner rule A1), reconstructed from the native register allocation:
              Fading must stay live past the alpha test, which is what makes the compiler build the
              fade value in ECX, copy it to Fade (mov edx,ecx) and spill rci to [esp]. No other
              measured spelling reproduces this (table in .local/wave13/RENDER/status.md). The
              branch's original contents were probably compiled out (e.g. conditional compilation). }
  end;
  X := Position.X;
  Y := rci.viewPortSize.cy - Position.Y;
  dep_004AFCA4(@Color);
  dep_004AFDFC(FTexLeft, FTexTop);
  dep_004AFE7C(X + FLeft * FScaleX, Y - FTop * FScaleY);
  dep_004AFCA4(@Color);
  dep_004AFDFC(FTexLeft, FTexTop - FTexHeight);
  dep_004AFE7C(X + FLeft * FScaleX, Y - (Height + FTop) * FScaleY);
  dep_004AFCA4(@Color);
  dep_004AFDFC(FTexLeft + FTexWidth, FTexTop - FTexHeight);
  dep_004AFE7C(X + (FLeft + Width) * FScaleX, Y - (Height + FTop) * FScaleY);
  dep_004AFCA4(@Color);
  dep_004AFDFC(FTexLeft + FTexWidth, FTexTop);
  dep_004AFE7C(X + (Width + FLeft) * FScaleX, Y - FTop * FScaleY);
end;

end.
