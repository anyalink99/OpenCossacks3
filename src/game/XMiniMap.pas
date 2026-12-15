unit XMiniMap;

interface

uses OSWGraph, OSWGui, OSWState, Math, Classes, OSWObjects, OSWScene, OSWPersistentClasses, OSWVectorLists, OSWTexture, OSWGeometry, XMMPrimitives, XMath, OSWContext, OSWMisc;

type
  TXPrimitive = class(TObject) // @size $48
  public
    Visible: Boolean; // @offset $04
    OwnerObject: TOSWBaseSceneObject; // @offset $08
    Color: TVector; // @offset $0C
    X: Single; // @offset $1C
    Y: Single; // @offset $20
    DirectionX: Single; // @offset $24
    DirectionY: Single; // @offset $28
    Scale: Single; // @offset $2C
    BlinkInterval: Single; // @offset $30
    BlinkElapsed: Single; // @offset $34
    PrimitiveIndex: Integer; // @offset $38
    Tag: Integer; // @offset $3C
    BlinkCount: Integer; // @offset $40
    ListIndex: Integer; // @offset $44
    constructor Create; // @addr $7763F8
    procedure SetPosition(X, Y: Single); // @addr $776464
    procedure SetDirection(X, Y: Single); // @addr $776478
    procedure BeginBlink(Interval: Single; Count: Integer); // @addr $77648C
    procedure StopBlink; // @addr $7764B8
    procedure DoProgress(DeltaTime: Single); // @addr $7764C8
    function IsBlinkMode: Boolean; // @addr $7764FC
  end;

  TXMiniMap = class(TOSWSprite) // @size $250
  public
    FRenderTree: TObject; // @offset $180
    FMemoryViewer: TOSWMemoryViewer; // @offset $184
    FCamera: TOSWCamera; // @offset $188
    procedure SetCamera(Value: TOSWCamera); // @addr $771CEC
    procedure SetCameraToBuffer(Value: TOSWCamera); // @addr $773FB0
  public
    FShadowMap: TOSWBaseSceneObject; // @offset $18C
    procedure SetTargetObject(Value: TOSWBaseSceneObject); // @addr $771CDC
    procedure SetRenderTree(Value: TObject); // @addr $7761F0
  public
    FUpdate: Boolean; // @offset $190
    FTextureWidth: Integer; // @offset $194
    FTextureHeight: Integer; // @offset $198
    procedure SetTextureWidth(Value: Integer); // @addr $774020
    procedure SetTextureHeight(Value: Integer); // @addr $77402C
    procedure DoChangeTextureSize; // @addr $771C84
    function PopNullPrimIndex: Integer; // @addr $774478
    procedure PushNullPrimIndex(Index: Integer); // @addr $7744C0
    procedure DeletePrimitive(Index: Integer); // @addr $774644
    function AddPrimitive(Name: AnsiString): TXPrimitive; // @addr $7744CC
    procedure RemovePrimitive(Value: TXPrimitive); // @addr $7745DC
    function GetPrimitive(Index: Integer): TXPrimitive; // @addr $7745B0
  public
    FVisibleQuad: TQuad; // @offset $19C
    FReserved1CC: array[0..11] of Cardinal; // @offset $1CC
    FFrustumVisible: Boolean; // @offset $1FC
    FFrustumLine: TOSWLineBase; // @offset $200
    FMapWidth: Integer; // @offset $204
    FMapHeight: Integer; // @offset $208
    FVAlign: TOSWVAlign; // @offset $20C
    FHAlign: TOSWHAlign; // @offset $20D
    FMiniMapZoom: Single; // @offset $210
    FMapCenterX: Single; // @offset $214
    FMapCenterY: Single; // @offset $218
    function GetAlignX: Single; // @addr $775F00
    function GetAlignY: Single; // @addr $775FA0
    function MouseXToTerrainX(X: Integer): Single; // @addr $776040
    function MouseYToTerrainY(Y: Integer): Single; // @addr $776118
  public
    FPrimitiveCollection: TXMMPrimitiveCollection; // @offset $21C
    FPrimitives: TPersistentObjectList; // @offset $220
    FAvailablePrimitiveIndices: TIntegerList; // @offset $224
    FFramebuffer: TOSWFBOHandle; // @offset $228
    FUseFramebuffer: Boolean; // @offset $22C
    procedure FBOPrepareImage(Sender: TObject; Target: Cardinal); // @addr $771B14
    procedure PrepareTextureFBO; // @addr $771BE0
    procedure PrepareTexturePBO; // @addr $771C0C
    function PBufferSupport: Boolean; // @addr $7763F0
    function GetFBOEnable: Boolean; // @addr $771C38
    procedure SetFBOEnable(Value: Boolean); // @addr $771C54
    function GetTargetObject: TOSWBaseSceneObject; // @addr $771CE4
  public
    FCustomMaterial: TOSWMaterial; // @offset $230
    FUseCustomMaterial: Boolean; // @offset $234
    FHiddenObjects: TPersistentObjectList; // @offset $238
    FExcludedPlayers: TStrings; // @offset $23C
    FIncludedPlayers: TStrings; // @offset $240
    procedure PrepareUnvisibleObjects; // @addr $77621C
    procedure RestoreUnvisibleObjects; // @addr $7763B4
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SaveToBinStram(Stream: TStream); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @unbound
    procedure LoadFromStream(Stream: TStream); // @addr $7759D4
    destructor Destroy; override; // @addr $774388
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $774678 @slot $30
    procedure SetFrustumLineStyle(Value: TOSWLineBase); // @addr $775968
    constructor Create(AOwner: TComponent); override; // @addr $774038 @slot $2C
    procedure SaveToBitmap(const filename: AnsiString); // @addr $773FD0
    procedure PrimitivesClear; // @addr $774594
    function GetPrimitivesCount: Integer; // @addr $7745D0
    procedure LoadCustomMaterialFromTextFile(const filename: AnsiString); // @addr $775CB0
    procedure LoadCustomTextureFromImageFile(const filename: AnsiString); // @addr $775D28
    procedure LoadFromFile(const FileName: AnsiString); // @addr $775974
  public
    FOverlayVertices: TTexPointList; // @offset $244
    FPrimitiveDeltaTime: Double; // @offset $248
    procedure DoPrmRender(var RCI: TRenderContextInfo); // @addr $775428
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $774798 @slot $98
    procedure DoAdvRender(var RCI: TRenderContextInfo); // @addr $774CEC
    procedure DoFOWRender(var RCI: TRenderContextInfo); // @addr $774DE8
    procedure DoFrmRender(var RCI: TRenderContextInfo); // @addr $775800
    procedure ApplyOrthoMatrix(const View: TRectangle; Width, Height, DPI: Integer; var Radius: Single); // @addr $771CFC
    procedure RenderToPBO(Texture: TOSWTexture; Buffer: TOSWSceneBuffer;
      BaseObject: TOSWBaseSceneObject; EnableLighting, EnableFog: Boolean); // @addr $771E0C
    procedure RenderToFBOPBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
      Buffer: TOSWSceneBuffer; BaseObject: TOSWBaseSceneObject; EnableLighting, EnableFog: Boolean); // @addr $77275C
    procedure RenderToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
      Buffer: TOSWSceneBuffer; BaseObject: TOSWBaseSceneObject; EnableLighting, EnableFog: Boolean); // @addr $7730CC
    procedure RenderToMiniMap; // @addr $773848
  published
    property TargetObject: TOSWBaseSceneObject read GetTargetObject write SetTargetObject;
    property Camera: TOSWCamera read FCamera write SetCamera;
    property PBuffer: TOSWMemoryViewer read FMemoryViewer;
    property Changed: Boolean read FUpdate write FUpdate;
    property TextureWidth: Integer read FTextureWidth write SetTextureWidth;
    property TextureHeight: Integer read FTextureHeight write SetTextureHeight;
    property FrustumVisible: Boolean read FFrustumVisible write FFrustumVisible;
    property FrustumLineStyle: TOSWLineBase read FFrustumLine write SetFrustumLineStyle;
    property MapWidth: Integer read FMapWidth write FMapWidth;
    property MapHeight: Integer read FMapHeight write FMapHeight;
    property VAlign: TOSWVAlign read FVAlign write FVAlign;
    property HAlign: TOSWHAlign read FHAlign write FHAlign;
    property AlignX: Single read GetAlignX;
    property AlignY: Single read GetAlignY;
    property Zoom: Single read FMiniMapZoom write FMiniMapZoom;
    property CentralX: Single read FMapCenterX write FMapCenterX;
    property CentralY: Single read FMapCenterY write FMapCenterY;
    property MMPrimitives: TXMMPrimitiveCollection read FPrimitiveCollection;
    property RenderTree: TObject read FRenderTree write SetRenderTree;
    property FBOEnable: Boolean read GetFBOEnable write SetFBOEnable;
    property PBOEnable: Boolean read PBufferSupport;
    property CustomMaterial: TOSWMaterial read FCustomMaterial;
    property UseCustomMaterial: Boolean read FUseCustomMaterial write FUseCustomMaterial;
    property ExcludePlayers: TStrings read FExcludedPlayers;
    property IncludePlayers: TStrings read FIncludedPlayers;
  end;


implementation

uses OSWCrossPlatform, SysUtils, OSWOpenGL, OSWSerializer, XRenderer, OSWXOpenGL, Graphics, XHorizonRender, XFOWRender, DDS, XEnvironment, XColorTable, XTerrain, XTerrainData, XTypes, XHeightField,
  XStretchBrush, XGroupDataViewer, XShadowMap, XSpacePartition, XLightShader, XWater, XWaterShader, XProject, XPlayer, XGameObject, XDecal, XMisc, OSWApplicationFileIO;

{ @routine $771B14 TXMiniMap_FBOPrepareImage }
procedure TXMiniMap.FBOPrepareImage(Sender: TObject; Target: Cardinal);
var
  InternalFormat: Integer;
begin
  if not GL_EXT_framebuffer_object then
  begin
    FUseFramebuffer := False;
    PrepareTexturePBO;
    FUpdate := True;
    TOSWTexture(Sender).PrepareImage(Target);
    Exit;
  end;
  with TOSWTexture(Sender) do
  begin
    InternalFormat := OpenGLTextureFormat;
    glTexImage2D(Target, 0, InternalFormat, Image.GetWidth, Image.GetHeight, 0, $1908, $1401, nil);
    if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
    FFramebuffer.DestroyHandle;
    FFramebuffer.Initialize(Target, GetHandle, Image.GetWidth, Image.GetHeight,
      FFramebuffer.DepthBuffer, False);
  end;
