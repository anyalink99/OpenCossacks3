unit XHorizonRender;
{$I oc3.inc}
{ Horizon render object of the native unit XHorizonRender: TXHorizonRender (VMT 0x7776D8, parent
  OSWScene.TOSWBaseSceneObject, size 0x120). Ported from this repository's decomp/ recovery (carrier bodies of
  decomp/recovered) and the disassembly of decomp/game-g/cossacks.exe. Field comments give native 32-bit offsets.
  Published RTTI: RenderTree (F100, write SetRenderTree), SpacePartition (GetSpacePartition), HeightField
  (GetHeightField), Enabled (F104), FogCorrecting (F105), Players (F118), TerrainBorders (F11C).
  Virtual slots: $2C Create 0x777A44, $98 DoRender 0x777B98 (introduced by OSWScene 0x4CBF58). }

interface

uses
  Classes, OSWMisc, OSWTexture, OSWScene, XSpacePartition, XHeightField, XTerrainBorders, XPlayer;

type
  TXHorizonRender = class(TOSWBaseSceneObject)
  public { t7b: written by XRenderer 0x5DC27C }
    FViewQuad: TXSpaceQuad;                      { A0 camera view quad on the ground }
    FHorizonQuad: TXSpaceQuad;                   { D0 view quad of the horizon projection }
  private
    FRenderTree: TOSWBaseSceneObject;            { 100 TXRenderTree (XRenderer uses this unit) }
  public { f2: read/written directly by XMiniMap (native field access) }
    FEnabled: Boolean;                           { 104 }
  public { t5c: written by XProject }
    FFogCorrecting: Boolean;                     { 105 }
    FHeightFieldRender: TOSWDirectOpenGL;        { 108 }
    FSpacePartitionRender: TOSWDirectOpenGL;     { 10C }
    FStretchBrushRender: TOSWDirectOpenGL;       { 110 }
    FGroupDataViewerRender: TOSWDirectOpenGL;    { 114 }
    FPlayers: TXPlayers;                         { 118 }
    FTerrainBorders: TXTerrainBorders;           { 11C }
    procedure SetRenderTree(Value: TOSWBaseSceneObject);                       { 0x7778D4 }
    function GetSpacePartition: TXSpacePartition;                              { 0x777A20 }
    function GetHeightField: TXHeightField;                                    { 0x777A30 }
    procedure Sub_00777C80(var rci: TRenderContextInfo);                       { apply horizon projection }
    procedure Sub_00777DCC(Sender: TObject; var rci: TRenderContextInfo);      { height field render event }
    procedure Sub_00777EFC(Sender: TObject; var rci: TRenderContextInfo);      { space partition render event }
    procedure Sub_00777FE0(Sender: TObject; var rci: TRenderContextInfo);      { stretch brush render event }
    procedure Sub_00778058(Sender: TObject; var rci: TRenderContextInfo);      { group data viewer render event }
    function Sub_0077808C: Boolean;                                            { needs update }
    procedure Sub_007780D4;                                                    { update }
  public
    constructor Create(AOwner: TComponent); override;                          { 0x777A44 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x777B98 }
    function Sub_00777CD0: Single;                                             { far clipping distance }
    function Sub_00777D34: Single;                                             { horizon width }
    function Sub_00777D80: Single;                                             { horizon height }
    procedure Sub_00778268;                                                    { update if needed }
  published
    property RenderTree: TOSWBaseSceneObject read FRenderTree write SetRenderTree;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property HeightField: TXHeightField read GetHeightField;
    property Enabled: Boolean read FEnabled write FEnabled;
    property FogCorrecting: Boolean read FFogCorrecting write FFogCorrecting;
    property Players: TXPlayers read FPlayers write FPlayers;
    property TerrainBorders: TXTerrainBorders read FTerrainBorders;
  end;

procedure Sub_00778268(H: TXHorizonRender);

implementation

uses
  OSWOpenGL, OSWState, OSWContext, OSWGeometry, XTerrainData, XRenderer, XTerrain, XShadowMap, XLightShader, XMiniMap;

{ 0x7778D4 }
procedure TXHorizonRender.SetRenderTree(Value: TOSWBaseSceneObject);
begin
  FRenderTree := Value;
  FSpacePartitionRender.Direction.Assign(GetSpacePartition.Direction);
  FSpacePartitionRender.Up.Assign(GetSpacePartition.Up);
  FSpacePartitionRender.Position.Assign(GetSpacePartition.Position);
  FHeightFieldRender.Direction.Assign(GetHeightField.Direction);
  FHeightFieldRender.Up.Assign(GetHeightField.Up);
  FHeightFieldRender.Position.Assign(GetHeightField.Position);
  FStretchBrushRender.Direction.Assign(TXRenderTree(FRenderTree).StretchBrush.Direction);
  FStretchBrushRender.Up.Assign(TXRenderTree(FRenderTree).StretchBrush.Up);
  FStretchBrushRender.Position.Assign(TXRenderTree(FRenderTree).StretchBrush.Position);
  FGroupDataViewerRender.Direction.Assign(TXRenderTree(FRenderTree).GroupDataViewer.Direction);
  FGroupDataViewerRender.Up.Assign(TXRenderTree(FRenderTree).GroupDataViewer.Up);
  FGroupDataViewerRender.Position.Assign(TXRenderTree(FRenderTree).GroupDataViewer.Position);
