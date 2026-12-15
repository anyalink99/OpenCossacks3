unit XHorizonRender;
interface
uses XTerrainBorders, Classes, OSWScene, OSWState, XMath, XHeightField, XSpacePartition, XPlayer, OSWTexture;
type
  TXHorizonRender = class(TOSWBaseSceneObject) // @size $120
  public
    FVisibleQuad: TQuad; // @offset $A0
    FFarQuad: TQuad; // @offset $D0
    FRenderTree: TOSWBaseSceneObject; // @offset $100
    FEnabled: Boolean; // @offset $104
    FFogCorrecting: Boolean; // @offset $105
    FGroundProxy: TOSWDirectOpenGL; // @offset $108
    FObjectProxy: TOSWDirectOpenGL; // @offset $10C
    FStretchBrushProxy: TOSWDirectOpenGL; // @offset $110
    FGroupOverlayProxy: TOSWDirectOpenGL; // @offset $114
    FPlayers: TXPlayers; // @offset $118
    FBorders: TXTerrainBorders; // @offset $11C
    constructor Create(AOwner: TComponent); override; // @addr $777A44 @slot $2C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $777B98 @slot $98
    procedure HFDirectRender(Sender: TObject; var RCI: TRenderContextInfo); // @addr $777DCC
    procedure SPDirectRender(Sender: TObject; var RCI: TRenderContextInfo); // @addr $777EFC
    procedure SBDirectRender(Sender: TObject; var RCI: TRenderContextInfo); // @addr $777FE0
    procedure GDDirectRender(Sender: TObject; var RCI: TRenderContextInfo); // @addr $778058
    function IsHorizonTextureRenderNeeded: Boolean; // @addr $77808C
    function GetSpacePartition: TXSpacePartition; // @addr $777A20
    function GetHeightField: TXHeightField; // @addr $777A30
    procedure ApplyProjectionMatrix(var RCI: TRenderContextInfo); // @addr $777C80
    function GetHWidth: Single; // @addr $777D34
    function GetHHeight: Single; // @addr $777D80
    procedure SetRenderTree(Value: TOSWBaseSceneObject); // @addr $7778D4
    function GetHDepthOfView: Single; // @addr $777CD0
    procedure RenderToHorizonTexture; // @addr $7780D4
    procedure UpdateHorizonTexture; // @addr $778268
    procedure DoRenderPlayers(var RCI: TRenderContextInfo); // @unbound
  published
    property RenderTree: TOSWBaseSceneObject read FRenderTree write SetRenderTree;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property HeightField: TXHeightField read GetHeightField;
    property Enabled: Boolean read FEnabled write FEnabled;
    property FogCorrecting: Boolean read FFogCorrecting write FFogCorrecting;
    property Players: TXPlayers read FPlayers write FPlayers;
    property TerrainBorders: TXTerrainBorders read FBorders;
  end;
implementation

uses OSWGeometry, OSWMisc, XRenderer, XTerrainData, OSWOpenGL, OSWXOpenGL, XMiniMap, XTerrain,
  XStretchBrush, XSelectionBrush, XGroupDataViewer, XShadowMap, XLightShader, XGroup, XGameObject, XTypes, OSWCadencer;

{ @routine $7778D4 TXHorizonRender_SetRenderTree }
procedure TXHorizonRender.SetRenderTree(Value: TOSWBaseSceneObject);
begin
  FRenderTree := Value;
  FObjectProxy.FDirection.Assign(GetSpacePartition.FDirection);
  FObjectProxy.FUp.Assign(GetSpacePartition.FUp);
  FObjectProxy.FPosition.Assign(GetSpacePartition.FPosition);
  FGroundProxy.FDirection.Assign(GetHeightField.FDirection);
  FGroundProxy.FUp.Assign(GetHeightField.FUp);
  FGroundProxy.FPosition.Assign(GetHeightField.FPosition);
  FStretchBrushProxy.FDirection.Assign(TXRenderTree(FRenderTree).FStretchBrush.FDirection);
  FStretchBrushProxy.FUp.Assign(TXRenderTree(FRenderTree).FStretchBrush.FUp);
  FStretchBrushProxy.FPosition.Assign(TXRenderTree(FRenderTree).FStretchBrush.FPosition);
  FGroupOverlayProxy.FDirection.Assign(TXRenderTree(FRenderTree).FGroupDataViewer.FDirection);
  FGroupOverlayProxy.FUp.Assign(TXRenderTree(FRenderTree).FGroupDataViewer.FUp);
  FGroupOverlayProxy.FPosition.Assign(TXRenderTree(FRenderTree).FGroupDataViewer.FPosition);
