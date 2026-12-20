unit XMiniMap;
{$I oc3.inc}

{ The mini map of the native unit XMiniMap: TXMiniMap (VMT 0x7715EC area, parent OSWObjects.TOSWSprite, size $250)
  and its primitive TXPrimitive (VMT 0x771640, size $48). Layout and published properties from the RTTI of the game
  binary; bodies from this repository's decomp/ recovery, checked against the disassembly of
  decomp/game-g/cossacks.exe. Field comments give native 32-bit offsets. Fields are public: XBehaviours,
  XDScriptGui and XHorizonRender read them directly. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWOpenGL, OSWMisc, OSWContext, OSWTexture, OSWScene, OSWObjects,
  OSWPersistentClasses, OSWVectorLists, OSWGui, XMMPrimitives;

type
  { A mini map marker (VMT 0x771640, size $48). }
  TXPrimitive = class(TObject)
  public
    Visible: Boolean;                            { 04 }
    Member1097: TOSWBaseSceneObject;             { 08 owner scene object }
    Color: TVector;                              { 0C }
    X: Single;                                   { 1C }
    Y: Single;                                   { 20 }
    Member0073: Single;                          { 24 rotation cosine }
    Member0074: Single;                          { 28 rotation sine }
    Scale: Single;                               { 2C }
    Member0033: Single;                          { 30 blink interval }
    Member0032: Single;                          { 34 blink timer }
    PrimitiveIndex: Integer;                     { 38 index into the primitive collection }
    Tag: Integer;                                { 3C }
    Member0031: Integer;                         { 40 blink count }
    ListIndex: Integer;                          { 44 index in TXMiniMap.FPrimitiveList }
    constructor Create;                                                         { 0x7763F8 }
    procedure Sub_00776464(AX, AY: Single);                                     { position }
    procedure Sub_00776478(ACos, ASin: Single);                                 { rotation }
    procedure Sub_0077648C(ACount: Integer; AInterval: Single);                 { start blinking }
    procedure Sub_007764B8;                                                     { stop blinking }
    procedure Sub_007764C8(DeltaTime: Single);                                  { blink progress }
    function Sub_007764FC: Boolean;                                             { is blinking }
  end;

  TXMiniMapQuad = array[0..3] of TAffineVector;

  TXMiniMap = class(TOSWSprite)
  public
    FField17C: Integer;                          { 17C no access in the unit }
    FRenderTree: TObject;                        { 180 TXRenderTree }
    FPBuffer: TOSWMemoryViewer;                  { 184 }
    FCamera: TOSWCamera;                         { 188 }
    FTargetObject: TOSWBaseSceneObject;          { 18C }
    FChanged: Boolean;                           { 190 }
    FTextureWidth: Integer;                      { 194 }
    FTextureHeight: Integer;                     { 198 }
    FViewQuad: TXMiniMapQuad;                    { 19C camera frustum on the ground (written by XRenderer) }
    FViewQuad2: TXMiniMapQuad;                   { 1CC }
    FFrustumVisible: Boolean;                    { 1FC }
    FFrustumLineStyle: TOSWLineBase;             { 200 }
    FMapWidth: Integer;                          { 204 }
    FMapHeight: Integer;                         { 208 }
    FVAlign: TOSWVAlign;                         { 20C }
    FHAlign: TOSWHAlign;                         { 20D }
    FZoom: Single;                               { 210 }
    FCentralX: Single;                           { 214 }
    FCentralY: Single;                           { 218 }
    FPrimitives: TXMMPrimitiveCollection;        { 21C }
    FPrimitiveList: TPersistentObjectList;       { 220 TXPrimitive (nil = free slot) }
    FFreeIndices: TIntegerList;                  { 224 free slots of FPrimitiveList }
    FFBOHandle: TOSWFBOHandle;                   { 228 }
    FFBOEnable: Boolean;                         { 22C }
    FCustomMaterial: TOSWMaterial;               { 230 }
    FUseCustomMaterial: Boolean;                 { 234 }
    FHiddenObjects: TPersistentObjectList;       { 238 objects hidden while the map renders }
    FExcludePlayers: TStrings;                   { 23C }
    FIncludePlayers: TStrings;                   { 240 }
    FFOWLines: TTexPointList;                    { 244 fog of war quads }
    FDeltaTime: Double;                          { 248 }
    procedure Sub_00771B14(Sender: TObject; Target: Cardinal);                  { texture prepare-image hook }
    procedure Sub_00771BE0;                                                     { hook the FBO image upload }
    procedure Sub_00771C0C;                                                     { unhook }
    function GetFBOEnable: Boolean;                                             { 0x771C38 }
    procedure SetFBOEnable(Value: Boolean);                                     { 0x771C54 }
    procedure Sub_00771C84;                                                     { apply the texture size }
    procedure SetTargetObject(Value: TOSWBaseSceneObject);                      { 0x771CDC }
    function GetTargetObject: TOSWBaseSceneObject;                              { 0x771CE4 }
    procedure SetCamera(Value: TOSWCamera);                                     { 0x771CEC }
    procedure Sub_00771CFC(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer;
      var ViewPortRadius: Single);                                              { orthogonal projection }
    procedure Sub_00771E0C(ATexture: TOSWTexture; ABuffer: TOSWSceneBuffer; ABaseObject: TOSWBaseSceneObject;
      ALighting, AFog: Boolean);                                                { render to a texture (copy) }
    procedure Sub_0077275C(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; ABuffer: TOSWSceneBuffer;
      ABaseObject: TOSWBaseSceneObject; ALighting, AFog: Boolean);              { render to a texture (FBO) }
    procedure Sub_007730CC(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; ABuffer: TOSWSceneBuffer;
      ABaseObject: TOSWBaseSceneObject; ALighting, AFog: Boolean);              { render through a scene buffer }
    procedure Sub_00773848;                                                     { refresh the map texture }
    procedure Sub_00773FB0(ACamera: TOSWCamera);                                { set the camera of the map }
    procedure Sub_00773FD0(const FileName: AnsiString);                         { save the map as bitmap }
    procedure SetTextureWidth(Value: Integer);                                  { 0x774020 }
    procedure SetTextureHeight(Value: Integer);                                 { 0x77402C }
    constructor Create(AOwner: TComponent); override;                          { 0x774038 }
    destructor Destroy; override;                                               { 0x774388 }
    function Sub_00774478: Integer;                                             { free primitive slot }
    procedure Sub_007744C0(Index: Integer);                                     { release a slot }
    function Sub_007744CC(const AName: AnsiString): TXPrimitive;                { add a primitive }
    procedure Sub_00774594;                                                     { remove all primitives }
    function Sub_007745B0(Index: Integer): TXPrimitive;                         { primitive by index }
    function Sub_007745D0: Integer;                                             { primitive slot count }
    procedure Sub_007745DC(P: TXPrimitive);                                     { remove a primitive }
    procedure Sub_00774644(Index: Integer);                                     { remove by index }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;      { 0x774678 DoProgress }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x774798 DoRender }
    procedure Sub_00774CEC(var rci: TRenderContextInfo);                        { render the overlays }
    procedure Sub_00774DE8(var rci: TRenderContextInfo);                        { fog of war }
    procedure Sub_00775428(var rci: TRenderContextInfo);                        { primitives }
    procedure Sub_00775800(var rci: TRenderContextInfo);                        { camera frustum }
    procedure SetFrustumLineStyle(Value: TOSWLineBase);                         { 0x775968 }
    procedure Sub_00775974(const FileName: AnsiString);                         { load the definition file }
    procedure Sub_007759D4(Stream: TStream);                                    { load the definition }
    procedure Sub_00775CB0(const FileName: AnsiString);                         { load the custom material }
    procedure Sub_00775D28(const FileName: AnsiString);                         { custom material texture }
    function GetAlignX: Single;                                                 { 0x775F00 }
    function GetAlignY: Single;                                                 { 0x775FA0 }
    function Sub_00776040(AX: Integer): Single;                                 { screen x -> map x }
    function Sub_00776118(AY: Integer): Single;                                 { screen y -> map z }
    procedure SetRenderTree(Value: TObject);                                    { 0x7761F0 }
    procedure Sub_0077621C;                                                     { hide filtered players' objects }
    procedure Sub_007763B4;                                                     { show them again }
    function GetPBOEnable: Boolean;                                             { 0x7763F0 }
  published
    property TargetObject: TOSWBaseSceneObject read GetTargetObject write SetTargetObject;
    property Camera: TOSWCamera read FCamera write SetCamera;
    property PBuffer: TOSWMemoryViewer read FPBuffer;
    property Changed: Boolean read FChanged write FChanged;
    property TextureWidth: Integer read FTextureWidth write SetTextureWidth;
    property TextureHeight: Integer read FTextureHeight write SetTextureHeight;
    property FrustumVisible: Boolean read FFrustumVisible write FFrustumVisible;
    property FrustumLineStyle: TOSWLineBase read FFrustumLineStyle write SetFrustumLineStyle;
    property MapWidth: Integer read FMapWidth write FMapWidth;
    property MapHeight: Integer read FMapHeight write FMapHeight;
    property VAlign: TOSWVAlign read FVAlign write FVAlign;
    property HAlign: TOSWHAlign read FHAlign write FHAlign;
    property AlignX: Single read GetAlignX;
    property AlignY: Single read GetAlignY;
    property Zoom: Single read FZoom write FZoom;
    property CentralX: Single read FCentralX write FCentralX;
    property CentralY: Single read FCentralY write FCentralY;
    property MMPrimitives: TXMMPrimitiveCollection read FPrimitives;
    property RenderTree: TObject read FRenderTree write SetRenderTree;
    property FBOEnable: Boolean read GetFBOEnable write SetFBOEnable;
    property PBOEnable: Boolean read GetPBOEnable;
    property CustomMaterial: TOSWMaterial read FCustomMaterial;
    property UseCustomMaterial: Boolean read FUseCustomMaterial write FUseCustomMaterial;
    property ExcludePlayers: TStrings read FExcludePlayers;
    property IncludePlayers: TStrings read FIncludePlayers;
  end;

{ Native-address aliases of the property accessors. }
function Sub_007763F0: Boolean;

implementation

uses
  Math, Graphics, OSWXOpenGL, OSWCrossPlatform, OSWState, OSWGraphics, OSWApplicationFileIO, OSWSerializer, DDS,
  XRenderer, XTerrain, XHeightField, XSpacePartition, XHorizonRender, XShadowMap, XColorTable, XFOWRender,
  XProject, XPlayer, XGameObject;

type
  { The native routines index the shared 32-bit view quads of the height field and the space partition. }
  PXMiniMapQuad = ^TXMiniMapQuad;

{ PORT: TXRenderTree.FEnvironment is a TXEnvironment (not ported yet, XMiniMap.needs.json); its colour table is the
  field at +$A8 of the native object. }
function EnvironmentColorTable(Env: TObject): TXColorTableInterface;
begin
  Result := TXColorTableInterface(PPointer(PtrUInt(Env) + $A8)^);   // PORT: 32-bit native offset
end;

{ PORT: TXTerrain.FE0 is the TXWaterManager (not ported yet, XMiniMap.needs.json); the routines set the Boolean
  at +$170 of the object at +$10 of the water manager. }
procedure SetWaterFlag(Terrain: TXTerrain);
begin
  PBoolean(PtrUInt(PPointer(PtrUInt(Terrain.FE0) + $10)^) + $170)^ := True;   // PORT: 32-bit native offsets
end;

function RenderTreeOf(M: TXMiniMap): TXRenderTree; inline;
begin
  Result := TXRenderTree(M.FRenderTree);
end;

{ ---------------------------------------------------------------- TXPrimitive }

constructor TXPrimitive.Create;
begin
  Scale := 1;
  PrimitiveIndex := -1;
  Visible := True;
  Color[0] := 1;
  Color[1] := 1;
  Color[2] := 1;
  Color[3] := 1;
  X := 0;
  Y := 0;
  Member0073 := 1;
  Member0074 := 0;
  ListIndex := -1;
end;

procedure TXPrimitive.Sub_00776464(AX, AY: Single);
begin
  X := AX;
  Y := AY;
end;

procedure TXPrimitive.Sub_00776478(ACos, ASin: Single);
begin
  Member0073 := ACos;
  Member0074 := ASin;
end;

procedure TXPrimitive.Sub_0077648C(ACount: Integer; AInterval: Single);
begin
  if Member0033 <= 0 then
  begin
    Member0033 := AInterval;
    Member0031 := ACount;
    Member0032 := 0;
  end;
end;

procedure TXPrimitive.Sub_007764B8;
begin
  Member0033 := -1;
  Member0031 := 0;
end;

procedure TXPrimitive.Sub_007764C8(DeltaTime: Single);
begin
  if not Sub_007764FC then Exit;
  Member0032 := Member0032 + DeltaTime;
  if Member0032 <= Member0033 then Exit;
  Member0032 := 0;
  Dec(Member0031);
end;

function TXPrimitive.Sub_007764FC: Boolean;
begin
  Result := (Member0031 > 0) and (Member0033 > 0);
end;

{ ---------------------------------------------------------------- TXMiniMap }

procedure TXMiniMap.Sub_00771B14(Sender: TObject; Target: Cardinal);
var
  Tex: TOSWTexture;
  Fmt: Integer;
begin
  if not GL_EXT_framebuffer_object then
  begin
    FFBOEnable := False;
    Sub_00771C0C;
    FChanged := True;
    TOSWTexture(Sender).Sub_004ED38C(Target);
  end
  else
  begin
    Tex := TOSWTexture(Sender);
    Fmt := Tex.Sub_004ED28C;
    glTexImage2D(Target, 0, Fmt, Tex.FImage.GetWidth, Tex.FImage.GetHeight, 0, $1908, $1401, nil);
    if Tex.Sub_004ED284 then
      glGenerateMipmapEXT(Target);
    FFBOHandle.Sub_004C0710;
    FFBOHandle.Sub_004C18C0(Target, Tex.Sub_004ED14C, Tex.FImage.GetWidth, Tex.FImage.GetHeight,
      FFBOHandle.DepthBuffer, False);
  end;
end;

procedure TXMiniMap.Sub_00771BE0;
begin
  Material.Texture.Compression := tcNone;
  Material.Texture.FOnPrepareImage := Sub_00771B14;
end;

procedure TXMiniMap.Sub_00771C0C;
begin
  Material.Texture.Compression := tcHighSpeed;
  TMethod(Material.Texture.FOnPrepareImage).Code := nil;   { the native routine clears only the code pointer }
end;

function TXMiniMap.GetFBOEnable: Boolean;
begin
  Result := FFBOEnable and GL_EXT_framebuffer_object;
end;

procedure TXMiniMap.SetFBOEnable(Value: Boolean);
begin
  if Value <> FFBOEnable then
  begin
    FFBOEnable := Value;
    if Value then
      Sub_00771BE0
    else
      Sub_00771C0C;
    FChanged := True;
  end;
end;

procedure TXMiniMap.Sub_00771C84;
var
  Img: TOSWBlankImage;
  V: TOSWMemoryViewer;
begin
  Img := TOSWBlankImage(Material.Texture.FImage);
  Img.SetWidth(FTextureWidth);
  Img.SetHeight(FTextureHeight);
  V := FPBuffer;
  V.Width := FTextureWidth;
  V.Height := FTextureHeight;
  FChanged := True;
end;

procedure TXMiniMap.SetTargetObject(Value: TOSWBaseSceneObject);
begin
  FTargetObject := Value;
end;

function TXMiniMap.GetTargetObject: TOSWBaseSceneObject;
begin
  Result := FTargetObject;
end;

procedure TXMiniMap.SetCamera(Value: TOSWCamera);
begin
  FCamera := Value;
  FChanged := False;
end;

procedure TXMiniMap.Sub_00771CFC(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer;
  var ViewPortRadius: Single);
var
  W: Integer;
  K, Z: Single;
  C: TOSWCamera;
begin
  W := Sub_004A6D18(FMapWidth, FMapHeight);
  K := 0.2;
  C := FCamera;
  C.FNearPlane := C.FFocalLength * 2.0 * DPI / (Sub_004A6D18(Width, Height) * Extended(25.4)) * C.FNearPlaneBias;
  Z := C.FNearPlane + C.FDepthOfView;
  glOrtho(-W / 2.0 + K, W / 2.0 - K, -W / 2.0 + K, W / 2.0 - K, C.FNearPlane, Z);
  ViewPortRadius := 0;
end;

procedure TXMiniMap.Sub_00771E0C(ATexture: TOSWTexture; ABuffer: TOSWSceneBuffer; ABaseObject: TOSWBaseSceneObject;
  ALighting, AFog: Boolean);
var
  RT: TXRenderTree;
  HasTerrain: Boolean;
  OldWidth, OldHeight: Integer;
  OldBackground: TColor;
  OldAmbient: TVector;
  OldOptions: TContextOptions;
  OldCulling, OldLighting, OldFog: Boolean;
  OldShadeModel: TOSWShadeModel;
  OldStyle: TOSWCameraStyle;
  OldNear: Single;
  OldShadowed, OldShader, OldHorizon, OldStretch, OldGroupViewer: Boolean;
  OldHDR: TXHDRType;
  OldColorMode: THeightFieldColorMode;
  Quad, OldQuad: TXMiniMapQuad;
  HF: TXHeightField;
begin
  if (FCamera = nil) or (ATexture = nil) or (FPBuffer = nil) then Exit;
  RT := RenderTreeOf(Self);
  HasTerrain := (RT <> nil) and (RT.FTerrain <> nil);
  OldWidth := FPBuffer.Width;
  OldHeight := FPBuffer.Height;
  if ABuffer <> nil then
  begin
    with FPBuffer.Buffer do
    begin
      OldBackground := FBackgroundColor;
      OldAmbient := FAmbientColor.Color;
      OldOptions := FContextOptions;
      OldCulling := FFaceCulling;
      OldLighting := FLighting;
      OldShadeModel := FShadeModel;
      OldFog := FFogEnable;
    end;
    FPBuffer.Buffer.SetBackgroundColor(ABuffer.FBackgroundColor);
    FPBuffer.Buffer.FAmbientColor.Sub_004E9A90(ABuffer.FAmbientColor.Color);
    FPBuffer.Buffer.SetContextOptions(ABuffer.FContextOptions);
    FPBuffer.Buffer.SetFaceCulling(ABuffer.FFaceCulling);
    FPBuffer.Buffer.SetLighting(ALighting);
    FPBuffer.Buffer.SetShadeModel(ABuffer.FShadeModel);
    FPBuffer.Buffer.SetFogEnable(AFog);
  end;
  FPBuffer.Width := ATexture.FImage.GetWidth;
  FPBuffer.Height := ATexture.FImage.GetHeight;
  OldStyle := FCamera.FCameraStyle;
  OldNear := FCamera.FNearPlane;
  FCamera.SetCameraStyle(csCustom);
  FCamera.FOnCustomPerspective := Sub_00771CFC;
  SetWaterFlag(RT.FTerrain);
  FPBuffer.Buffer.FDrawState := TDrawState(2);
  FPBuffer.Camera := FCamera;
  FCamera.Sub_004C99F0;
  FCamera.SetNearPlaneBias(0.1);
  FCamera.SetFocalLength(Max(ATexture.FImage.GetWidth, ATexture.FImage.GetHeight) / 128 * 50);
  FCamera.SetDepthOfView(Max(FMapWidth, FMapHeight) shl 2);
  FCamera.FPosition.Sub_00890D34(0, 0);
  FCamera.FPosition.Sub_00890D34(1, Max(FMapWidth, FMapHeight) * 3 - 10);
  FCamera.FPosition.Sub_00890D34(2, 0);
  FCamera.FDirection.Sub_00890C10(0, -1, 0);
  FCamera.FUp.Sub_00890C10(0, 0, -1);
  if HasTerrain then
  begin
    HF := RT.FTerrain.FCC;
    Move(HF.FViewQuad, OldQuad, SizeOf(TXMiniMapQuad));
    Sub_004A2188(Quad[0], -HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[1], HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[2], HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Sub_004A2188(Quad[3], -HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Move(Quad, HF.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(Quad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    OldShadowed := RT.FShadowMap.Shadowed;
    OldHDR := RT.FHDRType;
    OldShader := RT.FShadowMap.FLightShader.FEnabled;
    OldHorizon := RT.FHorizonRender.FEnabled;
    OldStretch := RT.FStretchBrush.FVisible;
    OldGroupViewer := RT.FGroupDataViewer.FVisible;
    OldColorMode := RT.FTerrain.FCC.FColorMode;
    RT.FHorizonRender.FEnabled := False;
    RT.SetHDRType(0);
    RT.FShadowMap.FLightShader.dep_004EB804(False);
    RT.FShadowMap.FEnabled := False;
    RT.FStretchBrush.SetVisible(False);
    RT.FGroupDataViewer.SetVisible(False);
    RT.FTerrain.FCC.Sub_00818690(THeightFieldColorMode(0));
  end;
  Sub_0077621C;
  RT.FSpacePartition.SetVisible(False);
  try
    if ABaseObject <> nil then
      FPBuffer.Sub_00403490(ABaseObject)
    else
      FPBuffer.Sub_00403490(GetTargetObject);
  except
    if (ABaseObject <> nil) and (ABaseObject.FScene <> nil) then
      ABaseObject.FScene.Sub_004CFF0C
    else if (GetTargetObject <> nil) and (GetTargetObject.FScene <> nil) then
      GetTargetObject.FScene.Sub_004CFF0C
    else if FScene <> nil then
      FScene.Sub_004CFF0C;
  end;
  RT.FSpacePartition.SetVisible(True);
  Sub_007763B4;
  FPBuffer.Sub_004D2AA4(ATexture);
  FCamera.FOnCustomPerspective := nil;
  FCamera.SetCameraStyle(OldStyle);
  FCamera.FNearPlane := OldNear;
  FCamera.Sub_004C99F4;
  if HasTerrain then
  begin
    Move(OldQuad, RT.FTerrain.FCC.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(OldQuad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    RT.FHorizonRender.FEnabled := OldHorizon;
    RT.FShadowMap.FEnabled := OldShadowed;
    RT.SetHDRType(OldHDR);
    RT.FShadowMap.FLightShader.dep_004EB804(OldShader);
    RT.FStretchBrush.SetVisible(OldStretch);
    RT.FGroupDataViewer.SetVisible(OldGroupViewer);
    RT.FTerrain.FCC.Sub_00818690(OldColorMode);
  end;
  FPBuffer.Width := OldWidth;
  FPBuffer.Height := OldHeight;
  if ABuffer <> nil then
  begin
    FPBuffer.Buffer.SetBackgroundColor(OldBackground);
    FPBuffer.Buffer.FAmbientColor.Sub_004E9A90(OldAmbient);
    FPBuffer.Buffer.SetContextOptions(OldOptions);
    FPBuffer.Buffer.SetFaceCulling(OldCulling);
    FPBuffer.Buffer.SetLighting(OldLighting);
    FPBuffer.Buffer.SetShadeModel(OldShadeModel);
    FPBuffer.Buffer.SetFogEnable(OldFog);
  end;
end;

procedure TXMiniMap.Sub_0077275C(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; ABuffer: TOSWSceneBuffer;
  ABaseObject: TOSWBaseSceneObject; ALighting, AFog: Boolean);
var
  RT: TXRenderTree;
  HasTerrain: Boolean;
  OldBackground: TColor;
  OldAmbient: TVector;
  OldOptions: TContextOptions;
  OldCulling, OldLighting, OldFog: Boolean;
  OldShadeModel: TOSWShadeModel;
  OldStyle: TOSWCameraStyle;
  OldNear: Single;
  OldShadowed, OldShader, OldHorizon, OldStretch, OldGroupViewer: Boolean;
  OldHDR: TXHDRType;
  OldColorMode: THeightFieldColorMode;
  Quad, OldQuad: TXMiniMapQuad;
  HF: TXHeightField;
begin
  if not GetPBOEnable then
  begin
    try
      ATexture.Sub_004ED22C;
      AFBO.Sub_004C0710;
      Sub_007730CC(ATexture, AFBO, ABuffer, ABaseObject, ALighting, AFog);
    except
    end;
    try
      if ABuffer <> nil then
        ABuffer.Sub_008907BC(ABuffer);
    except
    end;
    Exit;
  end;
  if (FCamera = nil) or (ATexture = nil) or (FPBuffer = nil) then Exit;
  RT := RenderTreeOf(Self);
  HasTerrain := (RT <> nil) and (RT.FTerrain <> nil);
  if ABuffer <> nil then
  begin
    with FPBuffer.Buffer do
    begin
      OldBackground := FBackgroundColor;
      OldAmbient := FAmbientColor.Color;
      OldOptions := FContextOptions;
      OldCulling := FFaceCulling;
      OldLighting := FLighting;
      OldShadeModel := FShadeModel;
      OldFog := FFogEnable;
    end;
    FPBuffer.Buffer.SetBackgroundColor(ABuffer.FBackgroundColor);
    FPBuffer.Buffer.FAmbientColor.Sub_004E9A90(ABuffer.FAmbientColor.Color);
    FPBuffer.Buffer.SetContextOptions(ABuffer.FContextOptions);
    FPBuffer.Buffer.SetFaceCulling(ABuffer.FFaceCulling);
    FPBuffer.Buffer.SetLighting(ALighting);
    FPBuffer.Buffer.SetShadeModel(ABuffer.FShadeModel);
    FPBuffer.Buffer.SetFogEnable(AFog);
  end;
  OldStyle := FCamera.FCameraStyle;
  OldNear := FCamera.FNearPlane;
  FCamera.SetCameraStyle(csCustom);
  FCamera.FOnCustomPerspective := Sub_00771CFC;
  SetWaterFlag(RT.FTerrain);
  FPBuffer.Buffer.FDrawState := TDrawState(2);
  FPBuffer.Camera := FCamera;
  FCamera.Sub_004C99F0;
  FCamera.SetNearPlaneBias(0.1);
  FCamera.SetFocalLength(Max(ATexture.FImage.GetWidth, ATexture.FImage.GetHeight) / 128 * 50);
  FCamera.SetDepthOfView(Max(FMapWidth, FMapHeight) * 4);
  FCamera.FPosition.Sub_00890D34(0, 0);
  FCamera.FPosition.Sub_00890D34(1, Max(FMapWidth, FMapHeight) * 3 - 10);
  FCamera.FPosition.Sub_00890D34(2, 0);
  FCamera.FDirection.Sub_00890C10(0, -1, 0);
  FCamera.FUp.Sub_00890C10(0, 0, -1);
  if HasTerrain then
  begin
    HF := RT.FTerrain.FCC;
    Move(HF.FViewQuad, OldQuad, SizeOf(TXMiniMapQuad));
    Sub_004A2188(Quad[0], -HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[1], HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[2], HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Sub_004A2188(Quad[3], -HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Move(Quad, HF.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(Quad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    OldShadowed := RT.FShadowMap.Shadowed;
    OldHDR := RT.FHDRType;
    OldShader := RT.FShadowMap.FLightShader.FEnabled;
    OldHorizon := RT.FHorizonRender.FEnabled;
    OldStretch := RT.FStretchBrush.FVisible;
    OldGroupViewer := RT.FGroupDataViewer.FVisible;
    OldColorMode := RT.FTerrain.FCC.FColorMode;
    RT.FHorizonRender.FEnabled := False;
    RT.SetHDRType(0);
    RT.FShadowMap.FLightShader.dep_004EB804(False);
    RT.FShadowMap.FEnabled := False;
    RT.FStretchBrush.SetVisible(False);
    RT.FGroupDataViewer.SetVisible(False);
    RT.FTerrain.FCC.Sub_00818690(THeightFieldColorMode(0));
  end;
  Sub_0077621C;
  RT.FSpacePartition.SetVisible(False);
  try
    if ABaseObject <> nil then
      FPBuffer.Sub_004D2CBC(ATexture, AFBO, ABaseObject)
    else
      FPBuffer.Sub_004D2CBC(ATexture, AFBO, GetTargetObject);
  except
    if (ABaseObject <> nil) and (ABaseObject.FScene <> nil) then
      ABaseObject.FScene.Sub_004CFF0C
    else if (GetTargetObject <> nil) and (GetTargetObject.FScene <> nil) then
      GetTargetObject.FScene.Sub_004CFF0C
    else if FScene <> nil then
      FScene.Sub_004CFF0C;
  end;
  RT.FSpacePartition.SetVisible(True);
  Sub_007763B4;
  FCamera.FOnCustomPerspective := nil;
  FCamera.SetCameraStyle(OldStyle);
  FCamera.FNearPlane := OldNear;
  FCamera.Sub_004C99F4;
  if HasTerrain then
  begin
    Move(OldQuad, RT.FTerrain.FCC.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(OldQuad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    RT.FHorizonRender.FEnabled := OldHorizon;
    RT.FShadowMap.FEnabled := OldShadowed;
    RT.SetHDRType(OldHDR);
    RT.FShadowMap.FLightShader.dep_004EB804(OldShader);
    RT.FStretchBrush.SetVisible(OldStretch);
    RT.FGroupDataViewer.SetVisible(OldGroupViewer);
    RT.FTerrain.FCC.Sub_00818690(OldColorMode);
  end;
  if ABuffer <> nil then
  begin
    FPBuffer.Buffer.SetBackgroundColor(OldBackground);
    FPBuffer.Buffer.FAmbientColor.Sub_004E9A90(OldAmbient);
    FPBuffer.Buffer.SetContextOptions(OldOptions);
    FPBuffer.Buffer.SetFaceCulling(OldCulling);
    FPBuffer.Buffer.SetLighting(OldLighting);
    FPBuffer.Buffer.SetShadeModel(OldShadeModel);
    FPBuffer.Buffer.SetFogEnable(OldFog);
  end;
end;

procedure TXMiniMap.Sub_007730CC(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; ABuffer: TOSWSceneBuffer;
  ABaseObject: TOSWBaseSceneObject; ALighting, AFog: Boolean);
var
  RT: TXRenderTree;
  HasTerrain: Boolean;
  OldLighting, OldFog: Boolean;
  OldBufferCamera: TOSWCamera;
  OldStyle: TOSWCameraStyle;
  OldNear: Single;
  OldDrawState: TDrawState;
  OldShadowed, OldShader, OldHorizon, OldStretch, OldGroupViewer: Boolean;
  OldHDR: TXHDRType;
  OldColorMode: THeightFieldColorMode;
  Quad, OldQuad: TXMiniMapQuad;
  HF: TXHeightField;
begin
  if (FCamera = nil) or (ATexture = nil) or (AFBO = nil) or (ABuffer = nil) then Exit;
  RT := RenderTreeOf(Self);
  HasTerrain := (RT <> nil) and (RT.FTerrain <> nil);
  OldLighting := ABuffer.FLighting;
  OldFog := ABuffer.FFogEnable;
  OldBufferCamera := ABuffer.FCamera;
  OldStyle := FCamera.FCameraStyle;
  OldNear := FCamera.FNearPlane;
  OldDrawState := ABuffer.FDrawState;
  ABuffer.SetLighting(ALighting);
  ABuffer.SetFogEnable(AFog);
  FCamera.SetCameraStyle(csCustom);
  FCamera.FOnCustomPerspective := Sub_00771CFC;
  SetWaterFlag(RT.FTerrain);
  ABuffer.FDrawState := TDrawState(2);
  ABuffer.Sub_004D2768(FCamera);
  FCamera.Sub_004C99F0;
  FCamera.SetNearPlaneBias(0.1);
  FCamera.SetFocalLength(Max(ATexture.FImage.GetWidth, ATexture.FImage.GetHeight) / 128 * 50);
  FCamera.SetDepthOfView(Max(FMapWidth, FMapHeight) shl 2);
  FCamera.FPosition.Sub_00890D34(0, 0);
  FCamera.FPosition.Sub_00890D34(1, Max(FMapWidth, FMapHeight) * 3 - 10);
  FCamera.FPosition.Sub_00890D34(2, 0);
  FCamera.FDirection.Sub_00890C10(0, -1, 0);
  FCamera.FUp.Sub_00890C10(0, 0, -1);
  if HasTerrain then
  begin
    HF := RT.FTerrain.FCC;
    Move(HF.FViewQuad, OldQuad, SizeOf(TXMiniMapQuad));
    Sub_004A2188(Quad[0], -HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[1], HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[2], HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Sub_004A2188(Quad[3], -HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Move(Quad, HF.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(Quad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    OldShadowed := RT.FShadowMap.Shadowed;
    OldHDR := RT.FHDRType;
    OldShader := RT.FShadowMap.FLightShader.FEnabled;
    OldHorizon := RT.FHorizonRender.FEnabled;
    OldStretch := RT.FStretchBrush.FVisible;
    OldGroupViewer := RT.FGroupDataViewer.FVisible;
    OldColorMode := RT.FTerrain.FCC.FColorMode;
    RT.FHorizonRender.FEnabled := False;
    RT.SetHDRType(0);
    RT.FShadowMap.FLightShader.dep_004EB804(False);
    RT.FShadowMap.FEnabled := False;
    RT.FStretchBrush.SetVisible(False);
    RT.FGroupDataViewer.SetVisible(False);
    RT.FTerrain.FCC.Sub_00818690(THeightFieldColorMode(0));
  end;
  Sub_0077621C;
  RT.FSpacePartition.SetVisible(False);
  try
    if ABaseObject <> nil then
      ABuffer.Sub_004D224C(ATexture, AFBO, ABaseObject)
    else
      ABuffer.Sub_004D224C(ATexture, AFBO, GetTargetObject);
  except
    if (ABaseObject <> nil) and (ABaseObject.FScene <> nil) then
      ABaseObject.FScene.Sub_004CFF0C
    else if (GetTargetObject <> nil) and (GetTargetObject.FScene <> nil) then
      GetTargetObject.FScene.Sub_004CFF0C
    else if FScene <> nil then
      FScene.Sub_004CFF0C;
  end;
  RT.FSpacePartition.SetVisible(True);
  Sub_007763B4;
  FCamera.FOnCustomPerspective := nil;
  FCamera.SetCameraStyle(OldStyle);
  FCamera.FNearPlane := OldNear;
  FCamera.Sub_004C99F4;
  if HasTerrain then
  begin
    Move(OldQuad, RT.FTerrain.FCC.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(OldQuad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    RT.FHorizonRender.FEnabled := OldHorizon;
    RT.FShadowMap.FEnabled := OldShadowed;
    RT.SetHDRType(OldHDR);
    RT.FShadowMap.FLightShader.dep_004EB804(OldShader);
    RT.FStretchBrush.SetVisible(OldStretch);
    RT.FGroupDataViewer.SetVisible(OldGroupViewer);
    RT.FTerrain.FCC.Sub_00818690(OldColorMode);
  end;
  ABuffer.SetLighting(OldLighting);
  ABuffer.SetFogEnable(OldFog);
  ABuffer.SetLighting(OldLighting);          { the native routine restores both twice }
  ABuffer.SetFogEnable(OldFog);
  ABuffer.Sub_004D2768(OldBufferCamera);
  FCamera.SetCameraStyle(OldStyle);
  FCamera.FNearPlane := OldNear;
  ABuffer.FDrawState := OldDrawState;
end;

procedure TXMiniMap.Sub_00773848;
var
  RT: TXRenderTree;
  HasTerrain: Boolean;
  OldBackground: TColor;
  OldShadowed, OldShader, OldHorizon, OldStretch, OldGroupViewer: Boolean;
  OldHDR: TXHDRType;
  Quad, OldQuad: TXMiniMapQuad;
  HF: TXHeightField;
begin
  if (FScene = nil) or (FScene.FCurrentBuffer = nil) then Exit;
  if not GetPBOEnable then
  begin
    try
      Material.Texture.Sub_004ED22C;
      FFBOHandle.Sub_004C0710;
      Sub_007730CC(Material.Texture, FFBOHandle, FScene.FCurrentBuffer, GetTargetObject, True, False);
    except
    end;
    try
      FScene.FCurrentBuffer.Sub_008907BC(FScene.FCurrentBuffer);
    except
    end;
    FChanged := True;
    Exit;
  end;
  if (FCamera = nil) or (FPBuffer = nil) then Exit;
  RT := RenderTreeOf(Self);
  HasTerrain := (RT <> nil) and (RT.FTerrain <> nil);
  FPBuffer.Camera := FCamera;
  FCamera.Sub_004C99F0;
  FCamera.SetNearPlaneBias(0.1);
  FCamera.SetFocalLength(Max(FTextureWidth, FTextureHeight) / 128 * 50);
  FCamera.SetDepthOfView(Max(FMapWidth, FMapHeight) shl 2);
  FCamera.FPosition.Sub_00890D34(0, 0);
  FCamera.FPosition.Sub_00890D34(1, Max(FMapWidth, FMapHeight) * 3);
  FCamera.FPosition.Sub_00890D34(2, 0);
  FCamera.FDirection.Sub_00890C10(0, -1, 0);
  FCamera.FUp.Sub_00890C10(0, 0, -1);
  FPBuffer.Buffer.FAmbientColor.FColor := EnvironmentColorTable(RT.FEnvironment).Sub_00588988;
  if HasTerrain then
  begin
    HF := RT.FTerrain.FCC;
    Move(HF.FViewQuad, OldQuad, SizeOf(TXMiniMapQuad));
    Sub_004A2188(Quad[0], -HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[1], HF.FData.FWidth div 2, 0, -HF.FData.FHeight div 2);
    Sub_004A2188(Quad[2], HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Sub_004A2188(Quad[3], -HF.FData.FWidth div 2, 0, HF.FData.FHeight div 2);
    Move(Quad, HF.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(Quad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    OldShadowed := RT.FShadowMap.Shadowed;
    OldHDR := RT.FHDRType;
    OldShader := RT.FShadowMap.FLightShader.FEnabled;
    OldHorizon := RT.FHorizonRender.FEnabled;
    OldStretch := RT.FStretchBrush.FVisible;
    OldGroupViewer := RT.FGroupDataViewer.FVisible;
    RT.FHorizonRender.FEnabled := False;
    RT.SetHDRType(0);
    RT.FShadowMap.FLightShader.dep_004EB804(False);
    RT.FShadowMap.FEnabled := False;
    RT.FStretchBrush.SetVisible(False);
    RT.FGroupDataViewer.SetVisible(False);
    OldBackground := FPBuffer.Buffer.FBackgroundColor;
    FPBuffer.Buffer.SetBackgroundColor(Sub_008912AC($26, $26, $26));
  end;
  SetWaterFlag(RT.FTerrain);
  FPBuffer.Buffer.FDrawState := TDrawState(2);
  Sub_0077621C;
  try
    if not GetFBOEnable or ((Ord(Sub_004B004C) = 2) and (Sub_004B016C <= $D4)) then
    begin
      Sub_00771C0C;
      FPBuffer.Sub_00403490(GetTargetObject);
      FPBuffer.Sub_004D2AA4(Material.Texture);
    end
    else
    begin
      Sub_00771BE0;
      FPBuffer.Sub_004D2CBC(Material.Texture, FFBOHandle, GetTargetObject);
    end;
  except
    if (GetTargetObject <> nil) and (GetTargetObject.FScene <> nil) then
      GetTargetObject.FScene.Sub_004CFF0C
    else if FScene <> nil then
      FScene.Sub_004CFF0C;
  end;
  Sub_007763B4;
  FCamera.Sub_004C99F4;
  if HasTerrain then
  begin
    Move(OldQuad, RT.FTerrain.FCC.FViewQuad, SizeOf(TXMiniMapQuad));
    Move(OldQuad, RT.FSpacePartition.FViewQuad, SizeOf(TXMiniMapQuad));
    RT.FHorizonRender.FEnabled := OldHorizon;
    RT.FShadowMap.FEnabled := OldShadowed;
    RT.SetHDRType(OldHDR);
    RT.FShadowMap.FLightShader.dep_004EB804(OldShader);
    RT.FStretchBrush.SetVisible(OldStretch);
    RT.FGroupDataViewer.SetVisible(OldGroupViewer);
    FPBuffer.Buffer.SetBackgroundColor(OldBackground);
  end;
  FChanged := True;
end;

procedure TXMiniMap.Sub_00773FB0(ACamera: TOSWCamera);
begin
  SetCamera(ACamera);
  FPBuffer.Camera := FCamera;
end;

procedure TXMiniMap.Sub_00773FD0(const FileName: AnsiString);
var
  Img: TOSWTextureImage;
  Bmp: Graphics.TBitmap;
begin
  Img := Material.Texture.FImage;
  Bmp := Img.GetBitmap32(Img.NativeTextureTarget).Sub_004C25FC(nil);
  Bmp.SaveToFile(FileName);
  Bmp.Destroy;
end;

procedure TXMiniMap.SetTextureWidth(Value: Integer);
begin
  FTextureWidth := Value;
  Sub_00771C84;
end;

procedure TXMiniMap.SetTextureHeight(Value: Integer);
begin
  FTextureHeight := Value;
  Sub_00771C84;
end;

constructor TXMiniMap.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRenderTree := nil;
  FObjectStyle := FObjectStyle + [TOSWObjectStyle(0), TOSWObjectStyle(3)];
  Width := 256;
  Height := 256;
  FPBuffer := TOSWMemoryViewer.Create(Self);
  FPBuffer.Buffer.FAmbientColor.Sub_004E9A90(clrWhite);
  FPBuffer.Buffer.SetFogEnable(False);
  FPBuffer.Buffer.SetShadeModel(smSmooth);
  Material.Texture.TextureFormat := tfRGB;
  Material.Texture.Disabled := False;
  Material.Texture.ImageClassName := 'TOSWBlankImage';
  TOSWBlankImage(Material.Texture.FImage).SetWidth(FPBuffer.Width);
  TOSWBlankImage(Material.Texture.FImage).SetHeight(FPBuffer.Height);
  Material.MaterialOptions := [moIgnoreFog, moNoLighting];
  Material.FaceCulling := fcNoCull;
  Material.Texture.MinFilter := miLinear;
  Material.Texture.MagFilter := maLinear;
  SetTextureWidth(256);
  SetTextureHeight(256);
  FUseCustomMaterial := False;
  FCustomMaterial := TOSWMaterial.Create(Self);
  FCustomMaterial.MaterialOptions := [moIgnoreFog, moNoLighting];
  FCustomMaterial.FaceCulling := fcNoCull;
  FCustomMaterial.Texture.MinFilter := miLinear;
  FCustomMaterial.Texture.MagFilter := maLinear;
  FCustomMaterial.Texture.Disabled := False;
  SetVisible(False);
  FChanged := False;
  FFrustumVisible := True;
  FFrustumLineStyle := TOSWLineBase.Create(Self);
  FVAlign := TOSWVAlign(1);
  FHAlign := TOSWHAlign(0);
  FPosition.Sub_00890D34(0, 0);
  FPosition.Sub_00890D34(1, 0);
  FZoom := 1.0;
  FCentralX := 0.5;
  FCentralY := 0.5;
  FPrimitives := TXMMPrimitiveCollection.Create;
  FPrimitiveList := TPersistentObjectList.Create;
  FPrimitiveList.OwnsItems := False;
  FPrimitiveList.Sub_0089E0C8($8000);
  FPrimitiveList.GrowthDelta := $1000;
  FFreeIndices := TIntegerList.Create;
  FFreeIndices.FClearReleasesMemory := False;
  FFreeIndices.SetCapacity($8000);
  FFreeIndices.FGrowthDelta := $1000;
  FFBOHandle := TOSWFBOHandle.Create;
  FFBOEnable := True;
  Sub_00771BE0;
  FHiddenObjects := TPersistentObjectList.Create;
  FHiddenObjects.OwnsItems := False;
  FExcludePlayers := TStringList.Create;
  FIncludePlayers := TStringList.Create;
end;

destructor TXMiniMap.Destroy;
var
  Old: Boolean;
begin
  FFrustumLineStyle.Free;
  Material.Texture.Sub_004ED22C;
  if Ord(Sub_004B004C) = 1 then
  begin
    G008F4D00 := False;
    Old := Sub_004BFA54;
    Sub_004BFA5C(True);
  end;
  FFBOHandle.Free;
  FPBuffer.Free;
  if Ord(Sub_004B004C) = 1 then
  begin
    Sub_004BFA5C(Old);
    G008F4D00 := True;
  end;
  FPrimitives.Free;
  FPrimitiveList.Sub_0089E1B4;
  FFreeIndices.Free;
  FCustomMaterial.Destroy;
  FHiddenObjects.Free;
  FExcludePlayers.Free;
  FIncludePlayers.Free;
  FFOWLines.Free;
  inherited Destroy;
end;

function TXMiniMap.Sub_00774478: Integer;
begin
  if FFreeIndices.FCount > 0 then
  begin
    Result := FFreeIndices.Sub_004AA688;
    if (Result >= 0) and (Result < FPrimitiveList.Count) and (FPrimitiveList.List^[Result] = nil) then Exit;
    Result := FPrimitiveList.Count;
    Exit;
  end;
  Result := FPrimitiveList.Count;
end;

procedure TXMiniMap.Sub_007744C0(Index: Integer);
begin
  FFreeIndices.Sub_004AA680(Index);
end;

function TXMiniMap.Sub_007744CC(const AName: AnsiString): TXPrimitive;
var
  Item: TXMMPrimitiveItem;
  I: Integer;
begin
  Result := nil;
  Item := FPrimitives.Sub_005A1F74(AName);
  if Item <> nil then
  begin
    Result := TXPrimitive.Create;
    Result.PrimitiveIndex := Item.Index;
    I := Sub_00774478;
    if (I >= 0) and (I < FPrimitiveList.Count) and (FPrimitiveList.List^[I] = nil) then
    begin
      FPrimitiveList.List^[I] := Result;
      Result.ListIndex := I;
    end
    else
    begin
      FPrimitiveList.Sub_0089DD90(Result);
      Result.ListIndex := FPrimitiveList.Count - 1;
    end;
  end;
end;

procedure TXMiniMap.Sub_00774594;
begin
  FPrimitiveList.Clean;
  FFreeIndices.Sub_004A96C4;
end;

function TXMiniMap.Sub_007745B0(Index: Integer): TXPrimitive;
begin
  if (Index >= 0) and (Index < FPrimitiveList.Count) then
    Result := TXPrimitive(FPrimitiveList.List^[Index])
  else
    Result := nil;
end;

function TXMiniMap.Sub_007745D0: Integer;
begin
  Result := FPrimitiveList.Count;
end;

procedure TXMiniMap.Sub_007745DC(P: TXPrimitive);
var
  J: Integer;
begin
  if P = nil then Exit;
  if (P.ListIndex >= 0) and (P.ListIndex < FPrimitiveList.Count) and (FPrimitiveList.List^[P.ListIndex] = P) then
    Sub_00774644(P.ListIndex)
  else
  begin
    J := FPrimitiveList.Sub_0089DF38(P);
    if (J >= 0) and (J < FPrimitiveList.Count) then
      Sub_00774644(J)
    else
      P.Free;
  end;
end;

procedure TXMiniMap.Sub_00774644(Index: Integer);
var
  O: TObject;
begin
  if (Index >= 0) and (Index < FPrimitiveList.Count) then
  begin
    O := FPrimitiveList.List^[Index];
    FPrimitiveList.List^[Index] := nil;
    Sub_007744C0(Index);
    O.Free;
  end;
end;

procedure TXMiniMap.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  inherited Sub_00890850(ProgressTime);
  FDeltaTime := ProgressTime.deltaTime;
  if GetFBOEnable or GetPBOEnable then
  begin
    if FRenderTree <> nil then
      RenderTreeOf(Self).FHorizonRender.Sub_00778268;
    if not FChanged then
    begin
      if (Ord(Sub_004B004C) = 1) and (FPBuffer <> nil) then
        try
          FPBuffer.Free;
          FPBuffer := TOSWMemoryViewer.Create(Self);
          FPBuffer.Buffer.FAmbientColor.Sub_004E9A90(clrWhite);
          FPBuffer.Buffer.SetFogEnable(False);
          FPBuffer.Buffer.SetShadeModel(smSmooth);
        except
        end;
      Sub_00773848;
    end;
  end;
end;

procedure TXMiniMap.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Mat: TOSWMaterial;
  OldDepthTest, OldDepthWrite: Boolean;
  S, U, V, X0, Y0, X1, Y1: Single;
  N: Integer;
  P: TVector;
begin
  if FUseCustomMaterial then Mat := FCustomMaterial else Mat := Material;
  if rci.ignoreMaterials then Exit;
  if not Mat.Texture.Sub_004ED140 and not FUseCustomMaterial then Exit;
  OldDepthTest := stDepthTest in rci.GLStates.States;
  OldDepthWrite := rci.GLStates.DepthWriteMask;
  rci.GLStates.Sub_0088EFE8(stDepthTest);
  rci.GLStates.Sub_0088FAF8(False);
  Mat.Sub_004EF810(rci);
  repeat
    if AlphaChannel <> 1.0 then
      rci.GLStates.Sub_0088F6E0($404, AlphaChannel);
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@FScene.FCurrentBuffer.FBaseProjectionMatrix);
    if rci.renderDPI = 96 then S := 1.0 else S := rci.renderDPI / 96.0;
    glScalef(2.0 / rci.viewPortSize.cx, 2.0 / rci.viewPortSize.cy, 1.0);
    glTranslatef(GetAlignX * S - rci.viewPortSize.cx * 0.5, rci.viewPortSize.cy * 0.5 - GetAlignY * S,
      FPosition.Z);
    if Rotation <> 0 then
      glRotatef(Rotation, 0, 0, 1.0);
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    X0 := -Width * 0.5 * S;
    X1 := Width * S + X0;
    Y0 := Height * 0.5 * S;
    Y1 := Y0 - Height * S;
    N := Sub_004A6D18(FMapWidth, FMapHeight);
    P := FScene.FCurrentGLCamera.Sub_004CA428;
    U := (P[0] + FMapWidth div 2) / FMapWidth;
    P := FScene.FCurrentGLCamera.Sub_004CA428;
    V := 1.0 - (P[2] + FMapHeight div 2) / FMapHeight;
    if FMapWidth / N * FZoom > 1.0 then
      U := Sub_004A6C14(Sub_004A6BA4(U, FMapWidth * 0.5 / N + 0.5 - 0.5 / FZoom), 0.5 - FMapWidth * 0.5 / N + 0.5 / FZoom)
    else
      U := 0.5;
    if FMapHeight / N * FZoom > 1.0 then
      V := Sub_004A6C14(Sub_004A6BA4(V, FMapHeight * 0.5 / N + 0.5 - 0.5 / FZoom), 0.5 - FMapHeight * 0.5 / N + 0.5 / FZoom)
    else
      V := 0.5;
    FCentralX := U;
    FCentralY := V;
    glBegin(GL_QUADS);
    glNormal3fv(@YVector);
    xglTexCoord2f(U - 0.5 / FZoom, V - 0.5 / FZoom);
    glVertex2f(X0, Y1);
    xglTexCoord2f(U + 0.5 / FZoom, V - 0.5 / FZoom);
    glVertex2f(X1, Y1);
    xglTexCoord2f(U + 0.5 / FZoom, V + 0.5 / FZoom);
    glVertex2f(X1, Y0);
    xglTexCoord2f(U - 0.5 / FZoom, V + 0.5 / FZoom);
    glVertex2f(X0, Y0);
    glEnd;
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
  until not Mat.Sub_004EFAFC(rci);
  Sub_00774CEC(rci);
  rci.GLStates.Sub_0088FAF8(OldDepthWrite);
  rci.GLStates.Sub_0088F0E0(stDepthTest, OldDepthTest);
  if Sub_004C9D90 > 0 then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
end;

procedure TXMiniMap.Sub_00774CEC(var rci: TRenderContextInfo);
begin
  if not rci.ignoreMaterials then
  begin
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@FScene.FCurrentBuffer.FBaseProjectionMatrix);
    glScalef(2 / Width, 2 / Height, 1);
    glViewport(Sub_004A6A5C(FPosition.X), Sub_004A6A5C(-FPosition.Y), Sub_004A6A5C(Width), Sub_004A6A5C(Height));
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    Sub_00775428(rci);
    Sub_00774DE8(rci);
    Sub_00775800(rci);
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
    glViewport(0, 0, rci.viewPortSize.cx, rci.viewPortSize.cy);
  end;
end;

procedure TXMiniMap.Sub_00774DE8(var rci: TRenderContextInfo);
var
  RT: TXRenderTree;
  FOW: TOSWFOWRender;
  G: TLOSData;
  A0, A1, A2, A3, C1, C0, R0, R1, R2, R3, N0, N1, N2, N3: Single;
  S38, S3C, S40, S44, S48, S4C, S50, S54, Q0, Q1, Q2, Q3: Single;
  L68, L6C, L70, L74, L78, L7C, L80, L84, L88, L8C: Single;
  OldFace, OldMode: LongWord;
  B0, B1, B2, B3: Boolean;
  Col: TVector;
  I, J: Integer;
begin
  RT := RenderTreeOf(Self);
  if RT = nil then Exit;
  if not RT.GetFOWEnable then Exit;
  if RT.FFOWRender.FField0426.FCount = 0 then Exit;
  if not RT.FFOWRender.FField0145 then Exit;
  FOW := RT.FFOWRender;
  G := FOW.FField0426;
  if FFOWLines = nil then
  begin
    FFOWLines := TTexPointList.Create;
    FFOWLines.FClearReleasesMemory := False;
    FFOWLines.Sub_004A96A4(False);
  end;
  FFOWLines.Sub_004A96C4;
  L80 := Sub_004A6BA4(Width / FMapWidth, Height / FMapHeight);
  L8C := FZoom * 0.5;
  L84 := (FCentralX - 0.5) * Width * FZoom / L80;
  L88 := (0.5 - FCentralY) * Height * FZoom / L80;
  L70 := -FMapWidth * 0.5;
  L74 := -FMapHeight * 0.5;
  L78 := FMapWidth / G.FWidth;
  L7C := FMapHeight / G.FHeight;
  L68 := Width / G.FWidth * L8C;
  L6C := Height / G.FHeight * L8C;
  C1 := 1;
  C0 := 0;
  R0 := C0 * L68;
  R1 := C1 * L68;
  R2 := -C1 * L6C;
  R3 := C0 * L6C;
  N0 := -R0;
  N1 := -R1;
  N2 := -R2;
  N3 := -R3;
  S38 := R0 + R2;
  S3C := R1 + R3;
  S40 := R2 + N0;
  S44 := R3 + N1;
  S48 := N0 + N2;
  S4C := N1 + N3;
  S50 := R0 + N2;
  S54 := R1 + N3;
  glGetFloatv($B00, @Col);
  B0 := stTexture2D in rci.GLStates.States;
  B1 := stLighting in rci.GLStates.States;
  B2 := stBlend in rci.GLStates.States;
  B3 := stColorMaterial in rci.GLStates.States;
  OldFace := rci.GLStates.ColorMaterialFace;
  OldMode := rci.GLStates.ColorMaterialMode;
  glColor4fv(@FOW.FField0311);
  rci.GLStates.Sub_0088EFE8(stTexture2D);
  rci.GLStates.Sub_0088EFE8(stLighting);
  rci.GLStates.Sub_0088EFE8(stBlend);
  rci.GLStates.Sub_0088FC8C($408, $1602);
  rci.GLStates.Sub_0088EF90(stColorMaterial);
  I := 0;
  while I < G.FCount do
  begin
    J := G.FCells^[I].FRunEnd;
    if G.FCells^[I].FAppliedSight = 0 then
    begin
      Q0 := ((I mod G.FWidth) + 0.5) * L78 + L70;
      Q1 := ((I div G.FWidth) + 0.5) * L7C + L74;
      Q2 := ((J mod G.FWidth) + 0.5) * L78 + L70;
      Q3 := ((J div G.FWidth) + 0.5) * L7C + L74;
      A0 := (Q0 * FZoom - L84) * L80;
      A1 := (-Q1 * FZoom + L88) * L80;
      A2 := (Q2 * FZoom - L84) * L80;
      A3 := (-Q3 * FZoom + L88) * L80;
      FFOWLines.Sub_004AA480(A0 + S38, A1 + S3C);
      FFOWLines.Sub_004AA480(A0 + S40, A1 + S44);
      FFOWLines.Sub_004AA480(A2 + S48, A3 + S4C);
      FFOWLines.Sub_004AA480(A2 + S50, A3 + S54);
    end;
    I := J + 1;
  end;
  if FFOWLines.FCount > 0 then
  begin
    glEnableClientState($8074);
    glVertexPointer(2, $1406, 0, FFOWLines.FList);
    if GL_EXT_compiled_vertex_array then
      glLockArraysEXT(0, FFOWLines.FCount);
    glDrawArrays(GL_QUADS, 0, FFOWLines.FCount);
    if GL_EXT_compiled_vertex_array then
      glUnlockArraysEXT;
    glDisableClientState($8074);
  end;
  rci.GLStates.Sub_0088F0E0(stColorMaterial, B3);
  rci.GLStates.Sub_0088FC8C(OldFace, OldMode);
  rci.GLStates.Sub_0088F0E0(stBlend, B2);
  rci.GLStates.Sub_0088F0E0(stLighting, B1);
  rci.GLStates.Sub_0088F0E0(stTexture2D, B0);
  glColor4fv(@Col);
end;

procedure TXMiniMap.Sub_00775428(var rci: TRenderContextInfo);
var
  L, I: Integer;
  Ox, Oy, S0, S1, S2, S3, S4, S5, S6, S7, Q, Hx, Hy, Cx, Cy, Half: Single;
  E: TXPrimitive;
  T: TXMMPrimitiveItem;
begin
  if FPrimitiveList.Count = 0 then Exit;
  Q := Sub_004A6BA4(Width / FMapWidth, Height / FMapHeight);
  Half := FZoom * 0.5;
  Cx := (FCentralX - 0.5) * Width * FZoom / Q;
  Cy := (0.5 - FCentralY) * Height * FZoom / Q;
  FPrimitives.FMaterial.Sub_004EF810(rci);
  glBegin(GL_QUADS);
  glNormal3fv(@YVector);
  L := FPrimitiveList.Count - 1;
  for I := FPrimitiveList.Count - 1 downto 0 do
  begin
    E := TXPrimitive(FPrimitiveList.List^[I]);
    if E = nil then
    begin
      if FFreeIndices.FCount = 0 then
        Sub_007744C0(I);
      if (I = L) and (L > 0) then
        Dec(L);
    end
    else if E.Visible then
    begin
      if not (E.Sub_007764FC and (E.Member0031 mod 2 <> 0)) then
      begin
        E.Sub_007764C8(FDeltaTime);
        T := FPrimitives.Sub_005A1F60(E.PrimitiveIndex);
        if T <> nil then
        begin
          if T.NoZoom then
          begin
            Hx := T.Width * 0.5;
            Hy := T.Height * 0.5;
          end
          else
          begin
            Hx := T.Width * Half;
            Hy := T.Height * Half;
          end;
          Ox := (E.X * FZoom - Cx) * Q;
          Oy := (-E.Y * FZoom + Cy) * Q;
          S0 := E.Member0074 * Hx;
          S1 := E.Member0073 * Hx;
          S2 := -E.Member0073 * Hy;
          S3 := E.Member0074 * Hy;
          S4 := -S0;
          S5 := -S1;
          S6 := -S2;
          S7 := -S3;
          xglTexCoord2f(T.Left, 1 - T.Bottom);
          glVertex2f(S0 + S2 + Ox, S1 + S3 + Oy);
          xglTexCoord2f(T.Right, 1 - T.Bottom);
          glVertex2f(S2 + S4 + Ox, S3 + S5 + Oy);
          xglTexCoord2f(T.Right, 1 - T.Top);
          glVertex2f(S4 + S6 + Ox, S5 + S7 + Oy);
          xglTexCoord2f(T.Left, 1 - T.Top);
          glVertex2f(S0 + S6 + Ox, S1 + S7 + Oy);
        end;
      end;
    end;
  end;
  glEnd;
  FPrimitives.FMaterial.Sub_004EFAFC(rci);
  if (FPrimitiveList.Count > 0) and (FPrimitiveList.Count - 1 > L) then
  begin
    if L = 0 then
    begin
      FPrimitiveList.Sub_0089E0F0(0);
      FFreeIndices.Sub_004A95B4(0);
    end
    else if FFreeIndices.FCount = 0 then
      FPrimitiveList.Sub_0089E0F0(L + 1);
  end;
end;

procedure TXMiniMap.Sub_00775800(var rci: TRenderContextInfo);
var
  A, B, Sc: Single;
  Q: TXMiniMapQuad;
  I: Integer;
begin
  if not FFrustumVisible then Exit;
  Q := FViewQuad;
  A := FCentralX - 0.5;
  B := 0.5 - FCentralY;
  A := A * Width * FZoom;
  B := B * Height * FZoom;
  Sc := Sub_004A6BA4(Width / FMapWidth, Height / FMapHeight);
  for I := 0 to 3 do
  begin
    Sub_004A35D4(Q[I], FZoom);
    Q[I][0] := Q[I][0] - A / Sc;
    Q[I][2] := B / Sc + -Q[I][2];
    Q[I][0] := Q[I][0] * Sc;
    Q[I][2] := Q[I][2] * Sc;
  end;
  FFrustumLineStyle.Sub_00877478(rci);
  glBegin(GL_LINES);
  glNormal3fv(@YVector);
  for I := 0 to 3 do
  begin
    glVertex2f(Q[I][0], Q[I][2]);
    glVertex2f(Q[(I + 1) mod 4][0], Q[(I + 1) mod 4][2]);
  end;
  glEnd;
  FFrustumLineStyle.Sub_00877624(rci);
end;

procedure TXMiniMap.SetFrustumLineStyle(Value: TOSWLineBase);
begin
  FFrustumLineStyle.Assign(Value);
end;

procedure TXMiniMap.Sub_00775974(const FileName: AnsiString);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    Sub_007759D4(S);
  finally
    S.Free;
  end;
end;

procedure TXMiniMap.Sub_007759D4(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  R: TOSWParserStruct;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Parser.Sub_0089917C(Stream);
    for I := 0 to Parser.Sub_0089909C - 1 do
    begin
      R := Parser.Sub_008990A4(I);
      SetTextureWidth(R.Sub_00896A8C('ImageWidth', 256));
      SetTextureHeight(R.Sub_00896A8C('ImageHeight', 256));
      FFrustumVisible := R.Sub_008967B4('FrustumVisible', False);
      Width := R.Sub_00896B1C('Width', 256);
      Height := R.Sub_00896B1C('Height', 256);
      FVAlign := TOSWVAlign(Sub_00895358(cOSWVAlignNames, R.Sub_00896BAC('VAlign', ''), Ord(FVAlign)));
      FHAlign := TOSWHAlign(Sub_00895358(cOSWHAlignNames, R.Sub_00896BAC('HAlign', ''), Ord(FHAlign)));
      FPosition.Sub_00890CD0(R.Sub_00896CD4('Position', @NullHmgVector, 4));
      SetVisible(R.Sub_008967B4('Visible', False));
      FFrustumLineStyle.Sub_008776B8(R.Sub_008959F8('FrustumLineStyle'));
      FPrimitives.Sub_005A2028(R.Sub_008959F8('PrimitiveCollection'));
    end;
    Parser.Free;
  end;
end;

procedure TXMiniMap.Sub_00775CB0(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if not Sub_004C3618(FileName) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_008990CC(FileName);
  if Parser.Sub_008990A4(0) <> nil then
    FCustomMaterial.Sub_004EEE8C(Parser.Sub_008990A4(0).Sub_008959F8('Material'));
  Parser.Destroy;
end;

procedure TXMiniMap.Sub_00775D28(const FileName: AnsiString);
begin
  if Sub_004C3618(FileName) then
  begin
    if Sub_0088D984(FileName) then
    begin
      if FCustomMaterial.Texture.ImageClassName <> TOSWDDSImage.ClassName then
        FCustomMaterial.Texture.ImageClassName := TOSWDDSImage.ClassName;
    end
    else
    begin
      if FCustomMaterial.Texture.ImageClassName <> TOSWPicFileImage.ClassName then
        FCustomMaterial.Texture.ImageClassName := TOSWPicFileImage.ClassName;
    end;
    FCustomMaterial.Texture.FImage.LoadFromFile(FileName);
    FCustomMaterial.Texture.Disabled := False;
  end
  else
    FCustomMaterial.Texture.Disabled := True;
end;

function TXMiniMap.GetAlignX: Single;
begin
  { the native routine leaves the result undefined for the other alignments }
  Result := 0;
  if Ord(FHAlign) = 0 then
    Result := Sub_004A6A5C(Width) div 2 + FPosition.X
  else if Ord(FHAlign) = 2 then
    Result := FScene.FCurrentBuffer.Sub_004D1860 div 2 + FPosition.X
  else if Ord(FHAlign) = 1 then
    Result := FScene.FCurrentBuffer.Sub_004D1860 - Sub_004A6A5C(Width) div 2 + FPosition.X;
end;

function TXMiniMap.GetAlignY: Single;
begin
  Result := 0;
  if Ord(FVAlign) = 0 then
    Result := Sub_004A6A5C(Height) div 2 + FPosition.Y
  else if Ord(FVAlign) = 2 then
    Result := FScene.FCurrentBuffer.Sub_004D1868 div 2 + FPosition.Y
  else if Ord(FVAlign) = 1 then
    Result := (FScene.FCurrentBuffer.Sub_004D1868 - Sub_004A6A5C(Height) div 2) + FPosition.Y;
end;

function TXMiniMap.Sub_00776040(AX: Integer): Single;
var
  A, S, O, R: Single;
  I: Integer;
begin
  S := Sub_004A6BA4(Width / FMapWidth, Height / FMapHeight);
  I := Sub_004A6D18(FMapWidth, FMapHeight);
  O := GetAlignX - Width / 2;
  A := FCentralX - 0.5;
  A := I * A;
  R := (AX - O - Width / 2) / S;
  R := R / FZoom + A;
  Result := R;
end;

function TXMiniMap.Sub_00776118(AY: Integer): Single;
var
  C, A, B, R: Single;
  N: Integer;
begin
  A := Sub_004A6BA4(Width / FMapWidth, Height / FMapHeight);
  N := Sub_004A6D18(FMapWidth, FMapHeight);
  B := GetAlignY - Height / 2;
  C := 0.5 - FCentralY;
  C := N * C;
  R := (AY - B - Height / 2) / A;
  R := R / FZoom + C;
  Result := R;
end;

procedure TXMiniMap.SetRenderTree(Value: TObject);
begin
  if Value is TXRenderTree then
  begin
    FRenderTree := Value;
    Exit;
  end;
  FRenderTree := nil;
end;

procedure TXMiniMap.Sub_0077621C;
var
  Players: TXPlayers;
  P: TXPlayer;
  I, J: Integer;
  B1, B2: Boolean;
  U: TXGameObject;
begin
  FHiddenObjects.Clear;
  if (FIncludePlayers.Count > 0) or (FExcludePlayers.Count > 0) then
  begin
    Players := GProject.FPlayers;
    for I := 0 to Players.Sub_0078FFF4 - 1 do
    begin
      P := Players.Sub_0078F8E4(I);
      B1 := FIncludePlayers.IndexOf(LowerCase(P.FName)) > -1;
      B2 := FExcludePlayers.IndexOf(LowerCase(P.FName)) > -1;
      if (FIncludePlayers.Count > 0) and B1 then Continue;
      if (FExcludePlayers.Count > 0) and not B2 then Continue;
      for J := 0 to P.Sub_0078EDEC - 1 do
      begin
        U := P.Sub_0078E3E8(J);
        if U.FVisible then
        begin
          FHiddenObjects.Sub_0089DD90(U);
          U.SetVisible(False);
          if (U.FDecal <> nil) and U.FDecal.FVisible then
          begin
            FHiddenObjects.Sub_0089DD90(U.FDecal);
            U.FDecal.SetVisible(False);
          end;
        end;
      end;
    end;
  end;
end;

procedure TXMiniMap.Sub_007763B4;
var
  I: Integer;
begin
  for I := 0 to FHiddenObjects.Count - 1 do
    TOSWBaseSceneObject(FHiddenObjects.List^[I]).SetVisible(True);
  FHiddenObjects.Clear;
end;

function TXMiniMap.GetPBOEnable: Boolean;
begin
  Result := WGL_ARB_pbuffer;
end;

function Sub_007763F0: Boolean;
begin
  Result := WGL_ARB_pbuffer;
end;

initialization
  { 0x77654C: unit reference counter only }
finalization
end.