end;
{ @end $771B14 }

{ @routine $771BE0 TXMiniMap_PrepareTextureFBO }
procedure TXMiniMap.PrepareTextureFBO;
begin
  Material.GetTexture.SetCompression(tcNone);
  Material.GetTexture.OnAllocate := FBOPrepareImage;
end;
{ @end $771BE0 }

{ @routine $771C0C TXMiniMap_PrepareTexturePBO }
procedure TXMiniMap.PrepareTexturePBO;
begin
  Material.GetTexture.SetCompression(tcHighSpeed);
  Material.GetTexture.OnAllocate := nil;
end;
{ @end $771C0C }

{ @routine $771C38 TXMiniMap_GetFBOEnable }
function TXMiniMap.GetFBOEnable: Boolean;
begin
  Result := FUseFramebuffer and GL_EXT_framebuffer_object;
end;
{ @end $771C38 }

{ @routine $771C54 TXMiniMap_SetFBOEnable }
procedure TXMiniMap.SetFBOEnable(Value: Boolean);
begin
  if Value <> FUseFramebuffer then
  begin
    FUseFramebuffer := Value;
    if FUseFramebuffer then PrepareTextureFBO
    else PrepareTexturePBO;
    FUpdate := True;
  end;
end;
{ @end $771C54 }

{ @routine $771C84 TXMiniMap_DoChangeTextureSize }
procedure TXMiniMap.DoChangeTextureSize;
begin
  with TOSWBlankImage(Material.GetTexture.Image) do
  begin
    SetWidth(FTextureWidth);
    SetHeight(FTextureHeight);
  end;
  with FMemoryViewer do
  begin
    SetWidth(FTextureWidth);
    SetHeight(FTextureHeight);
  end;
  FUpdate := True;
end;
{ @end $771C84 }

{ @routine $771CDC TXMiniMap_SetTargetObject }
procedure TXMiniMap.SetTargetObject(Value: TOSWBaseSceneObject);
begin
  FShadowMap := Value;
end;
{ @end $771CDC }

{ @routine $771CE4 TXMiniMap_GetTargetObject }
function TXMiniMap.GetTargetObject: TOSWBaseSceneObject;
begin
  Result := FShadowMap;
end;
{ @end $771CE4 }

{ @routine $771CEC TXMiniMap_SetCamera }
procedure TXMiniMap.SetCamera(Value: TOSWCamera);
begin
  FCamera := Value;
  FUpdate := False;
end;
{ @end $771CEC }

{ @routine $771CFC TXMiniMap_ApplyOrthoMatrix }
procedure TXMiniMap.ApplyOrthoMatrix(const View: TRectangle;
  Width, Height, DPI: Integer; var Radius: Single);
var
  FarClip, Margin: Single;
  MapSize: Integer;
begin
  MapSize := MaxInteger(FMapWidth, FMapHeight);
  Margin := 0.2;
  with FCamera do
  begin
    NearPlane := FocalLength * 2 * DPI / (MaxInteger(Width, Height) * 25.4) * FNearPlaneBias;
    FarClip := NearPlane + DepthOfView;
    glOrtho(-MapSize / 2 + Margin, MapSize / 2 - Margin,
      -MapSize / 2 + Margin, MapSize / 2 - Margin, NearPlane, FarClip);
  end;
  Radius := 0;
end;
{ @end $771CFC }

{ @routine $771E0C TXMiniMap_RenderToPBO }
procedure TXMiniMap.RenderToPBO(Texture: TOSWTexture; Buffer: TOSWSceneBuffer;
  BaseObject: TOSWBaseSceneObject; EnableLighting, EnableFog: Boolean);
var
  HaveTerrain: Boolean;
  ViewerWidth, ViewerHeight: Integer;
  FullQuad, SavedQuad: TQuad;
  Lighting, FogEnabled, ShadowEnabled, LightShaderEnabled, HorizonEnabled, StretchBrushVisible, GroupOverlayVisible: Boolean;
  TerrainColorMode: THeightFieldColorMode;
  HDRType: TXHDRType;
  CameraStyle: TOSWCameraStyle;
  NearPlane: Single;
  BackgroundColor: Integer;
  AmbientColor: TVector;
  ContextOptions: TContextOptions;
  FaceCulling: Boolean;
  ShadeModel: TOSWShadeModel;
begin
  if (FCamera <> nil) and (Texture <> nil) and (FMemoryViewer <> nil) then
  begin
    HaveTerrain := (FRenderTree <> nil) and (TXRenderTree(FRenderTree).FTerrain <> nil);
    ViewerWidth := FMemoryViewer.FWidth;
    ViewerHeight := FMemoryViewer.FHeight;
    if Buffer <> nil then
    begin
      BackgroundColor := FMemoryViewer.FBuffer.BackgroundColor;
      AmbientColor := FMemoryViewer.FBuffer.AmbientColor.Channels;
      ContextOptions := FMemoryViewer.FBuffer.ContextOptions;
      FaceCulling := FMemoryViewer.FBuffer.FaceCulling;
      Lighting := FMemoryViewer.FBuffer.Lighting;
      ShadeModel := FMemoryViewer.FBuffer.ShadeModel;
      FogEnabled := FMemoryViewer.FBuffer.FogEnabled;
      FMemoryViewer.FBuffer.SetBackgroundColor(Buffer.BackgroundColor);
      FMemoryViewer.FBuffer.AmbientColor.SetColorVector(Buffer.AmbientColor.Channels);
      FMemoryViewer.FBuffer.SetContextOptions(Buffer.ContextOptions);
      FMemoryViewer.FBuffer.SetFaceCulling(Buffer.FaceCulling);
      FMemoryViewer.FBuffer.SetLighting(EnableLighting);
      FMemoryViewer.FBuffer.SetShadeModel(Buffer.ShadeModel);
      FMemoryViewer.FBuffer.SetFogEnable(EnableFog);
    end;
    FMemoryViewer.SetWidth(Texture.Image.GetWidth);
    FMemoryViewer.SetHeight(Texture.Image.GetHeight);
    CameraStyle := FCamera.CameraStyle;
    NearPlane := FCamera.NearPlane;
    FCamera.SetCameraStyle(csCustom);
    FCamera.OnCustomPerspective := ApplyOrthoMatrix;
    if HaveTerrain then
      TXRenderTree(FRenderTree).FTerrain.WaterManager.Shader.ReflectionActive := True;
    FMemoryViewer.FBuffer.FDrawState := dsPrinting;
    FMemoryViewer.SetCamera(FCamera);
      FCamera.BeginUpdate;
      FCamera.SetNearPlaneBias(0.1);
      FCamera.SetFocalLength(50 * (Math.Max(Texture.Image.GetWidth, Texture.Image.GetHeight) / 128));
      FCamera.SetDepthOfView(4 * Math.Max(FMapWidth, FMapHeight));
      FCamera.FPosition.SetCoordinate(0, 0);
      FCamera.FPosition.SetCoordinate(1, 3 * Math.Max(FMapWidth, FMapHeight) - 10);
      FCamera.FPosition.SetCoordinate(2, 0);
      FCamera.FDirection.SetVector(0, -1, 0);
      FCamera.FUp.SetVector(0, 0, -1);
    if HaveTerrain then
    begin
        with TXRenderTree(FRenderTree).FTerrain do
        begin
          SavedQuad := FHeightField.VisibleQuad;
          OSWGeometry.SetVector(FullQuad[0], (-FHeightField.TerrainData.Width) div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[1], FHeightField.TerrainData.Width div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[2], FHeightField.TerrainData.Width div 2, 0, FHeightField.TerrainData.Height div 2);
          OSWGeometry.SetVector(FullQuad[3], (-FHeightField.TerrainData.Width) div 2, 0, FHeightField.TerrainData.Height div 2);
          FHeightField.VisibleQuad := FullQuad;
        end;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := FullQuad;
        ShadowEnabled := TXRenderTree(FRenderTree).FShadowMap.GetShadowed;
        HDRType := TXRenderTree(FRenderTree).FHDRType;
        LightShaderEnabled := TXRenderTree(FRenderTree).FShadowMap.LightShader.Enabled;
        HorizonEnabled := TXRenderTree(FRenderTree).FHorizon.FEnabled;
        StretchBrushVisible := TXRenderTree(FRenderTree).FStretchBrush.FVisible;
        GroupOverlayVisible := TXRenderTree(FRenderTree).FGroupDataViewer.FVisible;
        TerrainColorMode := TXRenderTree(FRenderTree).FTerrain.FHeightField.DrawMode;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := False;
        TXRenderTree(FRenderTree).SetHDRType(htNone);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(False);
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := False;
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(False);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(False);
        TXRenderTree(FRenderTree).FTerrain.FHeightField.SetColorMode(hfcmNone);
    end;
    PrepareUnvisibleObjects;
    if FRenderTree <> nil then
      TXRenderTree(FRenderTree).FSpacePartition.SetVisible(False);
    try
      if BaseObject <> nil then
        FMemoryViewer.Render(BaseObject)
      else
        FMemoryViewer.Render(GetTargetObject);
    except
      if (BaseObject <> nil) and (BaseObject.Scene <> nil) then
        BaseObject.Scene.UnlockUpdating
      else if (GetTargetObject <> nil) and (GetTargetObject.Scene <> nil) then
        GetTargetObject.Scene.UnlockUpdating
      else if Scene <> nil then
        Scene.UnlockUpdating;
    end;
    if FRenderTree <> nil then
      TXRenderTree(FRenderTree).FSpacePartition.SetVisible(True);
    RestoreUnvisibleObjects;
    FMemoryViewer.CopyToTexture(Texture);
    FCamera.OnCustomPerspective := nil;
    FCamera.SetCameraStyle(CameraStyle);
    FCamera.NearPlane := NearPlane;
    FCamera.EndUpdate;
    if HaveTerrain then
    begin
        TXRenderTree(FRenderTree).FTerrain.FHeightField.VisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := HorizonEnabled;
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := ShadowEnabled;
        TXRenderTree(FRenderTree).SetHDRType(HDRType);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(LightShaderEnabled);
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(StretchBrushVisible);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(GroupOverlayVisible);
        TXRenderTree(FRenderTree).FTerrain.FHeightField.SetColorMode(TerrainColorMode);
    end;
    FMemoryViewer.SetWidth(ViewerWidth);
    FMemoryViewer.SetHeight(ViewerHeight);
    if Buffer <> nil then
    begin
      FMemoryViewer.FBuffer.SetBackgroundColor(BackgroundColor);
      FMemoryViewer.FBuffer.AmbientColor.SetColorVector(AmbientColor);
      FMemoryViewer.FBuffer.SetContextOptions(ContextOptions);
      FMemoryViewer.FBuffer.SetFaceCulling(FaceCulling);
      FMemoryViewer.FBuffer.SetLighting(Lighting);
      FMemoryViewer.FBuffer.SetShadeModel(ShadeModel);
      FMemoryViewer.FBuffer.SetFogEnable(FogEnabled);
    end;
  end;