end;
{ @end $7778D4 }

{ @routine $777A20 TXHorizonRender_GetSpacePartition }
function TXHorizonRender.GetSpacePartition: TXSpacePartition;
begin
  Result := TXRenderTree(FRenderTree).FSpacePartition;
end;
{ @end $777A20 }

{ @routine $777A30 TXHorizonRender_GetHeightField }
function TXHorizonRender.GetHeightField: TXHeightField;
begin
  Result := TXRenderTree(FRenderTree).FTerrain.FHeightField;
end;
{ @end $777A30 }

{ @routine $777A44 TXHorizonRender_Create }
constructor TXHorizonRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  FGroundProxy := TOSWDirectOpenGL(AddNewChild(TOSWDirectOpenGL));
  FGroundProxy.SetUseBuildList(False);
  FGroundProxy.OnRender := HFDirectRender;
  FObjectProxy := TOSWDirectOpenGL(AddNewChild(TOSWDirectOpenGL));
  FObjectProxy.SetUseBuildList(False);
  FObjectProxy.OnRender := SPDirectRender;
  FBorders := TXTerrainBorders(AddNewChild(TXTerrainBorders));
  FStretchBrushProxy := TOSWDirectOpenGL(AddNewChild(TOSWDirectOpenGL));
  FStretchBrushProxy.SetUseBuildList(False);
  FStretchBrushProxy.OnRender := SBDirectRender;
  FGroupOverlayProxy := TOSWDirectOpenGL(AddNewChild(TOSWDirectOpenGL));
  FGroupOverlayProxy.SetUseBuildList(False);
  FGroupOverlayProxy.OnRender := GDDirectRender;
  FRenderTree := nil;
  FEnabled := False;
  FFogCorrecting := True;
  FPlayers := nil;
end;
{ @end $777A44 }

{ @routine $777B98 TXHorizonRender_DoRender }
procedure TXHorizonRender.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  ShaderSuspended, TextureDisabled: Boolean;
  ShaderID: Integer;
  ShaderType: TXShaderType;
  Target: TXShaderTarget;
  DrawState: TDrawState;
begin
  if (not RCI.IgnoreMaterials) and FEnabled then
  begin
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    ApplyProjectionMatrix(RCI);
    glMatrixMode($1700);
    GetHeightField.ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
    DrawState := RCI.DrawState;
    RCI.DrawState := dsCustom;
    inherited DoRender(RCI, RenderSelf, RenderChildren);
    RCI.DrawState := DrawState;
    GetHeightField.ShadowMap.ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
    glMatrixMode($1701);
    glPopMatrix;
    glMatrixMode($1700);
    glClear($100);
  end;
end;
{ @end $777B98 }

procedure TXHorizonRender.DoRenderPlayers(var RCI: TRenderContextInfo);
var
  PlayerIndex, GroupIndex, ObjectIndex: Integer;
  Player: TXPlayer;
  Group: TXGroup;
  GameObject: TXGameObject;
  Position: TVector;
  Projection, ModelView, Combined: TMatrix;
  Planes: TFrustum;
  DrawState: TDrawState;