end;

{ 0x777A20 }
function TXHorizonRender.GetSpacePartition: TXSpacePartition;
begin
  Result := TXRenderTree(FRenderTree).SpacePartition;
end;

{ 0x777A30 }
function TXHorizonRender.GetHeightField: TXHeightField;
begin
  Result := TXRenderTree(FRenderTree).Terrain.FCC;
end;

{ 0x777A44 }
constructor TXHorizonRender.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  VisibilityCulling := vcNone;
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];   { byte constant 9 at 0x777B94 }
  FHeightFieldRender := TOSWDirectOpenGL(Sub_004C9EE4(TOSWDirectOpenGL));
  FHeightFieldRender.UseBuildList := False;
  FHeightFieldRender.OnRender := Sub_00777DCC;
  FSpacePartitionRender := TOSWDirectOpenGL(Sub_004C9EE4(TOSWDirectOpenGL));
  FSpacePartitionRender.UseBuildList := False;
  FSpacePartitionRender.OnRender := Sub_00777EFC;
  FTerrainBorders := TXTerrainBorders(Sub_004C9EE4(TXTerrainBorders));
  FStretchBrushRender := TOSWDirectOpenGL(Sub_004C9EE4(TOSWDirectOpenGL));
  FStretchBrushRender.UseBuildList := False;
  FStretchBrushRender.OnRender := Sub_00777FE0;
  FGroupDataViewerRender := TOSWDirectOpenGL(Sub_004C9EE4(TOSWDirectOpenGL));
  FGroupDataViewerRender.UseBuildList := False;
  FGroupDataViewerRender.OnRender := Sub_00778058;
  FRenderTree := nil;
  FEnabled := False;
  FFogCorrecting := True;
  FPlayers := nil;
end;

{ 0x777B98 }
procedure TXHorizonRender.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  A, B, D, E: Byte;
  C: Integer;
  OldState: TDrawState;
begin
  if (not rci.ignoreMaterials) and FEnabled then
  begin
    glMatrixMode(GL_PROJECTION);
    glPushMatrix;
    glLoadIdentity;
    Sub_00777C80(rci);
    glMatrixMode(GL_MODELVIEW);
    GetHeightField.ShadowMap.Sub_0081EAA8(rci, A, B, C, D, E);
    OldState := rci.drawState;
    rci.drawState := TDrawState(3);
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
    rci.drawState := OldState;
    GetHeightField.ShadowMap.Sub_0081EBA4(rci, A, B, C, D, E);
    glMatrixMode(GL_PROJECTION);
    glPopMatrix;
    glMatrixMode(GL_MODELVIEW);
    glClear(GL_DEPTH_BUFFER_BIT);
  end;
end;

{ 0x777C80 }
procedure TXHorizonRender.Sub_00777C80(var rci: TRenderContextInfo);
var
  Viewport: TRectangle;
begin
  Viewport.Left := 0;
  Viewport.Top := 0;
  Viewport.Width := rci.viewPortSize.cx;
  Viewport.Height := rci.viewPortSize.cy;
  TOSWScene(rci.scene).CurrentGLCamera.Sub_004CD334(Viewport, Viewport.Width, Viewport.Height, 96, Sub_00777CD0);
end;

{ 0x777CD0: the integer sum of squares goes through fild/fsqrt (Extended); 2.0 is a Single constant. }
function TXHorizonRender.Sub_00777CD0: Single;
var
  T: TXTerrainData;
  E: Extended;
begin
  T := GetHeightField.Data;
  E := Sqrt(T.FWidth * T.FWidth + T.FHeight * T.FHeight);
  Result := Sqrt(Sqr(FTerrainBorders.BorderSize) * 2.0) * 2.0 + E;
end;

{ 0x777D34 }
function TXHorizonRender.Sub_00777D34: Single;
begin
  Result := GetHeightField.Data.FWidth;
  if FTerrainBorders.Enabled and FTerrainBorders.Visible then
    Result := FTerrainBorders.BorderSize * 2 + Result;
end;

{ 0x777D80 }
function TXHorizonRender.Sub_00777D80: Single;
begin
  Result := GetHeightField.Data.FHeight;
  if FTerrainBorders.Enabled and FTerrainBorders.Visible then
    Result := Result + FTerrainBorders.BorderSize * 2;
end;