end;
{ @end $771E0C }

{ @routine $77275C TXMiniMap_RenderToFBOPBO }
procedure TXMiniMap.RenderToFBOPBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
  Buffer: TOSWSceneBuffer; BaseObject: TOSWBaseSceneObject; EnableLighting, EnableFog: Boolean);
var
  HaveTerrain: Boolean;
  FullQuad, SavedQuad: TQuad;
  Lighting, FogEnabled, ShadowEnabled, LightShaderEnabled, HorizonEnabled, StretchBrushVisible, GroupOverlayVisible: Boolean;
  TerrainColorMode: THeightFieldColorMode;
  HDRType: TXHDRType;
  CameraStyle: TOSWCameraStyle;
  NearPlane: Single;
  BackgroundColor: Integer;
  AmbientColor: TVector;
  ContextOptions: TContextOptions;
  FaceCulling: Boolean;
  ShadeModel: TOSWShadeModel;
begin
  if not PBufferSupport then
  begin
    try
      Texture.DestroyHandles;
      Framebuffer.DestroyHandle;
      RenderToFBO(Texture, Framebuffer, Buffer, BaseObject, EnableLighting, EnableFog);
    except
    end;
    try
      if Buffer <> nil then Buffer.NotifyChange(Buffer);
    except
    end;
  end
  else if (FCamera <> nil) and (Texture <> nil) and (FMemoryViewer <> nil) then
  begin
    HaveTerrain := (FRenderTree <> nil) and (TXRenderTree(FRenderTree).FTerrain <> nil);
    if Buffer <> nil then
    begin
      BackgroundColor := FMemoryViewer.FBuffer.BackgroundColor;
      AmbientColor := FMemoryViewer.FBuffer.AmbientColor.Channels;
      ContextOptions := FMemoryViewer.FBuffer.ContextOptions;
      FaceCulling := FMemoryViewer.FBuffer.FaceCulling;
      Lighting := FMemoryViewer.FBuffer.Lighting;
      ShadeModel := FMemoryViewer.FBuffer.ShadeModel;
      FogEnabled := FMemoryViewer.FBuffer.FogEnabled;
      FMemoryViewer.FBuffer.SetBackgroundColor(Buffer.BackgroundColor);
      FMemoryViewer.FBuffer.AmbientColor.SetColorVector(Buffer.AmbientColor.Channels);
      FMemoryViewer.FBuffer.SetContextOptions(Buffer.ContextOptions);
      FMemoryViewer.FBuffer.SetFaceCulling(Buffer.FaceCulling);
      FMemoryViewer.FBuffer.SetLighting(EnableLighting);
      FMemoryViewer.FBuffer.SetShadeModel(Buffer.ShadeModel);
      FMemoryViewer.FBuffer.SetFogEnable(EnableFog);
    end;
    CameraStyle := FCamera.CameraStyle;
    NearPlane := FCamera.NearPlane;
    FCamera.SetCameraStyle(csCustom);
    FCamera.OnCustomPerspective := ApplyOrthoMatrix;
    if HaveTerrain then
      TXRenderTree(FRenderTree).FTerrain.WaterManager.Shader.ReflectionActive := True;
    FMemoryViewer.FBuffer.FDrawState := dsPrinting;
    FMemoryViewer.SetCamera(FCamera);
      FCamera.BeginUpdate;
      FCamera.SetNearPlaneBias(0.1);
      FCamera.SetFocalLength(50 * (Math.Max(Texture.Image.GetWidth, Texture.Image.GetHeight) / 128));
      FCamera.SetDepthOfView(4 * Math.Max(FMapWidth, FMapHeight));
      FCamera.FPosition.SetCoordinate(0, 0);
      FCamera.FPosition.SetCoordinate(1, 3 * Math.Max(FMapWidth, FMapHeight) - 10);
      FCamera.FPosition.SetCoordinate(2, 0);
      FCamera.FDirection.SetVector(0, -1, 0);
      FCamera.FUp.SetVector(0, 0, -1);
    if HaveTerrain then
    begin
        with TXRenderTree(FRenderTree).FTerrain do
        begin
          SavedQuad := FHeightField.VisibleQuad;
          OSWGeometry.SetVector(FullQuad[0], (-FHeightField.TerrainData.Width) div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[1], FHeightField.TerrainData.Width div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[2], FHeightField.TerrainData.Width div 2, 0, FHeightField.TerrainData.Height div 2);
          OSWGeometry.SetVector(FullQuad[3], (-FHeightField.TerrainData.Width) div 2, 0, FHeightField.TerrainData.Height div 2);
          FHeightField.VisibleQuad := FullQuad;
        end;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := FullQuad;
        ShadowEnabled := TXRenderTree(FRenderTree).FShadowMap.GetShadowed;
        HDRType := TXRenderTree(FRenderTree).FHDRType;
        LightShaderEnabled := TXRenderTree(FRenderTree).FShadowMap.LightShader.Enabled;
        HorizonEnabled := TXRenderTree(FRenderTree).FHorizon.FEnabled;
        StretchBrushVisible := TXRenderTree(FRenderTree).FStretchBrush.FVisible;
        GroupOverlayVisible := TXRenderTree(FRenderTree).FGroupDataViewer.FVisible;
        TerrainColorMode := TXRenderTree(FRenderTree).FTerrain.FHeightField.DrawMode;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := False;
        TXRenderTree(FRenderTree).SetHDRType(htNone);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(False);
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := False;
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(False);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(False);
        TXRenderTree(FRenderTree).FTerrain.FHeightField.SetColorMode(hfcmNone);
    end;
    PrepareUnvisibleObjects;
    if FRenderTree <> nil then
      TXRenderTree(FRenderTree).FSpacePartition.SetVisible(False);
    try
      if BaseObject <> nil then
        FMemoryViewer.RenderToFBO(Texture, Framebuffer, BaseObject)
      else
        FMemoryViewer.RenderToFBO(Texture, Framebuffer, GetTargetObject);
    except
      if (BaseObject <> nil) and (BaseObject.Scene <> nil) then
        BaseObject.Scene.UnlockUpdating
      else if (GetTargetObject <> nil) and (GetTargetObject.Scene <> nil) then
        GetTargetObject.Scene.UnlockUpdating
      else if Scene <> nil then
        Scene.UnlockUpdating;
    end;
    if FRenderTree <> nil then
      TXRenderTree(FRenderTree).FSpacePartition.SetVisible(True);
    RestoreUnvisibleObjects;
    FCamera.OnCustomPerspective := nil;
    FCamera.SetCameraStyle(CameraStyle);
    FCamera.NearPlane := NearPlane;
    FCamera.EndUpdate;
    if HaveTerrain then
    begin
        TXRenderTree(FRenderTree).FTerrain.FHeightField.VisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := HorizonEnabled;
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := ShadowEnabled;
        TXRenderTree(FRenderTree).SetHDRType(HDRType);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(LightShaderEnabled);
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(StretchBrushVisible);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(GroupOverlayVisible);
        TXRenderTree(FRenderTree).FTerrain.FHeightField.SetColorMode(TerrainColorMode);
    end;
    if Buffer <> nil then
    begin
      FMemoryViewer.FBuffer.SetBackgroundColor(BackgroundColor);
      FMemoryViewer.FBuffer.AmbientColor.SetColorVector(AmbientColor);
      FMemoryViewer.FBuffer.SetContextOptions(ContextOptions);
      FMemoryViewer.FBuffer.SetFaceCulling(FaceCulling);
      FMemoryViewer.FBuffer.SetLighting(Lighting);
      FMemoryViewer.FBuffer.SetShadeModel(ShadeModel);
      FMemoryViewer.FBuffer.SetFogEnable(FogEnabled);
    end;
  end;
end;
{ @end $77275C }

{ @routine $7730CC TXMiniMap_RenderToFBO }
procedure TXMiniMap.RenderToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
  Buffer: TOSWSceneBuffer; BaseObject: TOSWBaseSceneObject; EnableLighting, EnableFog: Boolean);
var
  HaveTerrain, Lighting, FogEnabled: Boolean;
  PreviousCamera: TOSWCamera;
  FullQuad, SavedQuad: TQuad;
  ShadowEnabled, LightShaderEnabled, HorizonEnabled, StretchBrushVisible, GroupOverlayVisible: Boolean;
  TerrainColorMode: THeightFieldColorMode;
  HDRType: TXHDRType;
  CameraStyle: TOSWCameraStyle;
  NearPlane: Single;
  DrawState: TDrawState;