begin
  DrawState := RCI.DrawState;
  RCI.DrawState := dsPrinting;
  glGetFloatv($BA7, @Projection);
  glGetFloatv($BA6, @ModelView);
  Combined := MatrixMultiply(ModelView, Projection);
  Planes := ExtractFrustumFromModelViewProjection(Combined);
  for PlayerIndex := FPlayers.Count - 1 downto 0 do
  begin
    Player := FPlayers.GetPlayer(PlayerIndex);
    for GroupIndex := Player.FGroups.Count - 1 downto 0 do
    begin
      Group := Player.FGroups.GetItems(GroupIndex);
      for ObjectIndex := Group.GetCountGameObjects - 1 downto 0 do
      begin
        GameObject := Group.GetGameObject(ObjectIndex);
        if GameObject.FVisible then
        begin
          Position := GameObject.GetAbsolutePosition;
          if not IsPointClipped(Position, RCI.Frustum.Planes) and IsPointClipped(Position, Planes) then
          begin
            glPushMatrix;
            if ocTransformation in GameObject.FChanges then GameObject.RebuildMatrix;
            glMultMatrixf(GameObject.FMatrix);
            with TXSpaceChild(GameObject.FSpatialData) do
              if TXRenderTree(FRenderTree).FSpacePartition.FRenderStamp <> FRenderStamp then
              begin
                if GameObject.FMoveData.GetMovementMode <> mmNone then
                  GameObject.DoProgress(TOSWCadencer(Scene.Cadencer).GetProgressTimes);
                GameObject.DoRender(RCI, True, False);
                FRenderStamp := TXRenderTree(FRenderTree).FSpacePartition.FRenderStamp;
              end;
            glPopMatrix;
          end;
        end;
      end;
    end;
  end;
  RCI.DrawState := DrawState;
end;

{ @routine $777C80 TXHorizonRender_ApplyProjectionMatrix }
procedure TXHorizonRender.ApplyProjectionMatrix(var RCI: TRenderContextInfo);
var
  Bounds: TRectangle;
begin
  Bounds.Left := 0;
  Bounds.Top := 0;
  Bounds.Right := RCI.ViewportSize.cx;
  Bounds.Bottom := RCI.ViewportSize.cy;
  TOSWScene(RCI.Scene).CurrentCamera.ApplyProjection(Bounds, Bounds.Right,
    Bounds.Bottom, 96, GetHDepthOfView);
end;
{ @end $777C80 }

{ @routine $777CD0 TXHorizonRender_GetHDepthOfView }
function TXHorizonRender.GetHDepthOfView: Single;
var
  Data: TXTerrainData;
begin
  Data := GetHeightField.TerrainData;
  Result := Sqrt(Sqr(TerrainBorders.BorderSize) * 2) * 2 +
    Sqrt(Sqr(Data.Width) + Sqr(Data.Height));
end;
{ @end $777CD0 }

{ @routine $777D34 TXHorizonRender_GetHWidth }
function TXHorizonRender.GetHWidth: Single;
begin
  Result := GetHeightField.TerrainData.Width;
  if TerrainBorders.Enabled and TerrainBorders.FVisible then
    Result := TerrainBorders.BorderSize * 2 + Result;
end;
{ @end $777D34 }

{ @routine $777D80 TXHorizonRender_GetHHeight }
function TXHorizonRender.GetHHeight: Single;
begin
  Result := GetHeightField.TerrainData.Height;
  if TerrainBorders.Enabled and TerrainBorders.FVisible then
    Result := TerrainBorders.BorderSize * 2 + Result;
end;
{ @end $777D80 }

{ @routine $777DCC TXHorizonRender_HFDirectRender }
procedure TXHorizonRender.HFDirectRender(Sender: TObject; var RCI: TRenderContextInfo);
begin
  if (FRenderTree <> nil) and (not GetHeightField.ChangedFlag) and
    TXRenderTree(FRenderTree).FTerrain.FHeightField.FieldMaterial.GetTexture.IsHandleAllocated then
  begin
    if GetHeightField.ShadowMap.LightShader.Enabled and GetHeightField.ShadowMap.LightShader.GetGLSLSupport then
    begin
      GetHeightField.ShadowMap.LightShader.SetShaderTarget(stNon);
      RCI.States.ApplyShader(GetHeightField.ShadowMap.LightShader, @RCI, Self);
    end;
    GetHeightField.CacheMode := True;
    GetHeightField.BuildListMultTextureDepth(RCI);
    if GetHeightField.ShadowMap.LightShader.Enabled and GetHeightField.ShadowMap.LightShader.GetGLSLSupport then
      RCI.States.UnApplyShader(GetHeightField.ShadowMap.LightShader, @RCI);
  end;
end;
{ @end $777DCC }

