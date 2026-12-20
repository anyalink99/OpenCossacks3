unit XAIRegionViewer;
{$I oc3.inc}

{ Scene object that draws the enabled AI regions as translucent quads over the terrain (native unit XAIRegionViewer,
  code 0x5BBF08..0x5BC38C, VMT 0x5BBDA8, parent TOSWBaseSceneObject, instance size $BC). Published properties from
  the native RTTI: AIRegions ($A0), Terrain ($A4), Offset ($B8). Ported from the disassembly of
  decomp/game-g/cossacks.exe. }

interface

uses Classes, OSWMisc, OSWScene, OSWTexture, XAIRegion, XTerrain;

type
  TXAIRegionViewer = class(TOSWBaseSceneObject)
  public
    FAIRegions: TXAIRegions;                    { A0 }
    FTerrain: TXTerrain;                        { A4 }
    FColor: array[0..3] of Single;              { A8  R, G, B, A (glColor4f) }
    FOffset: Single;                            { B8  height above the terrain }
    constructor Create(AOwner: TComponent); override;   { 0x5BBF08 slot 11 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x5BBF84 slot 38 DoRender }
  published
    property AIRegions: TXAIRegions read FAIRegions write FAIRegions;
    property Terrain: TXTerrain read FTerrain write FTerrain;
    property Offset: Single read FOffset write FOffset;
  end;

implementation

uses OSWOpenGL, OSWState, XSpacePartition;

{ 0x5BBF08: colour (0, 0, 0.3, 0.5), offset 0.05, VisibilityCulling := vcNone }
constructor TXAIRegionViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAIRegions := nil;
  FTerrain := nil;
  PLongWord(@FColor[0])^ := 0;
  PLongWord(@FColor[1])^ := 0;
  PLongWord(@FColor[2])^ := $3E99999A;
  PLongWord(@FColor[3])^ := $3F000000;
  PLongWord(@FOffset)^ := $3D4CCCCD;
  SetVisibilityCulling(TOSWVisibilityCulling(1));
end;

{ 0x5BBF84. The inherited DoRender is called only when the viewer is drawn, as in the original. Every vertex
  re-reads the sector sizes; glVertex3f receives x, y, z computed in that order. }
procedure TXAIRegionViewer.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  GS: TOSWStateCache;
  bCull, bLight, bTex, bBlend, bDepth: Boolean;
  PM1, PM2: Byte;
  I: Integer;
  X1, X2, Y1, Y2, CX, CY, H: Single;
  VX, VY, VZ: Single;
  SP: TXSpacePartition;
  R: TXAIRegion;
begin
  if not FVisible or (FTerrain = nil) or (FAIRegions = nil) then Exit;
  GS := TOSWStateCache(rci.GLStates);
  bCull := stCullFace in GS.States;
  bLight := stLighting in GS.States;
  bTex := stTexture2D in GS.States;
  bBlend := stBlend in GS.States;
  PM1 := Byte(GS.BlendSrcAlpha);
  PM2 := Byte(GS.BlendDstAlpha);
  bDepth := stDepthTest in GS.States;
  GS.Sub_0088EFE8(Byte(4));
  GS.Sub_0088EFE8(Byte(8));
  GS.Sub_0088EFE8(Byte($14));
  GS.Sub_0088FB78(Byte(1), Byte(1));
  GS.Sub_0088EF90(Byte(2));
  GS.Sub_0088EFE8(Byte(5));
  glBegin(GL_QUADS);
  glColor4f(FColor[0], FColor[1], FColor[2], FColor[3]);
  for I := 0 to FAIRegions.Count - 1 do
  begin
    if not FAIRegions.Sub_00768D30(I).FEnabled then Continue;
    SP := FAIRegions.FAIRegionManager.FSpacePartition;
    X1 := SP.ColumnCenter(FAIRegions.Sub_00768D30(I).FMinXIndex);
    X2 := FAIRegions.FAIRegionManager.FSpacePartition.ColumnCenter(FAIRegions.Sub_00768D30(I).FMaxXIndex);
    Y1 := FAIRegions.FAIRegionManager.FSpacePartition.RowCenter(FAIRegions.Sub_00768D30(I).FMinYIndex);
    R := FAIRegions.Sub_00768D30(I);
    Y2 := FAIRegions.FAIRegionManager.FSpacePartition.RowCenter(R.FMaxYIndex);
    CX := (X1 + X2) * 0.5;
    CY := (Y1 + Y2) * 0.5;
    H := FTerrain.Sub_0080FFE0(CX, -CY);
    SP := FAIRegions.FAIRegionManager.FSpacePartition;
    VX := X1 - SP.GetSectorWidth * 0.5;
    VY := H + FOffset;
    VZ := Y1 - SP.GetSectorHeight * 0.5;
    glVertex3f(VX, VY, VZ);
    VX := SP.GetSectorWidth * 0.5 + X2;
    VY := H + FOffset;
    VZ := Y1 - SP.GetSectorHeight * 0.5;
    glVertex3f(VX, VY, VZ);
    VX := SP.GetSectorWidth * 0.5 + X2;
    VY := H + FOffset;
    VZ := SP.GetSectorHeight * 0.5 + Y2;
    glVertex3f(VX, VY, VZ);
    VX := X1 - SP.GetSectorWidth * 0.5;
    VY := H + FOffset;
    VZ := SP.GetSectorHeight * 0.5 + Y2;
    glVertex3f(VX, VY, VZ);
  end;
  glEnd;
  GS.Sub_0088F0E0(Byte(5), bDepth);
  GS.Sub_0088F0E0(Byte(2), bBlend);
  GS.Sub_0088FB78(PM1, PM2);
  GS.Sub_0088F0E0(Byte($14), bTex);
  GS.Sub_0088F0E0(Byte(8), bLight);
  GS.Sub_0088F0E0(Byte(4), bCull);
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

end.