begin
  if (FCamera <> nil) and (Texture <> nil) and (Framebuffer <> nil) and (Buffer <> nil) then
  begin
    HaveTerrain := (FRenderTree <> nil) and (TXRenderTree(FRenderTree).FTerrain <> nil);
    Lighting := Buffer.Lighting;
    FogEnabled := Buffer.FogEnabled;
    PreviousCamera := Buffer.Camera;
    CameraStyle := FCamera.CameraStyle;
    NearPlane := FCamera.NearPlane;
    DrawState := Buffer.FDrawState;
    Buffer.SetLighting(EnableLighting);
    Buffer.SetFogEnable(EnableFog);
    FCamera.SetCameraStyle(csCustom);
    FCamera.OnCustomPerspective := ApplyOrthoMatrix;
    if HaveTerrain then
      TXRenderTree(FRenderTree).FTerrain.WaterManager.Shader.ReflectionActive := True;
    Buffer.FDrawState := dsPrinting;
    Buffer.SetCamera(FCamera);
      FCamera.BeginUpdate;
      FCamera.SetNearPlaneBias(0.1);
      FCamera.SetFocalLength(50 * (Math.Max(Texture.Image.GetWidth, Texture.Image.GetHeight) / 128));
      FCamera.SetDepthOfView(4 * Math.Max(FMapWidth, FMapHeight));
      FCamera.FPosition.SetCoordinate(0, 0);
      FCamera.FPosition.SetCoordinate(1, 3 * Math.Max(FMapWidth, FMapHeight) - 10);
      FCamera.FPosition.SetCoordinate(2, 0);
      FCamera.FDirection.SetVector(0, -1, 0);
      FCamera.FUp.SetVector(0, 0, -1);
    if HaveTerrain then
    begin
        with TXRenderTree(FRenderTree).FTerrain do
        begin
          SavedQuad := FHeightField.VisibleQuad;
          OSWGeometry.SetVector(FullQuad[0], (-FHeightField.TerrainData.Width) div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[1], FHeightField.TerrainData.Width div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[2], FHeightField.TerrainData.Width div 2, 0, FHeightField.TerrainData.Height div 2);
          OSWGeometry.SetVector(FullQuad[3], (-FHeightField.TerrainData.Width) div 2, 0, FHeightField.TerrainData.Height div 2);
          FHeightField.VisibleQuad := FullQuad;
        end;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := FullQuad;
        ShadowEnabled := TXRenderTree(FRenderTree).FShadowMap.GetShadowed;
        HDRType := TXRenderTree(FRenderTree).FHDRType;
        LightShaderEnabled := TXRenderTree(FRenderTree).FShadowMap.LightShader.Enabled;
        HorizonEnabled := TXRenderTree(FRenderTree).FHorizon.FEnabled;
        StretchBrushVisible := TXRenderTree(FRenderTree).FStretchBrush.FVisible;
        GroupOverlayVisible := TXRenderTree(FRenderTree).FGroupDataViewer.FVisible;
        TerrainColorMode := TXRenderTree(FRenderTree).FTerrain.FHeightField.DrawMode;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := False;
        TXRenderTree(FRenderTree).SetHDRType(htNone);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(False);
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := False;
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(False);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(False);
        TXRenderTree(FRenderTree).FTerrain.FHeightField.SetColorMode(hfcmNone);
    end;
    PrepareUnvisibleObjects;
    if FRenderTree <> nil then
      TXRenderTree(FRenderTree).FSpacePartition.SetVisible(False);
    try
      if BaseObject <> nil then
        Buffer.RenderToFBO(Texture, Framebuffer, BaseObject)
      else
        Buffer.RenderToFBO(Texture, Framebuffer, GetTargetObject);
    except
      if (BaseObject <> nil) and (BaseObject.Scene <> nil) then
        BaseObject.Scene.UnlockUpdating
      else if (GetTargetObject <> nil) and (GetTargetObject.Scene <> nil) then
        GetTargetObject.Scene.UnlockUpdating
      else if Scene <> nil then
        Scene.UnlockUpdating;
    end;
    if FRenderTree <> nil then
      TXRenderTree(FRenderTree).FSpacePartition.SetVisible(True);
    RestoreUnvisibleObjects;
    FCamera.OnCustomPerspective := nil;
    FCamera.SetCameraStyle(CameraStyle);
    FCamera.NearPlane := NearPlane;
    FCamera.EndUpdate;
    if HaveTerrain then
    begin
        TXRenderTree(FRenderTree).FTerrain.FHeightField.VisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := HorizonEnabled;
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := ShadowEnabled;
        TXRenderTree(FRenderTree).SetHDRType(HDRType);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(LightShaderEnabled);
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(StretchBrushVisible);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(GroupOverlayVisible);
        TXRenderTree(FRenderTree).FTerrain.FHeightField.SetColorMode(TerrainColorMode);
    end;
    Buffer.SetLighting(Lighting);
    Buffer.SetFogEnable(FogEnabled);
    Buffer.SetLighting(Lighting);
    Buffer.SetFogEnable(FogEnabled);
    Buffer.SetCamera(PreviousCamera);
    FCamera.SetCameraStyle(CameraStyle);
    FCamera.NearPlane := NearPlane;
    Buffer.FDrawState := DrawState;
  end;
end;
{ @end $7730CC }

{ @routine $773848 TXMiniMap_RenderToMiniMap }
procedure TXMiniMap.RenderToMiniMap;
var
  HaveTerrain: Boolean;
  FullQuad, SavedQuad: TQuad;
  ShadowEnabled: Boolean;
  HDRType: TXHDRType;
  LightShaderEnabled, StretchBrushVisible, GroupOverlayVisible, HorizonEnabled: Boolean;
  BackgroundColor: Integer;
begin
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
    if not PBufferSupport then
    begin
      try
        Material.GetTexture.DestroyHandles;
        FFramebuffer.DestroyHandle;
        RenderToFBO(Material.GetTexture, FFramebuffer, Scene.CurrentBuffer, GetTargetObject, True, False);
      except
      end;
      try
        Scene.CurrentBuffer.NotifyChange(Scene.CurrentBuffer);
      except
      end;
      FUpdate := True;
    end
    else if (FCamera <> nil) and (FMemoryViewer <> nil) then
    begin
      HaveTerrain := (FRenderTree <> nil) and (TXRenderTree(FRenderTree).FTerrain <> nil);
      FMemoryViewer.SetCamera(FCamera);
      FCamera.BeginUpdate;
      FCamera.SetNearPlaneBias(0.1);
      FCamera.SetFocalLength(50 * (Math.Max(FTextureWidth, FTextureHeight) / 128));
      FCamera.SetDepthOfView(4 * Math.Max(FMapWidth, FMapHeight));
      FCamera.FPosition.SetCoordinate(0, 0);
      FCamera.FPosition.SetCoordinate(1, 3 * Math.Max(FMapWidth, FMapHeight));
      FCamera.FPosition.SetCoordinate(2, 0);
      FCamera.FDirection.SetVector(0, -1, 0);
      FCamera.FUp.SetVector(0, 0, -1);
      if FRenderTree <> nil then
        FMemoryViewer.FBuffer.AmbientColor.Channels := TXEnvironment(TXRenderTree(FRenderTree).Environment).ColorTableInterface.GetAmbient;
      if HaveTerrain then
      begin
        with TXRenderTree(FRenderTree).FTerrain do
        begin
          SavedQuad := FHeightField.VisibleQuad;
          OSWGeometry.SetVector(FullQuad[0], (-FHeightField.TerrainData.Width) div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[1], FHeightField.TerrainData.Width div 2, 0, (-FHeightField.TerrainData.Height) div 2);
          OSWGeometry.SetVector(FullQuad[2], FHeightField.TerrainData.Width div 2, 0, FHeightField.TerrainData.Height div 2);
          OSWGeometry.SetVector(FullQuad[3], (-FHeightField.TerrainData.Width) div 2, 0, FHeightField.TerrainData.Height div 2);
          FHeightField.VisibleQuad := FullQuad;
        end;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := FullQuad;
        ShadowEnabled := TXRenderTree(FRenderTree).FShadowMap.GetShadowed;
        HDRType := TXRenderTree(FRenderTree).FHDRType;
        LightShaderEnabled := TXRenderTree(FRenderTree).FShadowMap.LightShader.Enabled;
        HorizonEnabled := TXRenderTree(FRenderTree).FHorizon.FEnabled;
        StretchBrushVisible := TXRenderTree(FRenderTree).FStretchBrush.FVisible;
        GroupOverlayVisible := TXRenderTree(FRenderTree).FGroupDataViewer.FVisible;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := False;
        TXRenderTree(FRenderTree).SetHDRType(htNone);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(False);
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := False;
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(False);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(False);
        BackgroundColor := FMemoryViewer.FBuffer.BackgroundColor;
        FMemoryViewer.FBuffer.SetBackgroundColor(OSWCrossPlatform.RGB(Byte(38), Byte(38), Byte(38)));
      end;
      if HaveTerrain then
        TXRenderTree(FRenderTree).FTerrain.WaterManager.Shader.ReflectionActive := True;
      FMemoryViewer.FBuffer.FDrawState := dsPrinting;
      PrepareUnvisibleObjects;
      try
        if not (GetFBOEnable and ((GLVendor <> dglNVIDIA) or (GLVersion > 212))) then
        begin
          PrepareTexturePBO;
          FMemoryViewer.Render(GetTargetObject);
          FMemoryViewer.CopyToTexture(Material.GetTexture);
        end
        else
        begin
          PrepareTextureFBO;
          FMemoryViewer.RenderToFBO(Material.GetTexture, FFramebuffer, GetTargetObject);
        end;
      except
        if (GetTargetObject <> nil) and (GetTargetObject.Scene <> nil) then
          GetTargetObject.Scene.UnlockUpdating
        else if Scene <> nil then
          Scene.UnlockUpdating;
      end;
      RestoreUnvisibleObjects;
      FCamera.EndUpdate;
      if HaveTerrain then
      begin
        TXRenderTree(FRenderTree).FTerrain.FHeightField.VisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FSpacePartition.FVisibleQuad := SavedQuad;
        TXRenderTree(FRenderTree).FHorizon.FEnabled := HorizonEnabled;
        TXRenderTree(FRenderTree).FShadowMap.FEnabled := ShadowEnabled;
        TXRenderTree(FRenderTree).SetHDRType(HDRType);
        TXRenderTree(FRenderTree).FShadowMap.LightShader.SetEnabled(LightShaderEnabled);
        TXRenderTree(FRenderTree).FStretchBrush.SetVisible(StretchBrushVisible);
        TXRenderTree(FRenderTree).FGroupDataViewer.SetVisible(GroupOverlayVisible);
        FMemoryViewer.FBuffer.SetBackgroundColor(BackgroundColor);
      end;
      FUpdate := True;
    end;
end;
{ @end $773848 }

{ @routine $773FB0 TXMiniMap_SetCameraToBuffer }
procedure TXMiniMap.SetCameraToBuffer(Value: TOSWCamera);
begin
  SetCamera(Value);
  FMemoryViewer.SetCamera(FCamera);
end;
{ @end $773FB0 }

{ @routine $773FD0 TXMiniMap_SaveToBitmap }
procedure TXMiniMap.SaveToBitmap(const FileName: AnsiString);
var
  Bitmap: TBitmap;
begin
  Bitmap := Material.GetTexture.Image.GetBitmap32(Material.GetTexture.Image.NativeTextureTarget).Create32BitsBitmap(nil);
  Bitmap.SaveToFile(FileName);
  Bitmap.Destroy;
end;
{ @end $773FD0 }

{ @routine $774020 TXMiniMap_SetTextureWidth }
procedure TXMiniMap.SetTextureWidth(Value: Integer);
begin
  FTextureWidth := Value;
  DoChangeTextureSize;
end;
{ @end $774020 }

{ @routine $77402C TXMiniMap_SetTextureHeight }
procedure TXMiniMap.SetTextureHeight(Value: Integer);
begin
  FTextureHeight := Value;
  DoChangeTextureSize;
end;
{ @end $77402C }