{ @routine $777EFC TXHorizonRender_SPDirectRender }
procedure TXHorizonRender.SPDirectRender(Sender: TObject; var RCI: TRenderContextInfo);
begin
  if FRenderTree <> nil then
  begin
    if GetHeightField.ShadowMap.LightShader.Enabled and GetHeightField.ShadowMap.LightShader.GetGLSLSupport then
    begin
      GetHeightField.ShadowMap.LightShader.SetShaderTarget(stNon);
      RCI.States.ApplyShader(GetHeightField.ShadowMap.LightShader, @RCI, Self);
    end;
    GetSpacePartition.DoHorizonRender(RCI);
    if GetHeightField.ShadowMap.LightShader.Enabled and GetHeightField.ShadowMap.LightShader.GetGLSLSupport then
      RCI.States.UnApplyShader(GetHeightField.ShadowMap.LightShader, @RCI);
  end;
end;
{ @end $777EFC }

{ @routine $777FE0 TXHorizonRender_SBDirectRender }
procedure TXHorizonRender.SBDirectRender(Sender: TObject; var RCI: TRenderContextInfo);
begin
  if FRenderTree = nil then Exit;
  with TXRenderTree(FRenderTree) do
  begin
    if FStretchBrush.FVisible then
    begin
      if osIgnoreDepthBuffer in FStretchBrush.ObjectStyle then RCI.States.UnSetGLState(stDepthTest);
      FStretchBrush.DoRender(RCI, True, False);
      if osIgnoreDepthBuffer in FStretchBrush.ObjectStyle then RCI.States.SetGLState(stDepthTest);
    end;
    if FSelectionBrush.FVisible and (not FSelectionBrush.DrawInScreenSpace) then
      FSelectionBrush.Render(RCI);
  end;
end;
{ @end $777FE0 }

{ @routine $778058 TXHorizonRender_GDDirectRender }
procedure TXHorizonRender.GDDirectRender(Sender: TObject; var RCI: TRenderContextInfo);
begin
  if (FRenderTree <> nil) and TXRenderTree(FRenderTree).FGroupDataViewer.FVisible then
    TXRenderTree(FRenderTree).FGroupDataViewer.DoRender(RCI, False, False);
end;
{ @end $778058 }

{ @routine $77808C TXHorizonRender_IsHorizonTextureRenderNeeded }
function TXHorizonRender.IsHorizonTextureRenderNeeded: Boolean;
begin
  with TXRenderTree(FRenderTree) do
    Result := Self.FEnabled and (FTerrain.FHeightField.ChangedFlag or
      (not FTerrain.FHeightField.FieldMaterial.GetTexture.IsHandleAllocated));
end;
{ @end $77808C }

{ @routine $7780D4 TXHorizonRender_RenderToHorizonTexture }
procedure TXHorizonRender.RenderToHorizonTexture;
begin
  with TXRenderTree(FRenderTree) do
  begin
    try
      FTerrain.FHeightField.FieldMaterial.GetTexture.DestroyHandles;
      FTerrain.FHeightField.Framebuffer.DestroyHandle;
      FTerrain.FHeightField.PrepareHorizonMaterial;
      if not (FTerrain.FHeightField.GetHorizonFBOEnable and
          ((GLVendor <> dglNVIDIA) or (GLVersion > 212))) then
        FMiniMap.RenderToPBO(FTerrain.FHeightField.FieldMaterial.GetTexture,
          Scene.CurrentBuffer, nil, False, False)
      else
        FMiniMap.RenderToFBOPBO(FTerrain.FHeightField.FieldMaterial.GetTexture,
          FTerrain.FHeightField.Framebuffer, Scene.CurrentBuffer, nil, False, False);
    except
    end;
    try
      Scene.CurrentBuffer.NotifyChange(Scene.CurrentBuffer);
    except
    end;
    FTerrain.FHeightField.ChangedFlag := False;
    FMiniMap.Changed := False;
  end;
end;
{ @end $7780D4 }

{ @routine $778268 TXHorizonRender_UpdateHorizonTexture }
procedure TXHorizonRender.UpdateHorizonTexture;
begin
  if IsHorizonTextureRenderNeeded then RenderToHorizonTexture;
end;
{ @end $778268 }

// @unit-initialization $7782B0
// @unit-finalization $778280
initialization
end.