{ 0x777DCC }
procedure TXHorizonRender.Sub_00777DCC(Sender: TObject; var rci: TRenderContextInfo);
begin
  if (FRenderTree <> nil) and not GetHeightField.CacheDirty
    and TXRenderTree(FRenderTree).Terrain.FCC.Material.Texture.Sub_004ED140 then
  begin
    if GetHeightField.ShadowMap.LightShader.F30 and GetHeightField.ShadowMap.LightShader.GetGLSLSupport then
    begin
      GetHeightField.ShadowMap.LightShader.SetShaderTarget(stNon);
      rci.GLStates.Sub_0088F1B8(GetHeightField.ShadowMap.LightShader, rci, Self);
    end;
    GetHeightField.LowDetail := True;
    GetHeightField.Sub_00813FF0(rci);
    if GetHeightField.ShadowMap.LightShader.F30 and GetHeightField.ShadowMap.LightShader.GetGLSLSupport then
      rci.GLStates.Sub_0088F244(GetHeightField.ShadowMap.LightShader, rci);
  end;
end;

{ 0x777EFC }
procedure TXHorizonRender.Sub_00777EFC(Sender: TObject; var rci: TRenderContextInfo);
begin
  if FRenderTree = nil then Exit;
  if GetHeightField.ShadowMap.LightShader.F30 and GetHeightField.ShadowMap.LightShader.GetGLSLSupport then
  begin
    GetHeightField.ShadowMap.LightShader.SetShaderTarget(stNon);
    rci.GLStates.Sub_0088F1B8(GetHeightField.ShadowMap.LightShader, rci, Self);
  end;
  GetSpacePartition.CullSectors(rci);
  if not GetHeightField.ShadowMap.LightShader.F30 then Exit;
  if not GetHeightField.ShadowMap.LightShader.GetGLSLSupport then Exit;
  rci.GLStates.Sub_0088F244(GetHeightField.ShadowMap.LightShader, rci);
end;

{ 0x777FE0 }
procedure TXHorizonRender.Sub_00777FE0(Sender: TObject; var rci: TRenderContextInfo);
var
  T: TXRenderTree;
begin
  if FRenderTree <> nil then
  begin
    T := TXRenderTree(FRenderTree);
    if T.StretchBrush.Visible then
    begin
      if osIgnoreDepthBuffer in T.StretchBrush.ObjectStyle then
        rci.GLStates.Sub_0088F148(Byte(5));
      T.StretchBrush.Sub_004CBF58(rci, True, False);
      if osIgnoreDepthBuffer in T.StretchBrush.ObjectStyle then
        rci.GLStates.Sub_0088F0F0(Byte(5));
    end;
    if T.SelectionBrush.Visible { PORT: RESTORE when XSelectionBrush is ported: and not TXSelectionBrush(T.SelectionBrush).FD8 } then
      T.SelectionBrush.Sub_004CBD38(rci);
  end;
end;

{ 0x778058 }
procedure TXHorizonRender.Sub_00778058(Sender: TObject; var rci: TRenderContextInfo);
var
  T: TXRenderTree;
begin
  T := TXRenderTree(FRenderTree);
  if (T <> nil) and T.GroupDataViewer.Visible then
    T.GroupDataViewer.Sub_004CBF58(rci, False, False);
end;

{ 0x77808C }
function TXHorizonRender.Sub_0077808C: Boolean;
var
  HF: TXHeightField;
begin
  HF := TXRenderTree(FRenderTree).Terrain.FCC;
  Result := FEnabled and (HF.CacheDirty or not HF.Material.Texture.Sub_004ED140);
end;

{ 0x7780D4 }
procedure TXHorizonRender.Sub_007780D4;
var
  L: TXRenderTree;
begin
  L := TXRenderTree(FRenderTree);
  try
    L.Terrain.FCC.Material.Texture.Sub_004ED22C;
    L.Terrain.FCC.FBOHandle.Sub_004C0710;
    L.Terrain.FCC.Sub_008137A4;
    if not L.Terrain.FCC.Sub_0081366C or ((Ord(Sub_004B004C) = 2) and (Sub_004B016C <= $D4)) then
      TXMiniMap(L.MiniMap).Sub_00771E0C(L.Terrain.FCC.Material.Texture, L.Scene.CurrentBuffer, nil, False, False)
    else
      TXMiniMap(L.MiniMap).Sub_0077275C(L.Terrain.FCC.Material.Texture, L.Terrain.FCC.FBOHandle,
        L.Scene.CurrentBuffer, nil, False, False);
  except
  end;
  try
    L.Scene.CurrentBuffer.Sub_008907BC(L.Scene.CurrentBuffer);
  except
  end;
  L.Terrain.FCC.CacheDirty := False;
  TXMiniMap(L.MiniMap).FChanged := False;                                     { +190 }
end;

{ 0x778268 }
procedure TXHorizonRender.Sub_00778268;
begin
  if Sub_0077808C then
    Sub_007780D4;
end;

procedure Sub_00778268(H: TXHorizonRender);
begin
  H.Sub_00778268;
end;


end.