{ @routine $774038 TXMiniMap_Create }
constructor TXMiniMap.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRenderTree := nil;
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  SetWidth(256);
  SetHeight(256);
  FMemoryViewer := TOSWMemoryViewer.Create(Self);
  FMemoryViewer.FBuffer.AmbientColor.SetColorVector(clrWhite);
  FMemoryViewer.FBuffer.SetFogEnable(False);
  FMemoryViewer.FBuffer.SetShadeModel(smSmooth);
  Material.GetTexture.SetTextureFormat(tfRGB);
  Material.GetTexture.SetDisabled(False);
  Material.GetTexture.SetImageClassName('TOSWBlankImage');
  TOSWBlankImage(Material.GetTexture.Image).SetWidth(FMemoryViewer.FWidth);
  TOSWBlankImage(Material.GetTexture.Image).SetHeight(FMemoryViewer.FHeight);
  Material.MaterialOptions := [moIgnoreFog, moNoLighting];
  Material.FaceCulling := fcNoCull;
  Material.GetTexture.SetMinFilter(miLinear);
  Material.GetTexture.SetMagFilter(maLinear);
  SetTextureWidth(256);
  SetTextureHeight(256);
  FUseCustomMaterial := False;
  FCustomMaterial := TOSWMaterial.Create(Self);
  FCustomMaterial.MaterialOptions := [moIgnoreFog, moNoLighting];
  FCustomMaterial.FaceCulling := fcNoCull;
  FCustomMaterial.GetTexture.SetMinFilter(miLinear);
  FCustomMaterial.GetTexture.SetMagFilter(maLinear);
  FCustomMaterial.GetTexture.SetDisabled(False);
  SetVisible(False);
  FUpdate := False;
  FFrustumVisible := True;
  FFrustumLine := TOSWLineBase.Create(Self);
  FVAlign := valBottom;
  FHAlign := halLeft;
  FPosition.SetCoordinate(0, 0);
  FPosition.SetCoordinate(1, 0);
  FMiniMapZoom := 1;
  FMapCenterX := 0.5;
  FMapCenterY := 0.5;
  FPrimitiveCollection := TXMMPrimitiveCollection.Create;
  FPrimitives := TPersistentObjectList.Create;
  FPrimitives.ReleaseStorageOnClear := False;
  FPrimitives.SetCapacity($8000);
  FPrimitives.GrowthDelta := $1000;
  FAvailablePrimitiveIndices := TIntegerList.Create;
  FAvailablePrimitiveIndices.ReleaseOnClear := False;
  FAvailablePrimitiveIndices.SetCapacity($8000);
  FAvailablePrimitiveIndices.FGrowthDelta := $1000;
  FFramebuffer := TOSWFBOHandle.Create;
  FUseFramebuffer := True;
  PrepareTextureFBO;
  FHiddenObjects := TPersistentObjectList.Create;
  FHiddenObjects.ReleaseStorageOnClear := False;
  FExcludedPlayers := TStringList.Create;
  FIncludedPlayers := TStringList.Create;
end;
{ @end $774038 }

{ @routine $774388 TXMiniMap_Destroy }
destructor TXMiniMap.Destroy;
{$IFNDEF EDITOR}
var
  SavedIgnore: Boolean;
{$ENDIF}
begin
{$IFNDEF EDITOR}
  SavedIgnore := False;
{$ENDIF}
  FFrustumLine.Free;
  Material.GetTexture.DestroyHandles;
{$IFNDEF EDITOR}
  if GLVendor = dglATI then
  begin
    vUseDeleteContext := False;
    SavedIgnore := GetIgnoreContextActivationFailures;
    SetIgnoreContextActivationFailures(True);
  end;
{$ENDIF}
  FFramebuffer.Free;
  FMemoryViewer.Free;
{$IFNDEF EDITOR}
  if GLVendor = dglATI then
  begin
    SetIgnoreContextActivationFailures(SavedIgnore);
    vUseDeleteContext := True;
  end;
{$ENDIF}
  FPrimitiveCollection.Free;
  FPrimitives.CleanFree;
  FAvailablePrimitiveIndices.Free;
  FCustomMaterial.Destroy;
  FHiddenObjects.Free;
  FExcludedPlayers.Free;
  FIncludedPlayers.Free;
  FOverlayVertices.Free;
  inherited Destroy;
end;
{ @end $774388 }

{ @routine $774478 TXMiniMap_PopNullPrimIndex }
function TXMiniMap.PopNullPrimIndex: Integer;
begin
  if FAvailablePrimitiveIndices.Count > 0 then
  begin
    Result := FAvailablePrimitiveIndices.Pop;
    if (Result < 0) or (Result >= FPrimitives.Count) or Assigned(FPrimitives.List^[Result]) then
      Result := FPrimitives.Count;
  end
  else Result := FPrimitives.Count;
end;
{ @end $774478 }

{ @routine $7744C0 TXMiniMap_PushNullPrimIndex }
procedure TXMiniMap.PushNullPrimIndex(Index: Integer);
begin
  FAvailablePrimitiveIndices.Push(Index);
end;
{ @end $7744C0 }

{ @routine $7744CC TXMiniMap_AddPrimitive }
function TXMiniMap.AddPrimitive(Name: AnsiString): TXPrimitive;
var
  Item: TXMMPrimitiveItem;
  Index: Integer;
begin
  Result := nil;
  Item := FPrimitiveCollection.GetItemByName(Name);
  if Assigned(Item) then
  begin
    Result := TXPrimitive.Create;
    Result.PrimitiveIndex := Item.Index;
    Index := PopNullPrimIndex;
    if (Index >= 0) and (Index < FPrimitives.Count) and (FPrimitives.List^[Index] = nil) then
    begin
      FPrimitives.List^[Index] := Result;
      Result.ListIndex := Index;
    end
    else
    begin
      FPrimitives.Add(Result);
      Result.ListIndex := FPrimitives.Count - 1;
    end;
  end;
end;
{ @end $7744CC }

{ @routine $774594 TXMiniMap_PrimitivesClear }
procedure TXMiniMap.PrimitivesClear;
begin
  FPrimitives.Clean;
  FAvailablePrimitiveIndices.Clear;
end;
{ @end $774594 }

{ @routine $7745B0 TXMiniMap_GetPrimitive }
function TXMiniMap.GetPrimitive(Index: Integer): TXPrimitive;
begin
  if (Index >= 0) and (Index < FPrimitives.Count) then Result := TXPrimitive(FPrimitives.List^[Index])
  else Result := nil;
end;
{ @end $7745B0 }

{ @routine $7745D0 TXMiniMap_GetPrimitivesCount }
function TXMiniMap.GetPrimitivesCount: Integer;
begin
  Result := FPrimitives.Count;
end;
{ @end $7745D0 }

{ @routine $7745DC TXMiniMap_RemovePrimitive }
procedure TXMiniMap.RemovePrimitive(Value: TXPrimitive);
var
  Index: Integer;
begin
  if Value <> nil then
    if (Value.ListIndex >= 0) and (Value.ListIndex < FPrimitives.Count) and
       (FPrimitives.List^[Value.ListIndex] = Value) then
      DeletePrimitive(Value.ListIndex)
    else
    begin
      Index := FPrimitives.IndexOf(Value);
      if (Index >= 0) and (Index < FPrimitives.Count) then DeletePrimitive(Index)
      else Value.Free;
    end;
end;
{ @end $7745DC }

{ @routine $774644 TXMiniMap_DeletePrimitive }
procedure TXMiniMap.DeletePrimitive(Index: Integer);
var
  Primitive: TObject;
begin
  if (Index >= 0) and (Index < FPrimitives.Count) then
  begin
    Primitive := TObject(FPrimitives.List^[Index]);
    FPrimitives.List^[Index] := nil;
    PushNullPrimIndex(Index);
    Primitive.Free;
  end;
end;
{ @end $774644 }

{ @routine $774678 TXMiniMap_DoProgress }
procedure TXMiniMap.DoProgress(const Times: TProgressTimes);
begin
  inherited DoProgress(Times);
  FPrimitiveDeltaTime := Times.DeltaTime;
  if GetFBOEnable or PBufferSupport then
  begin
    if FRenderTree <> nil then TXRenderTree(FRenderTree).FHorizon.UpdateHorizonTexture;
    if not FUpdate then
    begin
      if GLVendor = dglATI then
        if Pointer(FMemoryViewer) <> nil then
          try
            FMemoryViewer.Free;
            FMemoryViewer := TOSWMemoryViewer.Create(Self);
            FMemoryViewer.SetWidth(FTextureWidth);
            FMemoryViewer.SetHeight(FTextureHeight);
            FMemoryViewer.FBuffer.AmbientColor.SetColorVector(clrWhite);
            FMemoryViewer.FBuffer.SetFogEnable(False);
            FMemoryViewer.FBuffer.SetShadeModel(smSmooth);
          except
          end;
      RenderToMiniMap;
    end;
  end;
end;
{ @end $774678 }

{ @routine $774798 TXMiniMap_DoRender }
procedure TXMiniMap.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  CenterX, CenterY: Single;
  DrawMaterial: TOSWMaterial;
  Left, Top, Right, Bottom, DPIScale: Single;
  DepthTest, DepthWrite: Boolean;
  MapSize: Integer;
