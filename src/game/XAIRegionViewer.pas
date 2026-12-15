unit XAIRegionViewer;

interface

uses Classes, OSWScene, OSWState, XTerrain, XAIRegion, OSWTexture;

type
  TXAIRegionViewer = class(TOSWBaseSceneObject) // @size $BC
  public
    Regions: TXAIRegions; // @offset $A0
    FTerrain: TXTerrain; // @offset $A4
    FRed: Single; // @offset $A8
    FGreen: Single; // @offset $AC
    FBlue: Single; // @offset $B0
    FAlpha: Single; // @offset $B4
    FHeightOffset: Single; // @offset $B8
    constructor Create(AOwner: TComponent); override; // @addr $5BBF08 @slot $2C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5BBF84 @slot $98
  published
    property AIRegions: TXAIRegions read Regions write Regions;
    property Terrain: TXTerrain read FTerrain write FTerrain;
    property Offset: Single read FHeightOffset write FHeightOffset;
  end;

implementation

uses OSWMisc, OSWOpenGL, OSWGeometry;

{ @routine $5BBF08 TXAIRegionViewer_Create }
constructor TXAIRegionViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Regions := nil;
  Terrain := nil;
  FRed := 0;
  FGreen := 0;
  FBlue := 0.3;
  FAlpha := 0.5;
  FHeightOffset := 0.05;
  SetVisibilityCulling(vcNone);
end;
{ @end $5BBF08 }

{ @routine $5BBF84 TXAIRegionViewer_DoRender }
procedure TXAIRegionViewer.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  CenterX, CenterZ, TerrainHeight: Single;
  Source: TBlendFunction;
  Destination: TDstBlendFunction;
  Vertex: TAffineVector;
  Left, Right, Front, Back: Single;
  CullFaceEnabled, Texture2DEnabled, LightingEnabled, BlendEnabled, DepthTestEnabled: Boolean;
  I: Integer;
begin
  if FVisible and (Terrain <> nil) and (Regions <> nil) then
  begin
    CullFaceEnabled := stCullFace in RCI.States.EnabledStates;
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    Texture2DEnabled := stTexture2D in RCI.States.EnabledStates;
    BlendEnabled := stBlend in RCI.States.EnabledStates;
    Source := RCI.States.BlendSourceAlpha;
    Destination := RCI.States.BlendDestinationAlpha;
    DepthTestEnabled := stDepthTest in RCI.States.EnabledStates;
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stTexture2D);
    RCI.States.SetBlendFunc(bfOne, bfOne);
    RCI.States.Enable(stBlend);
    RCI.States.Disable(stDepthTest);
    glBegin(7);
    glColor4f(FRed, FGreen, FBlue, FAlpha);
    for I := 0 to Regions.Count - 1 do
      if Regions.GetItems(I).FEnabled then
      begin
        Left := Regions.FOwner.FPartition.IndexToPositionX(Regions.GetItems(I).FMinColumn);
        Right := Regions.FOwner.FPartition.IndexToPositionX(Regions.GetItems(I).FMaxColumn);
        Front := Regions.FOwner.FPartition.IndexToPositionY(Regions.GetItems(I).FMinRow);
        Back := Regions.FOwner.FPartition.IndexToPositionY(Regions.GetItems(I).FMaxRow);
        CenterX := (Left + Right) * 0.5;
        CenterZ := (Front + Back) * 0.5;
        TerrainHeight := Terrain.RayCastIntersect(CenterX, -CenterZ);
        Vertex[0] := Left - Regions.FOwner.FPartition.GetStepX * 0.5;
        Vertex[1] := TerrainHeight + FHeightOffset;
        Vertex[2] := Front - Regions.FOwner.FPartition.GetStepY * 0.5;
        glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
        Vertex[0] := Regions.FOwner.FPartition.GetStepX * 0.5 + Right;
        Vertex[1] := TerrainHeight + FHeightOffset;
        Vertex[2] := Front - Regions.FOwner.FPartition.GetStepY * 0.5;
        glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
        Vertex[0] := Regions.FOwner.FPartition.GetStepX * 0.5 + Right;
        Vertex[1] := TerrainHeight + FHeightOffset;
        Vertex[2] := Regions.FOwner.FPartition.GetStepY * 0.5 + Back;
        glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
        Vertex[0] := Left - Regions.FOwner.FPartition.GetStepX * 0.5;
        Vertex[1] := TerrainHeight + FHeightOffset;
        Vertex[2] := Regions.FOwner.FPartition.GetStepY * 0.5 + Back;
        glVertex3f(Vertex[0], Vertex[1], Vertex[2]);
      end;
    glEnd;
    RCI.States.SetGLState(stDepthTest, DepthTestEnabled);
    RCI.States.SetGLState(stBlend, BlendEnabled);
    RCI.States.SetBlendFunc(Source, Destination);
    RCI.States.SetGLState(stTexture2D, Texture2DEnabled);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    RCI.States.SetGLState(stCullFace, CullFaceEnabled);
    inherited DoRender(RCI, RenderSelf, RenderChildren);
  end;
end;
{ @end $5BBF84 }

// @unit-initialization $5BC384
// @unit-finalization $5BC354
initialization
end.