begin
  if FUseCustomMaterial then DrawMaterial := FCustomMaterial
  else DrawMaterial := Material;
  if RCI.IgnoreMaterials or (not DrawMaterial.GetTexture.IsHandleAllocated and not FUseCustomMaterial) or
     (RCI.ViewportSize.cx <= 0) or (RCI.ViewportSize.cy <= 0) or
     (FMapWidth <= 0) or (FMapHeight <= 0) or (FMiniMapZoom <= 0) then Exit;
  DepthTest := stDepthTest in RCI.States.EnabledStates;
  DepthWrite := RCI.States.DepthWriteMask;
  RCI.States.Disable(stDepthTest);
  RCI.States.SetDepthWriteMask(False);
  DrawMaterial.Apply(RCI);
  repeat
    if FAlphaChannel <> 1 then RCI.States.SetGLMaterialAlphaChannel($404, FAlphaChannel);
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
    if RCI.PixelsPerInch = 96 then DPIScale := 1
    else DPIScale := RCI.PixelsPerInch / 96;
    glScalef(2 / RCI.ViewportSize.cx, 2 / RCI.ViewportSize.cy, 1);
    glTranslatef(GetAlignX * DPIScale - RCI.ViewportSize.cx * 0.5,
      RCI.ViewportSize.cy * 0.5 - GetAlignY * DPIScale, FPosition.FCoords[2]);
    if FRotation <> 0 then glRotatef(FRotation, 0, 0, 1);
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    Left := -FWidth * 0.5 * DPIScale;
    Right := FWidth * DPIScale + Left;
    Top := FHeight * 0.5 * DPIScale;
    Bottom := Top - FHeight * DPIScale;
    MapSize := MaxInteger(FMapWidth, FMapHeight);
    CenterX := (Scene.CurrentCamera.GetAbsolutePosition[0] + FMapWidth div 2) / FMapWidth;
    CenterY := 1 - (Scene.CurrentCamera.GetAbsolutePosition[2] + FMapHeight div 2) / FMapHeight;
    if FMapWidth / MapSize * FMiniMapZoom > 1 then
      CenterX := OSWGeometry.MaxFloat(OSWGeometry.MinFloat(CenterX, FMapWidth * 0.5 / MapSize + 0.5 - 0.5 / FMiniMapZoom),
        0.5 - FMapWidth * 0.5 / MapSize + 0.5 / FMiniMapZoom)
    else CenterX := 0.5;
    if FMapHeight / MapSize * FMiniMapZoom > 1 then
      CenterY := OSWGeometry.MaxFloat(OSWGeometry.MinFloat(CenterY, FMapHeight * 0.5 / MapSize + 0.5 - 0.5 / FMiniMapZoom),
        0.5 - FMapHeight * 0.5 / MapSize + 0.5 / FMiniMapZoom)
    else CenterY := 0.5;
    FMapCenterX := CenterX;
    FMapCenterY := CenterY;
    glBegin(7);
    glNormal3fv(@YVector);
    xglTexCoord2f(CenterX - 0.5 / FMiniMapZoom, CenterY - 0.5 / FMiniMapZoom);
    glVertex2f(Left, Bottom);
    xglTexCoord2f(0.5 / FMiniMapZoom + CenterX, CenterY - 0.5 / FMiniMapZoom);
    glVertex2f(Right, Bottom);
    xglTexCoord2f(0.5 / FMiniMapZoom + CenterX, 0.5 / FMiniMapZoom + CenterY);
    glVertex2f(Right, Top);
    xglTexCoord2f(CenterX - 0.5 / FMiniMapZoom, 0.5 / FMiniMapZoom + CenterY);
    glVertex2f(Left, Top);
    glEnd;
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
  until not DrawMaterial.UnApply(RCI);
  DoAdvRender(RCI);
  RCI.States.SetDepthWriteMask(DepthWrite);
  RCI.States.SetGLState(stDepthTest, DepthTest);
  if GetCount > 0 then Self.RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $774798 }

{ @routine $774CEC TXMiniMap_DoAdvRender }
procedure TXMiniMap.DoAdvRender(var RCI: TRenderContextInfo);
begin
  if (not RCI.IgnoreMaterials) and (FWidth > 0) and (FHeight > 0) then
  begin
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
    glScalef(2 / FWidth, 2 / FHeight, 1);
    glViewport(OSWGeometry.Round(FPosition.FCoords[0]), OSWGeometry.Round(-FPosition.FCoords[1]),
      OSWGeometry.Round(FWidth), OSWGeometry.Round(FHeight));
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    DoPrmRender(RCI);
    DoFOWRender(RCI);
    DoFrmRender(RCI);
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
    glViewport(0, 0, RCI.ViewportSize.cx, RCI.ViewportSize.cy);
  end;
end;
{ @end $774CEC }

{ @routine $774DE8 TXMiniMap_DoFOWRender }
procedure TXMiniMap.DoFOWRender(var RCI: TRenderContextInfo);
var
  FirstPoint, LastPoint, DirectionVector, WidthVector, HeightVector: TTexPoint;
  OppositeWidth, OppositeHeight, Corner1, Corner2, Corner3, Corner4: TTexPoint;
  StartColumn, StartRow, EndColumn, EndRow, CellScreenWidth, CellScreenHeight: Single;
  MapLeft, MapTop, CellWidth, CellHeight, Scale, OffsetX, OffsetY, HalfZoom: Single;
  ColorMaterialFace, ColorMaterialMode: Cardinal;
  TextureEnabled, LightingEnabled, BlendingEnabled, ColorMaterialEnabled: Boolean;
  CurrentColor: TVector;
  LineOfSight: TLOSData;
  CellIndex: Integer;
  Fog: TOSWFOWRender;
  EndCell: Integer;
begin
  if (TXRenderTree(FRenderTree) = nil) or not TXRenderTree(FRenderTree).GetFOWEnable or
    (TXRenderTree(FRenderTree).FFogOfWar.FLineOfSight.FCount = 0) or
    not TXRenderTree(FRenderTree).FFogOfWar.FBuildReady or
    (FMapWidth <= 0) or (FMapHeight <= 0) or (FWidth <= 0) or (FHeight <= 0) then Exit;
  Fog := TXRenderTree(FRenderTree).FFogOfWar;
  LineOfSight := Fog.FLineOfSight;
  if (LineOfSight.FWidth <= 0) or (LineOfSight.FHeight <= 0) then Exit;
  if FOverlayVertices = nil then
  begin
    FOverlayVertices := TTexPointList.Create;
    FOverlayVertices.ReleaseOnClear := False;
    FOverlayVertices.SetResetsMemory(False);
  end;
  FOverlayVertices.Clear;
  Scale := OSWGeometry.MinFloat(FWidth / FMapWidth, FHeight / FMapHeight);
  HalfZoom := FMiniMapZoom * 0.5;
  OffsetX := (FMapCenterX - 0.5) * FWidth * FMiniMapZoom / Scale;
  OffsetY := (0.5 - FMapCenterY) * FHeight * FMiniMapZoom / Scale;
  MapLeft := -FMapWidth * 0.5;
  MapTop := -FMapHeight * 0.5;
  CellWidth := FMapWidth / LineOfSight.FWidth;
  CellHeight := FMapHeight / LineOfSight.FHeight;
  CellScreenWidth := FWidth / LineOfSight.FWidth * HalfZoom;
  CellScreenHeight := FHeight / LineOfSight.FHeight * HalfZoom;
  DirectionVector.S := 1;
  DirectionVector.T := 0;
  WidthVector.S := DirectionVector.T * CellScreenWidth;
  WidthVector.T := DirectionVector.S * CellScreenWidth;
  HeightVector.S := -DirectionVector.S * CellScreenHeight;
  HeightVector.T := DirectionVector.T * CellScreenHeight;
  OppositeWidth.S := -WidthVector.S;
  OppositeWidth.T := -WidthVector.T;
  OppositeHeight.S := -HeightVector.S;
  OppositeHeight.T := -HeightVector.T;
  Corner1.S := WidthVector.S + HeightVector.S;
  Corner1.T := WidthVector.T + HeightVector.T;
  Corner2.S := HeightVector.S + OppositeWidth.S;
  Corner2.T := HeightVector.T + OppositeWidth.T;
  Corner3.S := OppositeWidth.S + OppositeHeight.S;
  Corner3.T := OppositeWidth.T + OppositeHeight.T;
  Corner4.S := WidthVector.S + OppositeHeight.S;
  Corner4.T := WidthVector.T + OppositeHeight.T;
  glGetFloatv($B00, @CurrentColor);
  TextureEnabled := stTexture2D in RCI.States.EnabledStates;
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  BlendingEnabled := stBlend in RCI.States.EnabledStates;
  ColorMaterialEnabled := stColorMaterial in RCI.States.EnabledStates;
  ColorMaterialFace := RCI.States.ColorMaterialFace;
  ColorMaterialMode := RCI.States.ColorMaterialMode;
  glColor4fv(@Fog.FFOWColor);
  RCI.States.Disable(stTexture2D);
  RCI.States.Disable(stLighting);
  RCI.States.Disable(stBlend);
  RCI.States.SetGLColorMaterial($408, $1602);
  RCI.States.Enable(stColorMaterial);
  CellIndex := 0;
  while CellIndex < LineOfSight.FCount do
  begin
    EndCell := LineOfSight.FCells^[CellIndex].FEndIndex;
    if LineOfSight.FCells^[CellIndex].FVisibility = 0 then
    begin
      StartColumn := (CellIndex mod LineOfSight.FWidth + 0.5) * CellWidth + MapLeft;
      StartRow := (CellIndex div LineOfSight.FWidth + 0.5) * CellHeight + MapTop;
      EndColumn := (EndCell mod LineOfSight.FWidth + 0.5) * CellWidth + MapLeft;
      EndRow := (EndCell div LineOfSight.FWidth + 0.5) * CellHeight + MapTop;
      FirstPoint.S := (StartColumn * FMiniMapZoom - OffsetX) * Scale;
      FirstPoint.T := (-StartRow * FMiniMapZoom + OffsetY) * Scale;
      LastPoint.S := (EndColumn * FMiniMapZoom - OffsetX) * Scale;
      LastPoint.T := (-EndRow * FMiniMapZoom + OffsetY) * Scale;
      FOverlayVertices.Add(FirstPoint.S + Corner1.S, FirstPoint.T + Corner1.T);
      FOverlayVertices.Add(FirstPoint.S + Corner2.S, FirstPoint.T + Corner2.T);
      FOverlayVertices.Add(LastPoint.S + Corner3.S, LastPoint.T + Corner3.T);
      FOverlayVertices.Add(LastPoint.S + Corner4.S, LastPoint.T + Corner4.T);
    end;
    if EndCell < CellIndex then Inc(CellIndex)
    else CellIndex := EndCell + 1;
  end;
  if FOverlayVertices.Count > 0 then
  begin
    glEnableClientState($8074);
    glVertexPointer(2, $1406, 0, FOverlayVertices.FList);
    if GL_EXT_compiled_vertex_array and Assigned(glLockArraysEXT) and Assigned(glUnlockArraysEXT) then
      glLockArraysEXT(0, FOverlayVertices.Count);
    glDrawArrays(7, 0, FOverlayVertices.Count);
    if GL_EXT_compiled_vertex_array and Assigned(glLockArraysEXT) and Assigned(glUnlockArraysEXT) then
      glUnlockArraysEXT;
    glDisableClientState($8074);
  end;
  RCI.States.SetGLState(stColorMaterial, ColorMaterialEnabled);
  RCI.States.SetGLColorMaterial(ColorMaterialFace, ColorMaterialMode);
  RCI.States.SetGLState(stBlend, BlendingEnabled);
  RCI.States.SetGLState(stLighting, LightingEnabled);
  RCI.States.SetGLState(stTexture2D, TextureEnabled);
  glColor4fv(@CurrentColor);
end;
{ @end $774DE8 }

{ @routine $775428 TXMiniMap_DoPrmRender }
procedure TXMiniMap.DoPrmRender(var RCI: TRenderContextInfo);
var
  I, LastIndex: Integer;
  Primitive: TXPrimitive;
  Item: TXMMPrimitiveItem;
  CenterPoint, WidthVector, HeightVector, OppositeWidth, OppositeHeight: TTexPoint;
  UnreferencedPoints: array[0..1] of TTexPoint;
  Scale, UnreferencedScale, HalfWidth, HalfHeight, OffsetX, OffsetY, HalfZoom: Single;
  UnreferencedPoint: TTexPoint;
begin
  if (FPrimitives.Count = 0) or (FMapWidth <= 0) or (FMapHeight <= 0) or (FWidth <= 0) or (FHeight <= 0) then Exit;
  Scale := OSWGeometry.MinFloat(FWidth / FMapWidth, FHeight / FMapHeight);
  HalfZoom := FMiniMapZoom * 0.5;
  OffsetX := (FMapCenterX - 0.5) * FWidth * FMiniMapZoom / Scale;
  OffsetY := (0.5 - FMapCenterY) * FHeight * FMiniMapZoom / Scale;
  FPrimitiveCollection.Material.Apply(RCI);
  glBegin(7);
  glNormal3fv(@YVector);
  LastIndex := FPrimitives.Count - 1;
  for I := FPrimitives.Count - 1 downto 0 do
  begin
    Primitive := TXPrimitive(FPrimitives.List^[I]);
    if Primitive = nil then
    begin
      if FAvailablePrimitiveIndices.Count = 0 then PushNullPrimIndex(I);
      if (LastIndex = I) and (LastIndex > 0) then LastIndex := LastIndex - 1;
      Continue;
    end;
    if not Primitive.Visible or (Primitive.IsBlinkMode and (Primitive.BlinkCount mod 2 <> 0)) then Continue;
    Primitive.DoProgress(FPrimitiveDeltaTime);
    Item := FPrimitiveCollection.GetItem(Primitive.PrimitiveIndex);
    if not Assigned(Item) then Continue;
    if Item.NoZoom then
    begin
      HalfWidth := Item.Width * 0.5;
      HalfHeight := Item.Height * 0.5;
    end
    else
    begin
      HalfWidth := Item.Width * HalfZoom;
      HalfHeight := Item.Height * HalfZoom;
    end;
    CenterPoint.S := (Primitive.X * FMiniMapZoom - OffsetX) * Scale;
    CenterPoint.T := (-Primitive.Y * FMiniMapZoom + OffsetY) * Scale;
    WidthVector.S := Primitive.DirectionY * HalfWidth;
    WidthVector.T := Primitive.DirectionX * HalfWidth;
    HeightVector.S := -Primitive.DirectionX * HalfHeight;
    HeightVector.T := Primitive.DirectionY * HalfHeight;
    OppositeWidth.S := -WidthVector.S;
    OppositeWidth.T := -WidthVector.T;
    OppositeHeight.S := -HeightVector.S;
    OppositeHeight.T := -HeightVector.T;
    xglTexCoord2f(Item.Left, 1 - Item.Bottom);
    glVertex2f(WidthVector.S + HeightVector.S + CenterPoint.S, WidthVector.T + HeightVector.T + CenterPoint.T);
    xglTexCoord2f(Item.Right, 1 - Item.Bottom);
    glVertex2f(HeightVector.S + OppositeWidth.S + CenterPoint.S, HeightVector.T + OppositeWidth.T + CenterPoint.T);
    xglTexCoord2f(Item.Right, 1 - Item.Top);
    glVertex2f(OppositeWidth.S + OppositeHeight.S + CenterPoint.S, OppositeWidth.T + OppositeHeight.T + CenterPoint.T);
    xglTexCoord2f(Item.Left, 1 - Item.Top);
    glVertex2f(WidthVector.S + OppositeHeight.S + CenterPoint.S, WidthVector.T + OppositeHeight.T + CenterPoint.T);
  end;
  glEnd;
  FPrimitiveCollection.Material.UnApply(RCI);
  if (FPrimitives.Count > 0) and (FPrimitives.Count - 1 > LastIndex) then
    if LastIndex = 0 then
    begin
      FPrimitives.Count := 0;
      FAvailablePrimitiveIndices.SetCount(0);
    end
    else if FAvailablePrimitiveIndices.Count = 0 then FPrimitives.Count := LastIndex + 1;
end;
{ @end $775428 }

{ @routine $775800 TXMiniMap_DoFrmRender }
procedure TXMiniMap.DoFrmRender(var RCI: TRenderContextInfo);
var
  Quad: TQuad;
  OffsetX, OffsetY, Scale: Single;
  I: Integer;
begin
  if (not FFrustumVisible) or (FMapWidth <= 0) or (FMapHeight <= 0) or (FWidth <= 0) or (FHeight <= 0) then Exit;
  Quad := FVisibleQuad;
  OffsetX := FMapCenterX - 0.5;
  OffsetY := 0.5 - FMapCenterY;
  OffsetX := OffsetX * FWidth * FMiniMapZoom;
  OffsetY := OffsetY * FHeight * FMiniMapZoom;
  Scale := OSWGeometry.MinFloat(FWidth / FMapWidth, FHeight / FMapHeight);
  for I := 0 to 3 do
  begin
    ScaleVector(Quad[I], FMiniMapZoom);
    Quad[I][0] := Quad[I][0] - OffsetX / Scale;
    Quad[I][2] := -Quad[I][2] + OffsetY / Scale;
    Quad[I][0] := Quad[I][0] * Scale;
    Quad[I][2] := Quad[I][2] * Scale;
  end;
  FFrustumLine.SetupLineStyle(RCI);
  glBegin(1);
  glNormal3fv(@YVector);
  for I := 0 to 3 do
  begin
    glVertex2f(Quad[I][0], Quad[I][2]);
    glVertex2f(Quad[(I + 1) mod 4][0], Quad[(I + 1) mod 4][2]);
  end;
  glEnd;
  FFrustumLine.RestoreLineStyle(RCI);
end;
{ @end $775800 }

{ @routine $775968 TXMiniMap_SetFrustumLineStyle }
procedure TXMiniMap.SetFrustumLineStyle(Value: TOSWLineBase);
begin
  FFrustumLine.Assign(Value);
end;
{ @end $775968 }

{ @routine $775974 TXMiniMap_LoadFromFile }
procedure TXMiniMap.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $775974 }

{ @routine $7759D4 TXMiniMap_LoadFromStream }
procedure TXMiniMap.LoadFromStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      SetTextureWidth(Node.ReadAsInteger('ImageWidth', 256));
      SetTextureHeight(Node.ReadAsInteger('ImageHeight', 256));
      FFrustumVisible := Node.ReadAsBoolean('FrustumVisible', False);
      SetWidth(Node.ReadAsSingle('Width', 256));
      SetHeight(Node.ReadAsSingle('Height', 256));
      FVAlign := TOSWVAlign(GetEnumByName(cTOSWVAlign, Node.ReadAsString('VAlign', ''), Ord(FVAlign)));
      FHAlign := TOSWHAlign(GetEnumByName(cTOSWHAlign, Node.ReadAsString('HAlign', ''), Ord(FHAlign)));
      FPosition.SetAsVector(Node.ReadAsVector('Position', NullHmgVector, 4));
      SetVisible(Node.ReadAsBoolean('Visible', False));
      FFrustumLine.LoadFromStruct(Node.GetChild('FrustumLineStyle'));
      FPrimitiveCollection.LoadFromStruct(Node.GetChild('PrimitiveCollection'));
    end;
    Parser.Free;
  end;
end;
{ @end $7759D4 }

procedure TXMiniMap.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXMiniMap.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Node := Parser.AddSection(nil, '', '', '');
    Node.WriteAsInteger('ImageWidth', FTextureWidth);
    Node.WriteAsInteger('ImageHeight', FTextureHeight);
    Node.WriteAsBoolean('FrustumVisible', FFrustumVisible);
    Node.WriteAsSingle('Width', Width);
    Node.WriteAsSingle('Height', Height);
    Node.WriteAsString('VAlign', cTOSWVAlign[FVAlign]);
    Node.WriteAsString('HAlign', cTOSWHAlign[FHAlign]);
    Node.WriteAsVector('Position', FPosition.FCoords, 4);
    Node.WriteAsBoolean('Visible', Visible);
    FFrustumLine.SaveToStruct(Node.AddChild('FrustumLineStyle'));
    FPrimitiveCollection.SaveToStruct(Node.AddChild('PrimitiveCollection'));
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXMiniMap.SaveToBinStram(Stream: TStream);
var
  Value: Single;
  Flag: Boolean;
  Pattern: Word;
begin
  if Stream <> nil then
  begin
    Stream.Write(FTextureWidth, SizeOf(FTextureWidth));
    Stream.Write(FTextureHeight, SizeOf(FTextureHeight));
    Stream.Write(FFrustumVisible, SizeOf(FFrustumVisible));
    Value := Width;
    Stream.Write(Value, SizeOf(Value));
    Value := Height;
    Stream.Write(Value, SizeOf(Value));
    Stream.Write(FVAlign, SizeOf(FVAlign));
    Stream.Write(FHAlign, SizeOf(FHAlign));
    Value := FPosition.X;
    Stream.Write(Value, SizeOf(Value));
    Value := FPosition.Y;
    Stream.Write(Value, SizeOf(Value));
    Value := FPosition.Z;
    Stream.Write(Value, SizeOf(Value));
    Flag := Visible;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := FFrustumLine.AntiAliased;
    Stream.Write(Flag, SizeOf(Flag));
    Value := FFrustumLine.LineColor.Red;
    Stream.Write(Value, SizeOf(Value));
    Value := FFrustumLine.LineColor.Green;
    Stream.Write(Value, SizeOf(Value));
    Value := FFrustumLine.LineColor.Blue;
    Stream.Write(Value, SizeOf(Value));
    Value := FFrustumLine.LineColor.Alpha;
    Stream.Write(Value, SizeOf(Value));
    Pattern := FFrustumLine.LinePattern;
    Stream.Write(Pattern, SizeOf(Pattern));
    Value := FFrustumLine.LineWidth;
    Stream.Write(Value, SizeOf(Value));
    Flag := FFrustumLine.Visible;
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FMiniMapZoom, SizeOf(FMiniMapZoom));
  end;
end;

procedure TXMiniMap.LoadFromBinStream(Stream: TStream);
var
  Value: Single;
  Flag: Boolean;
  Pattern: Word;
begin
  if Stream <> nil then
  begin
    Stream.Read(FTextureWidth, SizeOf(FTextureWidth));
    Stream.Read(FTextureHeight, SizeOf(FTextureHeight));
    Stream.Read(FFrustumVisible, SizeOf(FFrustumVisible));
    Stream.Read(Value, SizeOf(Value));
    Width := Value;
    Stream.Read(Value, SizeOf(Value));
    Height := Value;
    Stream.Read(FVAlign, SizeOf(FVAlign));
    Stream.Read(FHAlign, SizeOf(FHAlign));
    Stream.Read(Value, SizeOf(Value));
    FPosition.X := Value;
    Stream.Read(Value, SizeOf(Value));
    FPosition.Y := Value;
    Stream.Read(Value, SizeOf(Value));
    FPosition.Z := Value;
    Stream.Read(Flag, SizeOf(Flag));
    Visible := Flag;
    Stream.Read(Flag, SizeOf(Flag));
    FFrustumLine.AntiAliased := Flag;
    Stream.Read(Value, SizeOf(Value));
    FFrustumLine.LineColor.Red := Value;
    Stream.Read(Value, SizeOf(Value));
    FFrustumLine.LineColor.Green := Value;
    Stream.Read(Value, SizeOf(Value));
    FFrustumLine.LineColor.Blue := Value;
    Stream.Read(Value, SizeOf(Value));
    FFrustumLine.LineColor.Alpha := Value;
    Stream.Read(Pattern, SizeOf(Pattern));
    FFrustumLine.LinePattern := Pattern;
    Stream.Read(Value, SizeOf(Value));
    FFrustumLine.LineWidth := Value;
    Stream.Read(Flag, SizeOf(Flag));
    FFrustumLine.Visible := Flag;
    Stream.Read(FMiniMapZoom, SizeOf(FMiniMapZoom));
  end;
end;

{ @routine $775CB0 TXMiniMap_LoadCustomMaterialFromTextFile }
procedure TXMiniMap.LoadCustomMaterialFromTextFile(const filename: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(filename) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(filename);
    if Assigned(Parser.GetSection(0)) then
      FCustomMaterial.LoadFromStruct(Parser.GetSection(0).GetChild('Material'));
    Parser.Destroy;
  end;
end;
{ @end $775CB0 }

{ @routine $775D28 TXMiniMap_LoadCustomTextureFromImageFile }
procedure TXMiniMap.LoadCustomTextureFromImageFile(const FileName: AnsiString);
begin
  if FileStreamExists(FileName) then
  begin
    if IsDDSFileName(FileName) then
    begin
      if FCustomMaterial.GetTexture.GetImageClassName <> AnsiString(TOSWDDSImage.ClassName) then
        FCustomMaterial.GetTexture.SetImageClassName(TOSWDDSImage.ClassName);
    end
    else if FCustomMaterial.GetTexture.GetImageClassName <> AnsiString(TOSWPicFileImage.ClassName) then
      FCustomMaterial.GetTexture.SetImageClassName(TOSWPicFileImage.ClassName);
    FCustomMaterial.GetTexture.Image.LoadFromFile(FileName);
    FCustomMaterial.GetTexture.SetDisabled(False);
  end
  else FCustomMaterial.GetTexture.SetDisabled(True);
end;
{ @end $775D28 }

{ @routine $775F00 TXMiniMap_GetAlignX }
function TXMiniMap.GetAlignX: Single;
begin
  Result := 0;
  if FHAlign = halLeft then
    Result := OSWGeometry.Round(FWidth) div 2 + FPosition.FCoords[0]
  else if FHAlign = halMiddle then
    Result := Scene.CurrentBuffer.Width div 2 + FPosition.FCoords[0]
  else if FHAlign = halRight then
    Result := Scene.CurrentBuffer.Width - OSWGeometry.Round(FWidth) div 2 + FPosition.FCoords[0];
end;
{ @end $775F00 }

{ @routine $775FA0 TXMiniMap_GetAlignY }
function TXMiniMap.GetAlignY: Single;
begin
  Result := 0;
  if FVAlign = valTop then
    Result := OSWGeometry.Round(FHeight) div 2 + FPosition.FCoords[1]
  else if FVAlign = valMiddle then
    Result := Scene.CurrentBuffer.Height div 2 + FPosition.FCoords[1]
  else if FVAlign = valBottom then
    Result := Scene.CurrentBuffer.Height - OSWGeometry.Round(FHeight) div 2 + FPosition.FCoords[1];
end;
{ @end $775FA0 }

{ @routine $776040 TXMiniMap_MouseXToTerrainX }
function TXMiniMap.MouseXToTerrainX(X: Integer): Single;
var
  HorizontalOffset, VerticalOffset, Scale, Left, Position: Single;
  MapSize: Integer;
begin
  Scale := OSWGeometry.MinFloat(FWidth / FMapWidth, FHeight / FMapHeight);
  MapSize := MaxInteger(FMapWidth, FMapHeight);
  Left := GetAlignX - FWidth / 2.0;
  HorizontalOffset := FMapCenterX - 0.5;
  HorizontalOffset := MapSize * HorizontalOffset;
  Position := (X - Left - FWidth / 2.0) / Scale;
  Position := Position / FMiniMapZoom + HorizontalOffset;
  Result := Position;
end;
{ @end $776040 }

{ @routine $776118 TXMiniMap_MouseYToTerrainY }
function TXMiniMap.MouseYToTerrainY(Y: Integer): Single;
var
  HorizontalOffset, VerticalOffset, Scale, Top, Position: Single;
  MapSize: Integer;
begin
  Scale := OSWGeometry.MinFloat(FWidth / FMapWidth, FHeight / FMapHeight);
  MapSize := MaxInteger(FMapWidth, FMapHeight);
  Top := GetAlignY - FHeight / 2.0;
  VerticalOffset := 0.5 - FMapCenterY;
  VerticalOffset := MapSize * VerticalOffset;
  Position := (Y - Top - FHeight / 2.0) / Scale;
  Position := Position / FMiniMapZoom + VerticalOffset;
  Result := Position;
end;
{ @end $776118 }

{ @routine $7761F0 TXMiniMap_SetRenderTree }
procedure TXMiniMap.SetRenderTree(Value: TObject);
begin
  if Value is TXRenderTree then
    FRenderTree := Value
  else
    FRenderTree := nil;
end;
{ @end $7761F0 }

{ @routine $77621C TXMiniMap_PrepareUnvisibleObjects }
procedure TXMiniMap.PrepareUnvisibleObjects;
var
  Player: TXPlayer;
  PlayerIndex, ObjectIndex: Integer;
  InIncludeList, InExcludeList: Boolean;
  GameObject: TXGameObject;
begin
  FHiddenObjects.Clear;
  if (FIncludedPlayers.Count > 0) or (FExcludedPlayers.Count > 0) then
    for PlayerIndex := 0 to gProject.FPlayers.Count - 1 do
    begin
      Player := gProject.FPlayers.GetPlayer(PlayerIndex);
      InIncludeList := FIncludedPlayers.IndexOf(LowerCase(Player.FCurrentPlayerName)) > -1;
      InExcludeList := FExcludedPlayers.IndexOf(LowerCase(Player.FCurrentPlayerName)) > -1;
      if (FIncludedPlayers.Count > 0) and InIncludeList then Continue;
      if (FExcludedPlayers.Count > 0) and not InExcludeList then Continue;
      for ObjectIndex := 0 to Player.CountOfGameObject - 1 do
      begin
        GameObject := Player.GetGameObject(ObjectIndex);
        if GameObject.FVisible then
        begin
          FHiddenObjects.Add(GameObject);
          TOSWBaseSceneObject(GameObject).SetVisible(False);
          if (GameObject.FDecal <> nil) and GameObject.FDecal.FVisible then
          begin
            FHiddenObjects.Add(GameObject.FDecal);
            TOSWBaseSceneObject(GameObject.FDecal).SetVisible(False);
          end;
        end;
      end;
    end;
end;
{ @end $77621C }

{ @routine $7763B4 TXMiniMap_RestoreUnvisibleObjects }
procedure TXMiniMap.RestoreUnvisibleObjects;
var
  I: Integer;
begin
  for I := 0 to FHiddenObjects.Count - 1 do
    TOSWBaseSceneObject(FHiddenObjects.List^[I]).SetVisible(True);
  FHiddenObjects.Clear;
end;
{ @end $7763B4 }

{ @routine $7763F0 TXMiniMap_PBufferSupport }
function TXMiniMap.PBufferSupport: Boolean;
begin
  {$IFDEF LINUX}
  Result := False;
  {$ELSE}
  Result := WGL_ARB_pbuffer;
  {$ENDIF}
end;
{ @end $7763F0 }

{ @routine $7763F8 TXPrimitive_Create }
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
  DirectionX := 1;
  DirectionY := 0;
  ListIndex := -1;
end;
{ @end $7763F8 }

{ @routine $776464 TXPrimitive_SetPosition }
procedure TXPrimitive.SetPosition(X, Y: Single);
begin
  Self.X := X;
  Self.Y := Y;
end;
{ @end $776464 }

{ @routine $776478 TXPrimitive_SetDirection }
procedure TXPrimitive.SetDirection(X, Y: Single);
begin
  DirectionX := X;
  DirectionY := Y;
end;
{ @end $776478 }

{ @routine $77648C TXPrimitive_BeginBlink }
procedure TXPrimitive.BeginBlink(Interval: Single; Count: Integer);
begin
  if BlinkInterval <= 0 then
  begin
    BlinkInterval := Interval;
    BlinkCount := Count;
    BlinkElapsed := 0;
  end;
end;
{ @end $77648C }

{ @routine $7764B8 TXPrimitive_StopBlink }
procedure TXPrimitive.StopBlink;
begin
  BlinkInterval := -1;
  BlinkCount := 0;
end;
{ @end $7764B8 }

{ @routine $7764C8 TXPrimitive_DoProgress }
procedure TXPrimitive.DoProgress(DeltaTime: Single);
begin
  if IsBlinkMode then
  begin
    BlinkElapsed := BlinkElapsed + DeltaTime;
    if BlinkElapsed > BlinkInterval then
    begin
      BlinkElapsed := 0;
      Dec(BlinkCount);
    end;
  end;
end;
{ @end $7764C8 }

{ @routine $7764FC TXPrimitive_IsBlinkMode }
function TXPrimitive.IsBlinkMode: Boolean;
begin
  Result := (BlinkCount > 0) and (BlinkInterval > 0);
end;
{ @end $7764FC }

// @unit-finalization $77651C
initialization
end.
