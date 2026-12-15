unit XTerrainBorders;

interface

uses OSWVectorTypes, XLightShader, OSWState, Classes, Math, OSWTexture, OSWContext, OSWOpenGL, OSWXOpenGL, OSWScene, OSWGeometry, OSWGraph, XTerrain, XTerrainData, XTerrainDataLite, XHeightField, XBrush;

type
  TBorderDirection = (bdNorthWest, bdNorth, bdNorthEast, bdWest, bdEast, bdSouthWest, bdSouth, bdSouthEast); // @size $01
  TBorderSurfaceTool = TXTerrainBrush;
  TBorderDirections = array[TBorderDirection] of TXTerrainDataLite;
  TBorderFields = array[TBorderDirection] of TOSWHeightField;
  TBorderDirtyFlags = array[TBorderDirection] of TXTerrainDataLiteChanges;
  TBorderTexCoord = THeightFieldTexCoord;
  TBorderFramebuffers = array[TBorderDirection] of TOSWFBOHandle;

  TXTerrainBorders = class(TOSWSceneObject) // @size $160
  public
    Grids: TBorderDirections; // @offset $A8
    Fields: TBorderFields; // @offset $C8
    Dirty: TBorderDirtyFlags; // @offset $E8
    EdgesReady: Boolean; // @offset $F0
    Framebuffers: TBorderFramebuffers; // @offset $F4
    Terrain: TXTerrain; // @offset $114
    BorderSize: Single; // @offset $118
    SamplingStep: Single; // @offset $11C
    UseDisplayLists: Boolean; // @offset $120
    DisplayLists: array[0..11] of TOSWListHandle; // @offset $124
    PolygonFactor: Single; // @offset $154
    PolygonUnits: Single; // @offset $158
    Enabled: Boolean; // @offset $15C
    procedure MultMaterial2Field(Grid: TXTerrainDataLite; X, Y: Single; var Faces: TMultMaterialLayerArray; var Count: Byte); // @addr $77BEB8
    procedure PrepareMaterial(Material: TOSWMaterial); // @addr $77B99C
    procedure RenderTilesToTexture(var RCI: TRenderContextInfo; Grid: TXTerrainDataLite; Material: TOSWMaterial; Framebuffer: TOSWFBOHandle); // @addr $77C264
    procedure DoRenderPrepare(var RCI: TRenderContextInfo); // @addr $7829A4
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $77CC40 @slot $98
    procedure RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $779C48
    procedure LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $779ED0
    procedure Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean); // @addr $77A158
    procedure Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte); // @addr $77A3E8
    procedure RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single); // @addr $77A658
    function GetColorMode: THeightFieldColorMode; // @addr $7891DC
    function GetTriangleCount(Grid: TXTerrainDataLite): Integer; // @addr $7891F8
    function GetBoundingSphereRadius(Grid: TXTerrainDataLite): Single; // @addr $789224
    procedure ReinitData; // @addr $77A8F4
    procedure ResetRandomHeight; // @unbound
    procedure ResetTileData(Value: Byte); // @addr $779370
    procedure SetWidthStep(Size, Step: Single); // @addr $779344
    procedure ReinitBorders; // @addr $77A8E0
    procedure SetWidth(Value: Single); // @unbound
    function GetGLFBOSupport: Boolean; // @unbound
    procedure SetStep(Value: Single); // @addr $7790BC
    procedure LTOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $78823C
    procedure MTOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $788354
    procedure RTOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $78846C
    procedure LMOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $788584
    procedure RMOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $78869C
    procedure LBOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $7887B4
    procedure MBOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $7888CC
    procedure RBOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord); // @addr $7889E4
    procedure LTChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788AFC
    procedure MTChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788B3C
    procedure RTChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788B7C
    procedure LMChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788BBC
    procedure RMChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788BFC
    procedure LBChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788C3C
    procedure MBChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788C7C
    procedure RBChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $788CBC
    procedure UpdateTerrainData; // @addr $789650
    procedure ReinitHF; // @addr $77AA2C
    procedure CreateFBO; // @addr $77919C
    procedure DestroyFBO; // @addr $779234
    procedure DestroyTerrainData; // @addr $778FCC
    destructor Destroy; override; // @addr $779318
    constructor Create(AOwner: TComponent); override; // @addr $7792A4
    procedure SetEnabled(Value: Boolean); // @addr $7790E4
    procedure LoadFromStream(Stream: TStream; Legacy: Boolean); // @addr $789260
    procedure SaveToStream(Stream: TStream); // @addr $789330
    procedure NormalizeHeightData; overload; // @addr $7893C8
    procedure NormalizeHeightData(Grid: TXTerrainDataLite); overload; // @addr $789438 @identity InterpolateGrid
    procedure LTPrepareImage(Sender: TObject; Target: Cardinal); // @addr $788CFC
    procedure MTPrepareImage(Sender: TObject; Target: Cardinal); // @addr $788D98
    procedure RTPrepareImage(Sender: TObject; Target: Cardinal); // @addr $788E34
    procedure LMPrepareImage(Sender: TObject; Target: Cardinal); // @addr $788ED0
    procedure RMPrepareImage(Sender: TObject; Target: Cardinal); // @addr $788F6C
    procedure LBPrepareImage(Sender: TObject; Target: Cardinal); // @addr $789008
    procedure MBPrepareImage(Sender: TObject; Target: Cardinal); // @addr $7890A4
    procedure RBPrepareImage(Sender: TObject; Target: Cardinal); // @addr $789140
    procedure CreateTerrainData; // @addr $77848C
    procedure ColorTerrain(X, Y: Single; Mode: TXBrushColorOp; Blend: Boolean; Color: TVector4f; Radius: Byte; Circular: Boolean; Exponent: Single); // @addr $7793EC @ida "void __userpurge $name(void *Self@<eax>, unsigned char Mode@<dl>, bool Blend@<cl>, float Exponent, bool Circular, unsigned char Radius, float *Color, float Y, float X);"
    procedure PaintTerrain(X, Y: Single; const Tool: TBorderSurfaceTool; Apply: Boolean); // @addr $77984C
    procedure NormalizeTerrainData; // @addr $77B6E4
  end;

var
  vBordersTriangleCount: Integer = 0; // @addr $8FA56C
  vBordersMeshCount: Integer = 0; // @addr $8FA570

implementation

uses XHorizonRender, OSWMisc, XMath, XSeason, XTile;

const
  BorderTextureSize = 512;
  BorderColorMaterialModes: array[hfcmEmission..hfcmAmbientAndDiffuse] of Cardinal = ($1600, $1200, $1201, $1602); // @addr $8FA574

{ @routine $77848C TXTerrainBorders_CreateTerrainData }
procedure TXTerrainBorders.CreateTerrainData;
  // @nested $7783FC PreMat
  procedure PreMat(Material: TOSWMaterial); // @addr $7783FC
  begin
    Material.RegUserEnabled := False;
    Material.NotifyTexEnabled := False;
    Material.GetTexture.SetTextureFormat(tfRGB);
    Material.GetTexture.SetMinFilter(miLinearMipmapLinear);
    Material.GetTexture.SetMagFilter(maLinear);
    Material.GetTexture.SetCompression(tcNone);
    Material.GetTexture.SetDisabled(False);
    Material.GetTexture.SetTextureMode(tmModulate);
    Material.BlendingMode := bmOpaque;
    Material.FrontProperties.Diffuse.SetColorVector(clrWhite);
    Material.BackProperties.Diffuse.SetColorVector(clrWhite);
  end;
begin
  Grids[bdNorthWest] := TXTerrainDataLite.Create;
  Grids[bdNorth] := TXTerrainDataLite.Create;
  Grids[bdNorthEast] := TXTerrainDataLite.Create;
  Grids[bdWest] := TXTerrainDataLite.Create;
  Grids[bdEast] := TXTerrainDataLite.Create;
  Grids[bdSouthWest] := TXTerrainDataLite.Create;
  Grids[bdSouth] := TXTerrainDataLite.Create;
  Grids[bdSouthEast] := TXTerrainDataLite.Create;
  Grids[bdNorthWest].OnCellChange := LTChangeTerrainDataQuad;
  Grids[bdNorth].OnCellChange := MTChangeTerrainDataQuad;
  Grids[bdNorthEast].OnCellChange := RTChangeTerrainDataQuad;
  Grids[bdWest].OnCellChange := LMChangeTerrainDataQuad;
  Grids[bdEast].OnCellChange := RMChangeTerrainDataQuad;
  Grids[bdSouthWest].OnCellChange := LBChangeTerrainDataQuad;
  Grids[bdSouth].OnCellChange := MBChangeTerrainDataQuad;
  Grids[bdSouthEast].OnCellChange := RBChangeTerrainDataQuad;

  Fields[bdNorthWest] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdNorthWest].FDirection.SetCoordinate(0, 0);
  Fields[bdNorthWest].FDirection.SetCoordinate(1, 1);
  Fields[bdNorthWest].FDirection.SetCoordinate(2, 0);
  Fields[bdNorthWest].FUp.SetCoordinate(0, 0);
  Fields[bdNorthWest].FUp.SetCoordinate(1, 0);
  Fields[bdNorthWest].FUp.SetCoordinate(2, 1);
  Fields[bdNorthWest].FScale.SetCoordinate(0, 1);
  Fields[bdNorthWest].FScale.SetCoordinate(1, 1);
  Fields[bdNorthWest].FScale.SetCoordinate(2, 1);
  Fields[bdNorthWest].SetOnGetHeight(LTOnGetHeight);
  PreMat(Fields[bdNorthWest].Material);
  Fields[bdNorthWest].Material.GetTexture.OnAllocate := LTPrepareImage;
  Fields[bdNorthWest].ObjectStyle := [osDirectDraw];
  Fields[bdNorthWest].Options := [hfoTextureCoordinates];

  Fields[bdNorth] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdNorth].FDirection.SetCoordinate(0, 0);
  Fields[bdNorth].FDirection.SetCoordinate(1, 1);
  Fields[bdNorth].FDirection.SetCoordinate(2, 0);
  Fields[bdNorth].FUp.SetCoordinate(0, 0);
  Fields[bdNorth].FUp.SetCoordinate(1, 0);
  Fields[bdNorth].FUp.SetCoordinate(2, 1);
  Fields[bdNorth].FScale.SetCoordinate(0, 1);
  Fields[bdNorth].FScale.SetCoordinate(1, 1);
  Fields[bdNorth].FScale.SetCoordinate(2, 1);
  Fields[bdNorth].SetOnGetHeight(MTOnGetHeight);
  PreMat(Fields[bdNorth].Material);
  Fields[bdNorth].Material.GetTexture.OnAllocate := MTPrepareImage;
  Fields[bdNorth].ObjectStyle := [osDirectDraw];
  Fields[bdNorth].Options := [hfoTextureCoordinates];

  Fields[bdNorthEast] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdNorthEast].FDirection.SetCoordinate(0, 0);
  Fields[bdNorthEast].FDirection.SetCoordinate(1, 1);
  Fields[bdNorthEast].FDirection.SetCoordinate(2, 0);
  Fields[bdNorthEast].FUp.SetCoordinate(0, 0);
  Fields[bdNorthEast].FUp.SetCoordinate(1, 0);
  Fields[bdNorthEast].FUp.SetCoordinate(2, 1);
  Fields[bdNorthEast].FScale.SetCoordinate(0, 1);
  Fields[bdNorthEast].FScale.SetCoordinate(1, 1);
  Fields[bdNorthEast].FScale.SetCoordinate(2, 1);
  Fields[bdNorthEast].SetOnGetHeight(RTOnGetHeight);
  PreMat(Fields[bdNorthEast].Material);
  Fields[bdNorthEast].Material.GetTexture.OnAllocate := RTPrepareImage;
  Fields[bdNorthEast].ObjectStyle := [osDirectDraw];
  Fields[bdNorthEast].Options := [hfoTextureCoordinates];

  Fields[bdWest] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdWest].FDirection.SetCoordinate(0, 0);
  Fields[bdWest].FDirection.SetCoordinate(1, 1);
  Fields[bdWest].FDirection.SetCoordinate(2, 0);
  Fields[bdWest].FUp.SetCoordinate(0, 0);
  Fields[bdWest].FUp.SetCoordinate(1, 0);
  Fields[bdWest].FUp.SetCoordinate(2, 1);
  Fields[bdWest].FScale.SetCoordinate(0, 1);
  Fields[bdWest].FScale.SetCoordinate(1, 1);
  Fields[bdWest].FScale.SetCoordinate(2, 1);
  Fields[bdWest].SetOnGetHeight(LMOnGetHeight);
  PreMat(Fields[bdWest].Material);
  Fields[bdWest].Material.GetTexture.OnAllocate := LMPrepareImage;
  Fields[bdWest].ObjectStyle := [osDirectDraw];
  Fields[bdWest].Options := [hfoTextureCoordinates];

  Fields[bdEast] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdEast].FDirection.SetCoordinate(0, 0);
  Fields[bdEast].FDirection.SetCoordinate(1, 1);
  Fields[bdEast].FDirection.SetCoordinate(2, 0);
  Fields[bdEast].FUp.SetCoordinate(0, 0);
  Fields[bdEast].FUp.SetCoordinate(1, 0);
  Fields[bdEast].FUp.SetCoordinate(2, 1);
  Fields[bdEast].FScale.SetCoordinate(0, 1);
  Fields[bdEast].FScale.SetCoordinate(1, 1);
  Fields[bdEast].FScale.SetCoordinate(2, 1);
  Fields[bdEast].SetOnGetHeight(RMOnGetHeight);
  PreMat(Fields[bdEast].Material);
  Fields[bdEast].Material.GetTexture.OnAllocate := RMPrepareImage;
  Fields[bdEast].ObjectStyle := [osDirectDraw];
  Fields[bdEast].Options := [hfoTextureCoordinates];

  Fields[bdSouthWest] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdSouthWest].FDirection.SetCoordinate(0, 0);
  Fields[bdSouthWest].FDirection.SetCoordinate(1, 1);
  Fields[bdSouthWest].FDirection.SetCoordinate(2, 0);
  Fields[bdSouthWest].FUp.SetCoordinate(0, 0);
  Fields[bdSouthWest].FUp.SetCoordinate(1, 0);
  Fields[bdSouthWest].FUp.SetCoordinate(2, 1);
  Fields[bdSouthWest].FScale.SetCoordinate(0, 1);
  Fields[bdSouthWest].FScale.SetCoordinate(1, 1);
  Fields[bdSouthWest].FScale.SetCoordinate(2, 1);
  Fields[bdSouthWest].SetOnGetHeight(LBOnGetHeight);
  PreMat(Fields[bdSouthWest].Material);
  Fields[bdSouthWest].Material.GetTexture.OnAllocate := LBPrepareImage;
  Fields[bdSouthWest].ObjectStyle := [osDirectDraw];
  Fields[bdSouthWest].Options := [hfoTextureCoordinates];

  Fields[bdSouth] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdSouth].FDirection.SetCoordinate(0, 0);
  Fields[bdSouth].FDirection.SetCoordinate(1, 1);
  Fields[bdSouth].FDirection.SetCoordinate(2, 0);
  Fields[bdSouth].FUp.SetCoordinate(0, 0);
  Fields[bdSouth].FUp.SetCoordinate(1, 0);
  Fields[bdSouth].FUp.SetCoordinate(2, 1);
  Fields[bdSouth].FScale.SetCoordinate(0, 1);
  Fields[bdSouth].FScale.SetCoordinate(1, 1);
  Fields[bdSouth].FScale.SetCoordinate(2, 1);
  Fields[bdSouth].SetOnGetHeight(MBOnGetHeight);
  PreMat(Fields[bdSouth].Material);
  Fields[bdSouth].Material.GetTexture.OnAllocate := MBPrepareImage;
  Fields[bdSouth].ObjectStyle := [osDirectDraw];
  Fields[bdSouth].Options := [hfoTextureCoordinates];

  Fields[bdSouthEast] := TOSWHeightField(AddNewChild(TOSWHeightField));
  Fields[bdSouthEast].FDirection.SetCoordinate(0, 0);
  Fields[bdSouthEast].FDirection.SetCoordinate(1, 1);
  Fields[bdSouthEast].FDirection.SetCoordinate(2, 0);
  Fields[bdSouthEast].FUp.SetCoordinate(0, 0);
  Fields[bdSouthEast].FUp.SetCoordinate(1, 0);
  Fields[bdSouthEast].FUp.SetCoordinate(2, 1);
  Fields[bdSouthEast].FScale.SetCoordinate(0, 1);
  Fields[bdSouthEast].FScale.SetCoordinate(1, 1);
  Fields[bdSouthEast].FScale.SetCoordinate(2, 1);
  Fields[bdSouthEast].SetOnGetHeight(RBOnGetHeight);
  PreMat(Fields[bdSouthEast].Material);
  Fields[bdSouthEast].Material.GetTexture.OnAllocate := RBPrepareImage;
  Fields[bdSouthEast].ObjectStyle := [osDirectDraw];
  Fields[bdSouthEast].Options := [hfoTextureCoordinates];

  Dirty[bdNorthWest] := [tdlcHeights, tdlcTiles];
  Dirty[bdNorth] := [tdlcHeights, tdlcTiles];
  Dirty[bdNorthEast] := [tdlcHeights, tdlcTiles];
  Dirty[bdWest] := [tdlcHeights, tdlcTiles];
  Dirty[bdEast] := [tdlcHeights, tdlcTiles];
  Dirty[bdSouthWest] := [tdlcHeights, tdlcTiles];
  Dirty[bdSouth] := [tdlcHeights, tdlcTiles];
  Dirty[bdSouthEast] := [tdlcHeights, tdlcTiles];
  EdgesReady := False;
  CreateFBO;
  DisplayLists[0] := nil;
  DisplayLists[1] := nil;
  DisplayLists[2] := nil;
  DisplayLists[3] := nil;
  DisplayLists[4] := nil;
  DisplayLists[5] := nil;
  DisplayLists[6] := nil;
  DisplayLists[7] := nil;
  DisplayLists[8] := nil;
  DisplayLists[9] := nil;
  DisplayLists[10] := nil;
  DisplayLists[11] := nil;
  SetWidthStep(128, 16);
end;
{ @end $77848C }

{ @routine $778FCC TXTerrainBorders_DestroyTerrainData }
procedure TXTerrainBorders.DestroyTerrainData;
begin
  Grids[bdNorthWest].Free;
  Grids[bdNorth].Free;
  Grids[bdNorthEast].Free;
  Grids[bdWest].Free;
  Grids[bdEast].Free;
  Grids[bdSouthWest].Free;
  Grids[bdSouth].Free;
  Grids[bdSouthEast].Free;
  DisplayLists[0].Free;
  DisplayLists[1].Free;
  DisplayLists[2].Free;
  DisplayLists[3].Free;
  DisplayLists[4].Free;
  DisplayLists[5].Free;
  DisplayLists[6].Free;
  DisplayLists[7].Free;
  DisplayLists[8].Free;
  DisplayLists[9].Free;
  DisplayLists[10].Free;
  DisplayLists[11].Free;
  DeleteChildren;
  DestroyFBO;
end;
{ @end $778FCC }

procedure TXTerrainBorders.SetWidth(Value: Single);
begin
  if BorderSize <> Value then
  begin
    BorderSize := Value;
    ReinitHF;
    ReinitData;
  end;
end;

{ @routine $7790BC TXTerrainBorders_SetStep }
procedure TXTerrainBorders.SetStep(Value: Single);
begin
  if SamplingStep <> Value then
  begin
    SamplingStep := Value;
    ReinitHF;
  end;
end;
{ @end $7790BC }

{ @routine $7790E4 TXTerrainBorders_SetEnabled }
procedure TXTerrainBorders.SetEnabled(Value: Boolean);
begin
  if Value <> Enabled then
  begin
    if not Enabled then
    begin
      if Max(Terrain.Width, Terrain.Height) <> BorderSize then
        SetWidthStep(Max(Terrain.Width, Terrain.Height), SamplingStep);
      SetVisible(True);
    end
    else
    begin
      SetWidthStep(SamplingStep * 2, SamplingStep);
      SetVisible(False);
    end;
    Enabled := Value;
  end;
end;
{ @end $7790E4 }

{ @routine $77919C TXTerrainBorders_CreateFBO }
procedure TXTerrainBorders.CreateFBO;
begin
  Framebuffers[bdNorthWest] := TOSWFBOHandle.Create;
  Framebuffers[bdNorth] := TOSWFBOHandle.Create;
  Framebuffers[bdNorthEast] := TOSWFBOHandle.Create;
  Framebuffers[bdWest] := TOSWFBOHandle.Create;
  Framebuffers[bdEast] := TOSWFBOHandle.Create;
  Framebuffers[bdSouthWest] := TOSWFBOHandle.Create;
  Framebuffers[bdSouth] := TOSWFBOHandle.Create;
  Framebuffers[bdSouthEast] := TOSWFBOHandle.Create;
end;
{ @end $77919C }

{ @routine $779234 TXTerrainBorders_DestroyFBO }
procedure TXTerrainBorders.DestroyFBO;
begin
  Framebuffers[bdNorthWest].Free;
  Framebuffers[bdNorth].Free;
  Framebuffers[bdNorthEast].Free;
  Framebuffers[bdWest].Free;
  Framebuffers[bdEast].Free;
  Framebuffers[bdSouthWest].Free;
  Framebuffers[bdSouth].Free;
  Framebuffers[bdSouthEast].Free;
end;
{ @end $779234 }

{ @routine $7792A4 TXTerrainBorders_Create }
constructor TXTerrainBorders.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  UseDisplayLists := True;
  PolygonFactor := 0.5;
  PolygonUnits := 0.5;
  Enabled := True;
  CreateTerrainData;
end;
{ @end $7792A4 }

{ @routine $779318 TXTerrainBorders_Destroy }
destructor TXTerrainBorders.Destroy;
begin
  DestroyTerrainData;
  inherited Destroy;
end;
{ @end $779318 }

{ @routine $779344 TXTerrainBorders_SetWidthStep }
procedure TXTerrainBorders.SetWidthStep(Size, Step: Single);
begin
  BorderSize := Size;
  SamplingStep := Step;
  ReinitData;
  ReinitHF;
end;
{ @end $779344 }

{ @routine $779370 TXTerrainBorders_ResetTileData }
procedure TXTerrainBorders.ResetTileData(Value: Byte);
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].ResetTileData(Value);
    Grids[bdNorthEast].ResetTileData(Value);
    Grids[bdSouthEast].ResetTileData(Value);
    Grids[bdSouthWest].ResetTileData(Value);
    Grids[bdNorth].ResetTileData(Value);
    Grids[bdSouth].ResetTileData(Value);
    Grids[bdWest].ResetTileData(Value);
    Grids[bdEast].ResetTileData(Value);
  end;
end;
{ @end $779370 }

procedure TXTerrainBorders.ResetRandomHeight;
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].ResetRandomHeight;
    Grids[bdNorthEast].ResetRandomHeight;
    Grids[bdSouthEast].ResetRandomHeight;
    Grids[bdSouthWest].ResetRandomHeight;
    Grids[bdNorth].ResetRandomHeight;
    Grids[bdSouth].ResetRandomHeight;
    Grids[bdWest].ResetRandomHeight;
    Grids[bdEast].ResetRandomHeight;
  end;
end;

{ @routine $7793EC TXTerrainBorders_ColorTerrain }
procedure TXTerrainBorders.ColorTerrain(X, Y: Single; Mode: TXBrushColorOp; Blend: Boolean; Color: TVector4f; Radius: Byte; Circular: Boolean; Exponent: Single);
var GridX, GridY: Integer;
begin
  if Terrain <> nil then
  begin
    GridX := OSWGeometry.Floor(X * 2 + Terrain.Width + OSWGeometry.Trunc(BorderSize * 2));
    GridY := OSWGeometry.Floor(Y * 2 - Terrain.Height);
    Grids[bdNorthWest].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);

    GridX := OSWGeometry.Floor(X * 2 + Terrain.Width);
    GridY := OSWGeometry.Floor(Y * 2 - Terrain.Height);
    Grids[bdNorth].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);

    GridX := OSWGeometry.Floor(X * 2 - Terrain.Width);
    GridY := OSWGeometry.Floor(Y * 2 - Terrain.Height);
    Grids[bdNorthEast].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);

    GridX := OSWGeometry.Floor(X * 2 + Terrain.Width + OSWGeometry.Trunc(BorderSize * 2));
    GridY := OSWGeometry.Floor(Y * 2 + Terrain.Height);
    Grids[bdWest].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);

    GridX := OSWGeometry.Floor(X * 2 - Terrain.Width);
    GridY := OSWGeometry.Floor(Y * 2 + Terrain.Height);
    Grids[bdEast].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);

    GridX := OSWGeometry.Floor(X * 2 + Terrain.Width + OSWGeometry.Trunc(BorderSize * 2));
    GridY := OSWGeometry.Floor(Y * 2 + Terrain.Height + OSWGeometry.Trunc(BorderSize * 2));
    Grids[bdSouthWest].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);

    GridX := OSWGeometry.Floor(X * 2 + Terrain.Width);
    GridY := OSWGeometry.Floor(Y * 2 + Terrain.Height + OSWGeometry.Trunc(BorderSize * 2));
    Grids[bdSouth].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);

    GridX := OSWGeometry.Floor(X * 2 - Terrain.Width);
    GridY := OSWGeometry.Floor(Y * 2 + Terrain.Height + OSWGeometry.Trunc(BorderSize * 2));
    Grids[bdSouthEast].SetColorsData(GridX, GridY, Radius, Circular, Mode, Color, Blend, Exponent);
  end;
end;
{ @end $7793EC }

{ @routine $77984C TXTerrainBorders_PaintTerrain }
procedure TXTerrainBorders.PaintTerrain(X, Y: Single; const Tool: TBorderSurfaceTool; Apply: Boolean);
var
  Brush: TXTerrainUnion;
  AffectedRadius: Byte;
begin
  if Assigned(Terrain) and (Apply <> False) and (Tool.SurfaceIndex > -1) and not Tool.Ramp then
  begin
    Brush.Mode := stTile;
    Brush.SurfaceIndex := Tool.SurfaceIndex;
    Brush.Radius := Tool.Radius;
    Brush.Circular := Tool.Circular;
    Brush.Y := OSWGeometry.Floor(X * 2 + Terrain.Width + OSWGeometry.Trunc(BorderSize * 2));
    Brush.X := OSWGeometry.Floor(Y * 2 - Terrain.Height);
    Grids[bdNorthWest].SetTileData(Brush, AffectedRadius);

    Brush.Y := OSWGeometry.Floor(X * 2 + Terrain.Width);
    Brush.X := OSWGeometry.Floor(Y * 2 - Terrain.Height);
    Grids[bdNorth].SetTileData(Brush, AffectedRadius);

    Brush.Y := OSWGeometry.Floor(X * 2 - Terrain.Width);
    Brush.X := OSWGeometry.Floor(Y * 2 - Terrain.Height);
    Grids[bdNorthEast].SetTileData(Brush, AffectedRadius);

    Brush.Y := OSWGeometry.Floor(X * 2 + Terrain.Width + OSWGeometry.Trunc(BorderSize * 2));
    Brush.X := OSWGeometry.Floor(Y * 2 + Terrain.Height);
    Grids[bdWest].SetTileData(Brush, AffectedRadius);

    Brush.Y := OSWGeometry.Floor(X * 2 - Terrain.Width);
    Brush.X := OSWGeometry.Floor(Y * 2 + Terrain.Height);
    Grids[bdEast].SetTileData(Brush, AffectedRadius);

    Brush.Y := OSWGeometry.Floor(X * 2 + Terrain.Width + OSWGeometry.Trunc(BorderSize * 2));
    Brush.X := OSWGeometry.Floor(Y * 2 + Terrain.Height + OSWGeometry.Trunc(BorderSize * 2));
    Grids[bdSouthWest].SetTileData(Brush, AffectedRadius);

    Brush.Y := OSWGeometry.Floor(X * 2 + Terrain.Width);
    Brush.X := OSWGeometry.Floor(Y * 2 + Terrain.Height + OSWGeometry.Trunc(BorderSize * 2));
    Grids[bdSouth].SetTileData(Brush, AffectedRadius);

    Brush.Y := OSWGeometry.Floor(X * 2 - Terrain.Width);
    Brush.X := OSWGeometry.Floor(Y * 2 + Terrain.Height + OSWGeometry.Trunc(BorderSize * 2));
    Grids[bdSouthEast].SetTileData(Brush, AffectedRadius);
  end;
end;
{ @end $77984C }

{ @routine $779C48 TXTerrainBorders_RaiseTerrain }
procedure TXTerrainBorders.RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].RaiseTerrain(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdNorth].RaiseTerrain(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Square, Radius, Delta);
    Grids[bdNorthEast].RaiseTerrain(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdWest].RaiseTerrain(-Y, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdEast].RaiseTerrain(-Y, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdSouthWest].RaiseTerrain(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdSouth].RaiseTerrain(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Square, Radius, Delta);
    Grids[bdSouthEast].RaiseTerrain(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
  end;
end;
{ @end $779C48 }

{ @routine $779ED0 TXTerrainBorders_LowerTerrain }
procedure TXTerrainBorders.LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].LowerTerrain(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdNorth].LowerTerrain(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Square, Radius, Delta);
    Grids[bdNorthEast].LowerTerrain(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdWest].LowerTerrain(-Y, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdEast].LowerTerrain(-Y, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdSouthWest].LowerTerrain(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
    Grids[bdSouth].LowerTerrain(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Square, Radius, Delta);
    Grids[bdSouthEast].LowerTerrain(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Square, Radius, Delta);
  end;
end;
{ @end $779ED0 }

{ @routine $77A158 TXTerrainBorders_Plateau }
procedure TXTerrainBorders.Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean);
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].Plateau(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Apply);
    Grids[bdNorth].Plateau(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Circular, Radius, Apply);
    Grids[bdNorthEast].Plateau(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Apply);
    Grids[bdWest].Plateau(-Y, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Apply);
    Grids[bdEast].Plateau(-Y, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Apply);
    Grids[bdSouthWest].Plateau(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Apply);
    Grids[bdSouth].Plateau(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Circular, Radius, Apply);
    Grids[bdSouthEast].Plateau(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Apply);
  end;
end;
{ @end $77A158 }

{ @routine $77A3E8 TXTerrainBorders_Smooth }
procedure TXTerrainBorders.Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte);
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].Smooth(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius);
    Grids[bdNorth].Smooth(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Circular, Radius);
    Grids[bdNorthEast].Smooth(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius);
    Grids[bdWest].Smooth(-Y, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius);
    Grids[bdEast].Smooth(-Y, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius);
    Grids[bdSouthWest].Smooth(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius);
    Grids[bdSouth].Smooth(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Circular, Radius);
    Grids[bdSouthEast].Smooth(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius);
  end;
end;
{ @end $77A3E8 }

{ @routine $77A658 TXTerrainBorders_RandomHeight }
procedure TXTerrainBorders.RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single);
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].RandomHeight(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Amplitude);
    Grids[bdNorth].RandomHeight(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Circular, Radius, Amplitude);
    Grids[bdNorthEast].RandomHeight(-Y + (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Amplitude);
    Grids[bdWest].RandomHeight(-Y, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Amplitude);
    Grids[bdEast].RandomHeight(-Y, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Amplitude);
    Grids[bdSouthWest].RandomHeight(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X + (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Amplitude);
    Grids[bdSouth].RandomHeight(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X, Circular, Radius, Amplitude);
    Grids[bdSouthEast].RandomHeight(-Y - (Terrain.Height + OSWGeometry.Trunc(BorderSize)) div 2, X - (Terrain.Width + OSWGeometry.Trunc(BorderSize)) div 2, Circular, Radius, Amplitude);
  end;
end;
{ @end $77A658 }

{ @routine $77A8E0 TXTerrainBorders_ReinitBorders }
procedure TXTerrainBorders.ReinitBorders;
begin
  ReinitHF;
  ReinitData;
end;
{ @end $77A8E0 }

{ @routine $77A8F4 TXTerrainBorders_ReinitData }
procedure TXTerrainBorders.ReinitData;
begin
  if Terrain <> nil then
  begin
    Grids[bdNorthWest].SetSize(OSWGeometry.Round(BorderSize), OSWGeometry.Round(BorderSize));
    Grids[bdNorthEast].SetSize(OSWGeometry.Round(BorderSize), OSWGeometry.Round(BorderSize));
    Grids[bdSouthEast].SetSize(OSWGeometry.Round(BorderSize), OSWGeometry.Round(BorderSize));
    Grids[bdSouthWest].SetSize(OSWGeometry.Round(BorderSize), OSWGeometry.Round(BorderSize));
    Grids[bdNorth].SetSize(OSWGeometry.Round(BorderSize), Terrain.Width);
    Grids[bdSouth].SetSize(OSWGeometry.Round(BorderSize), Terrain.Width);
    Grids[bdWest].SetSize(Terrain.Height, OSWGeometry.Round(BorderSize));
    Grids[bdEast].SetSize(Terrain.Height, OSWGeometry.Round(BorderSize));
  end;
end;
{ @end $77A8F4 }

{ @routine $77AA2C TXTerrainBorders_ReinitHF }
procedure TXTerrainBorders.ReinitHF;
begin
  if Terrain <> nil then
  begin
    Fields[bdNorthWest].XSampling.SetMin(-BorderSize / 2);
    Fields[bdNorthWest].XSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdNorthWest].XSampling.SetStep(SamplingStep);
    Fields[bdNorthWest].YSampling.SetMin(-BorderSize / 2);
    Fields[bdNorthWest].YSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdNorthWest].YSampling.SetStep(SamplingStep);
    Fields[bdNorthWest].FPosition.SetPoint(-(Terrain.Width / 2 + BorderSize / 2), 0, -(Terrain.Height / 2 + BorderSize / 2));

    Fields[bdNorthEast].XSampling.SetMin(-BorderSize / 2);
    Fields[bdNorthEast].XSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdNorthEast].XSampling.SetStep(SamplingStep);
    Fields[bdNorthEast].YSampling.SetMin(-BorderSize / 2);
    Fields[bdNorthEast].YSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdNorthEast].YSampling.SetStep(SamplingStep);
    Fields[bdNorthEast].FPosition.SetPoint((Terrain.Width / 2 + BorderSize / 2), 0, -(Terrain.Height / 2 + BorderSize / 2));

    Fields[bdSouthWest].XSampling.SetMin(-BorderSize / 2);
    Fields[bdSouthWest].XSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdSouthWest].XSampling.SetStep(SamplingStep);
    Fields[bdSouthWest].YSampling.SetMin(-BorderSize / 2);
    Fields[bdSouthWest].YSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdSouthWest].YSampling.SetStep(SamplingStep);
    Fields[bdSouthWest].FPosition.SetPoint(-(Terrain.Width / 2 + BorderSize / 2), 0, (Terrain.Height / 2 + BorderSize / 2));

    Fields[bdSouthEast].XSampling.SetMin(-BorderSize / 2);
    Fields[bdSouthEast].XSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdSouthEast].XSampling.SetStep(SamplingStep);
    Fields[bdSouthEast].YSampling.SetMin(-BorderSize / 2);
    Fields[bdSouthEast].YSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdSouthEast].YSampling.SetStep(SamplingStep);
    Fields[bdSouthEast].FPosition.SetPoint((Terrain.Width / 2 + BorderSize / 2), 0, (Terrain.Height / 2 + BorderSize / 2));

    Fields[bdNorth].XSampling.SetMin(-Terrain.Width / 2);
    Fields[bdNorth].XSampling.SetMax(Terrain.Width / 2 + 0.5);
    Fields[bdNorth].XSampling.SetStep(SamplingStep);
    Fields[bdNorth].YSampling.SetMin(-BorderSize / 2);
    Fields[bdNorth].YSampling.SetMax(BorderSize / 2 + 0.5 - SamplingStep);
    Fields[bdNorth].YSampling.SetStep(SamplingStep);
    Fields[bdNorth].FPosition.SetPoint(0, 0, -(Terrain.Height / 2 + BorderSize / 2));

    Fields[bdSouth].XSampling.SetMin(-Terrain.Width / 2);
    Fields[bdSouth].XSampling.SetMax(Terrain.Width / 2 + 0.5);
    Fields[bdSouth].XSampling.SetStep(SamplingStep);
    Fields[bdSouth].YSampling.SetMin(-BorderSize / 2 + SamplingStep);
    Fields[bdSouth].YSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdSouth].YSampling.SetStep(SamplingStep);
    Fields[bdSouth].FPosition.SetPoint(0, 0, (Terrain.Height / 2 + BorderSize / 2));

    Fields[bdWest].XSampling.SetMin(-BorderSize / 2 + SamplingStep);
    Fields[bdWest].XSampling.SetMax(BorderSize / 2 + 0.5);
    Fields[bdWest].XSampling.SetStep(SamplingStep);
    Fields[bdWest].YSampling.SetMin(-Terrain.Height / 2);
    Fields[bdWest].YSampling.SetMax(Terrain.Height / 2 + 0.5);
    Fields[bdWest].YSampling.SetStep(SamplingStep);
    Fields[bdWest].FPosition.SetPoint(-(Terrain.Width / 2 + BorderSize / 2), 0, 0);

    Fields[bdEast].XSampling.SetMin(-BorderSize / 2);
    Fields[bdEast].XSampling.SetMax(BorderSize / 2 + 0.5 - SamplingStep);
    Fields[bdEast].XSampling.SetStep(SamplingStep);
    Fields[bdEast].YSampling.SetMin(-Terrain.Height / 2);
    Fields[bdEast].YSampling.SetMax(Terrain.Height / 2 + 0.5);
    Fields[bdEast].YSampling.SetStep(SamplingStep);
    Fields[bdEast].FPosition.SetPoint((Terrain.Width / 2 + BorderSize / 2), 0, 0);

    if not (tdlcHeights in Dirty[bdNorthWest]) then Include(Dirty[bdNorthWest], tdlcHeights);
    if not (tdlcHeights in Dirty[bdNorth]) then Include(Dirty[bdNorth], tdlcHeights);
    if not (tdlcHeights in Dirty[bdNorthEast]) then Include(Dirty[bdNorthEast], tdlcHeights);
    if not (tdlcHeights in Dirty[bdWest]) then Include(Dirty[bdWest], tdlcHeights);
    if not (tdlcHeights in Dirty[bdEast]) then Include(Dirty[bdEast], tdlcHeights);
    if not (tdlcHeights in Dirty[bdSouthWest]) then Include(Dirty[bdSouthWest], tdlcHeights);
    if not (tdlcHeights in Dirty[bdSouth]) then Include(Dirty[bdSouth], tdlcHeights);
    if not (tdlcHeights in Dirty[bdSouthEast]) then Include(Dirty[bdSouthEast], tdlcHeights);
    EdgesReady := False;
  end;
end;
{ @end $77AA2C }

{ @routine $77B6E4 TXTerrainBorders_NormalizeTerrainData }
procedure TXTerrainBorders.NormalizeTerrainData;
var
  UnreferencedLocal: array[0..3] of Byte; // The FPC frame leaves these four bytes unused before its spill slots.
  X, Y: Integer;

  // @nested $77B3F0 NormalizeVert
  procedure NormalizeVert(A, B: TXTerrainDataLite); // @addr $77B3F0
  var I, Edge: Integer;
    Sum: Single;
    Count: Integer;
  begin
    Edge := A.Height;
    for I := 0 to A.Width do
    begin
      Sum := 0;
      Count := 0;
      if I <> 0 then
      begin
        Sum := Sum + A.GetHeightData(I - 1, Edge);
        Sum := Sum + B.GetHeightData(I - 1, 0);
        Sum := Sum + A.GetHeightData(I - 1, Edge - 1);
        Sum := Sum + B.GetHeightData(I - 1, 1);
        Count := Count + 4;
      end;
      Sum := Sum + A.GetHeightData(I, Edge);
      Sum := Sum + B.GetHeightData(I, 0);
      Sum := Sum + A.GetHeightData(I, Edge - 1);
      Sum := Sum + B.GetHeightData(I, 1);
      Count := Count + 4;
      if I <> B.Width then
      begin
        Sum := Sum + A.GetHeightData(I + 1, Edge);
        Sum := Sum + B.GetHeightData(I + 1, 0);
        Sum := Sum + A.GetHeightData(I + 1, Edge - 1);
        Sum := Sum + B.GetHeightData(I + 1, 1);
        Count := Count + 4;
      end;
      A.SetHeightData(I, Edge, Sum / Count);
      B.SetHeightData(I, 0, Sum / Count);
    end;
  end;

  // @nested $77B568 NormalizeHor
  procedure NormalizeHor(A, B: TXTerrainDataLite); // @addr $77B568
  var I, Edge: Integer;
    Sum: Single;
    Count: Integer;
  begin
    Edge := A.Width;
    for I := 0 to A.Height do
    begin
      Sum := 0;
      Count := 0;
      if I <> 0 then
      begin
        Sum := Sum + A.GetHeightData(Edge, I - 1);
        Sum := Sum + B.GetHeightData(0, I - 1);
        Sum := Sum + A.GetHeightData(Edge - 1, I - 1);
        Sum := Sum + B.GetHeightData(1, I - 1);
        Count := Count + 4;
      end;
      Sum := Sum + A.GetHeightData(Edge, I);
      Sum := Sum + B.GetHeightData(0, I);
      Sum := Sum + A.GetHeightData(Edge - 1, I);
      Sum := Sum + B.GetHeightData(1, I);
      Count := Count + 4;
      if Edge <> B.Width then
      begin
        Sum := Sum + A.GetHeightData(Edge, I + 1);
        Sum := Sum + B.GetHeightData(0, I + 1);
        Sum := Sum + A.GetHeightData(Edge - 1, I + 1);
        Sum := Sum + B.GetHeightData(1, I + 1);
        Count := Count + 4;
      end;
      A.SetHeightData(Edge, I, Sum / Count);
      B.SetHeightData(0, I, Sum / Count);
    end;
  end;

begin
  if Terrain <> nil then
  begin
    NormalizeVert(Grids[bdNorthWest], Grids[bdNorth]);
    NormalizeVert(Grids[bdNorth], Grids[bdNorthEast]);
    NormalizeVert(Grids[bdSouthWest], Grids[bdSouth]);
    NormalizeVert(Grids[bdSouth], Grids[bdSouthEast]);
    NormalizeHor(Grids[bdNorthWest], Grids[bdWest]);
    NormalizeHor(Grids[bdWest], Grids[bdSouthWest]);
    NormalizeHor(Grids[bdNorthEast], Grids[bdEast]);
    NormalizeHor(Grids[bdEast], Grids[bdSouthEast]);

    Y := Grids[bdNorthWest].Height;
    X := Grids[bdNorthWest].Width;
    Grids[bdNorthWest].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height));
    Y := 0;
    X := Grids[bdNorthEast].Width;
    Grids[bdNorthEast].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height));
    Y := 0;
    X := 0;
    Grids[bdSouthEast].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, 0));
    Y := Grids[bdSouthWest].Height;
    X := 0;
    Grids[bdSouthWest].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(0, 0));

    X := Grids[bdNorth].Width;
    for Y := 0 to Grids[bdNorth].Height do
      Grids[bdNorth].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(Y, Terrain.TerrainData.Height));

    X := 0;
    for Y := 0 to Grids[bdSouth].Height do
      Grids[bdSouth].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(Y, 0));

    Y := Grids[bdWest].Height;
    for X := 0 to Grids[bdWest].Width do
      Grids[bdWest].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(0, Grids[bdWest].Width - X));

    Y := 0;
    for X := 0 to Grids[bdEast].Width do
      Grids[bdEast].SetHeightData(X, Y, Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Grids[bdEast].Width - X));
    EdgesReady := True;
  end;
end;
{ @end $77B6E4 }

{ @routine $77B99C TXTerrainBorders_PrepareMaterial }
procedure TXTerrainBorders.PrepareMaterial(Material: TOSWMaterial);
var
  TerrainMaterial: TOSWMaterial;
  MaterialIndex: Integer;
begin
  TerrainMaterial := nil;
  MaterialIndex := 1;
  if (Terrain.TerrainSet <> nil) and (Terrain.TerrainSet.GetDefaultTileBlock <> nil) then
    MaterialIndex := Terrain.TerrainSet.GetDefaultTileBlock.FLibMatIndex;
  if (Terrain.FHeightField.MaterialLibrary <> nil) and
    (MaterialIndex >= 0) and
    (MaterialIndex < Terrain.FHeightField.MaterialLibrary.Materials.Count) then
    TerrainMaterial := Terrain.FHeightField.MaterialLibrary.Materials.GetItems(MaterialIndex).Material;
  if TerrainMaterial <> nil then
  begin
    Material.GetTexture.SetFilteringQuality(TerrainMaterial.GetTexture.FilteringQuality);
    Material.GetTexture.SetTextureFormat(tfRGB);
    Material.GetTexture.SetMinFilter(miLinearMipmapLinear);
    Material.GetTexture.SetMagFilter(maLinear);
    Material.GetTexture.SetImageAlpha(TerrainMaterial.GetTexture.ImageAlpha);
    Material.GetTexture.SetDisabled(TerrainMaterial.GetTexture.Disabled);
    Material.FrontProperties.Assign(TerrainMaterial.FrontProperties);
    Material.BackProperties.Assign(TerrainMaterial.BackProperties);
    Material.FrontProperties.Diffuse.SetColorVector(clrWhite);
    Material.BackProperties.Diffuse.SetColorVector(clrWhite);
  end
  else
  begin
    Material.GetTexture.SetDisabled(False);
    Material.GetTexture.SetTextureMode(tmModulate);
    Material.GetTexture.SetTextureFormat(tfRGB);
    Material.GetTexture.SetMinFilter(miLinearMipmapLinear);
    Material.GetTexture.SetMagFilter(maLinear);
    Material.FrontProperties.Diffuse.SetColorVector(clrWhite);
    Material.BackProperties.Diffuse.SetColorVector(clrWhite);
  end;
end;
{ @end $77B99C }

{ @routine $77BEB8 TXTerrainBorders_MultMaterial2Field }
procedure TXTerrainBorders.MultMaterial2Field(Grid: TXTerrainDataLite; X, Y: Single; var Faces: TMultMaterialLayerArray; var Count: Byte);
var
  OffsetX, OffsetY: Single;
  DistinctCount, I, J: Integer;
  Cell: TXTileInf;
  UsedTiles: TTileIndexSet;
  Values: array[0..3] of Byte;
  Mask, Variant, SrcX, SrcY, TileIndex: Integer;
  CornerX, CornerY, LayerCount: Byte;
  Found: Boolean;
  Tile: TXTileBlock;

  // @nested $77BBA0 IssueMultMatArElement
  procedure IssueMultMatArElement(Index, Material: Byte; Width, Height, TileSize: Integer; U, V: Single; Rotation: Byte; FlipV, Reverse: Boolean; LayerMode: TMaterialDepth); // @addr $77BBA0

    // @nested $77BB68 Shifted
    function Shifted(Corner: Byte): Byte; // @addr $77BB68
    begin
      if not Reverse then Result := (Corner + Rotation) mod 4
      else Result := 3 - ((Corner + Rotation) mod 4);
    end;

  begin
    with Faces[Index] do
    begin
      MaterialIndex := Material;
      Mode := LayerMode;
      with TextureCoords[Shifted(0)] do
      begin
        S := U / Width + OffsetX;
        T := V / Height + OffsetY;
        if FlipV then T := 1 - T;
      end;
      with TextureCoords[Shifted(1)] do
      begin
        S := (TileSize + U) / Width - OffsetX;
        T := V / Height + OffsetY;
        if FlipV then T := 1 - T;
      end;
      with TextureCoords[Shifted(2)] do
      begin
        S := (TileSize + U) / Width - OffsetX;
        T := (TileSize + V) / Height - OffsetY;
        if FlipV then T := 1 - T;
      end;
      with TextureCoords[Shifted(3)] do
      begin
        S := U / Width + OffsetX;
        T := (TileSize + V) / Height - OffsetY;
        if FlipV then T := 1 - T;
      end;
    end;
  end;
  // @nested $77BD50 IssueMultAlphaMatArElement
  procedure IssueMultAlphaMatArElement(Index, Material: Byte; Width, Height, TileSize: Integer; U, V: Single; Rotation: Byte; FlipV, Reverse: Boolean; LayerMode: TMaterialDepth); // @addr $77BD50

    // @nested $77BD18 Shifted
    function Shifted(Corner: Byte): Byte; // @addr $77BD18
    begin
      if not Reverse then Result := (Corner + Rotation) mod 4
      else Result := 3 - ((Corner + Rotation) mod 4);
    end;

  begin
    with Faces[Index] do
    begin
      with SecondTextureCoords[Shifted(0)] do
      begin
        S := U / Width + OffsetX;
        T := V / Height + OffsetY;
        if FlipV then T := 1 - T;
      end;
      with SecondTextureCoords[Shifted(1)] do
      begin
        S := (TileSize + U) / Width - OffsetX;
        T := V / Height + OffsetY;
        if FlipV then T := 1 - T;
      end;
      with SecondTextureCoords[Shifted(2)] do
      begin
        S := (TileSize + U) / Width - OffsetX;
        T := (TileSize + V) / Height - OffsetY;
        if FlipV then T := 1 - T;
      end;
      with SecondTextureCoords[Shifted(3)] do
      begin
        S := U / Width + OffsetX;
        T := (TileSize + V) / Height - OffsetY;
        if FlipV then T := 1 - T;
      end;
    end;
  end;

begin
  Count := 0;
  UsedTiles := [];
  DistinctCount := 0;
  Cell := Grid.GetTileInf(OSWGeometry.Round(X) + Grid.Width div 2, OSWGeometry.Round(Y) + Grid.Height div 2);
  DistinctCount := 0;
  for I := 0 to 3 do
  begin
    CornerX := Cell.Corners[I div 2, I mod 2];
    Found := False;
    for J := 0 to DistinctCount - 1 do
      if Values[J] = CornerX then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Values[DistinctCount] := CornerX;
      Inc(DistinctCount);
    end;
  end;
  for I := 0 to DistinctCount - 1 do
    for J := I + 1 to DistinctCount - 1 do
      if Values[I] > Values[J] then
      begin
        CornerX := Values[I];
        Values[I] := Values[J];
        Values[J] := CornerX;
      end;
  LayerCount := 0;
  for J := 0 to DistinctCount - 1 do
  begin
    Mask := 0;
    TileIndex := Values[J];
    if Values[J] = Cell.Corners[0, 0] then Inc(Mask, 8);
    if Values[J] = Cell.Corners[1, 0] then Inc(Mask, 4);
    if Values[J] = Cell.Corners[0, 1] then Inc(Mask, 2);
    if Values[J] = Cell.Corners[1, 1] then Inc(Mask);
    Tile := Terrain.TerrainSet.GetTileBlock(TileIndex);
    case Tile.FTileScheme of
      tsSingle:
        begin
          if (DistinctCount = 1) or (J = 0) then Mask := 15;
          Variant := MaskToTile(Byte(Mask), Cell.Variant, XMath.TXTileType(Tile.FTileType));
          case Tile.FTileType of
            XTile.ttUsual:
              begin
                SrcX := (Variant div Tile.FCols) * Tile.FTileSize;
                SrcY := (Variant mod Tile.FCols) * Tile.FTileSize;
                OffsetX := Tile.FXOffset;
                OffsetY := Tile.FYOffset;
              end;
            XTile.ttExtended:
              begin
                SrcX := (Variant div Integer(Tile.FCols)) * Tile.FTileSize;
                SrcY := (Variant mod Integer(Tile.FCols)) * Tile.FTileSize;
                OffsetX := Tile.FXOffset;
                OffsetY := Tile.FYOffset;
              end;
          end;
          IssueMultMatArElement(LayerCount, Tile.FLibMatIndex, Tile.TileWidth, Tile.TileHeight, Tile.FTileSize, SrcX, SrcY, 0, True, False, tex1);
          Inc(LayerCount);
        end;
      tsDouble:
        begin
          OffsetX := 1 / 256;
          OffsetY := 1 / 256;
          SrcX := ((OSWGeometry.Round(X) + Grid.Width div 2) mod Tile.FRows) * Tile.FTileSize;
          SrcY := ((OSWGeometry.Round(Y) + Grid.Height div 2) mod Tile.FRows) * Tile.FTileSize;
          IssueMultMatArElement(LayerCount, Tile.FLibMatIndex, Tile.TileWidth, Tile.TileHeight, Tile.FTileSize, SrcX, SrcY, 0, False, True, tex1);
          if J = 0 then
          begin
            Mask := 0;
            Variant := Mask2ToTile(Byte(Mask), Cell.Variant);
          end
          else
          begin
            if Mask = 15 then Mask := 0;
            Variant := Mask2ToTile(Byte(Mask), Cell.Variant);
          end;
          SrcX := (Variant div Tile.FAlphaCols) * Tile.FAlphaTileSize;
          SrcY := (Variant mod Tile.FAlphaCols) * Tile.FAlphaTileSize;
          IssueMultAlphaMatArElement(LayerCount, Tile.FAlphaLibMatIndex, Tile.FAlphaRows * Tile.FAlphaTileSize,
            Tile.FAlphaCols * Tile.FAlphaTileSize, Tile.FAlphaTileSize, SrcX, SrcY, 2, True, False, tex2);
          Inc(LayerCount);
        end;
    end;
  end;
  Count := LayerCount;
end;
{ @end $77BEB8 }

{ @routine $77C264 TXTerrainBorders_RenderTilesToTexture }
procedure TXTerrainBorders.RenderTilesToTexture(var RCI: TRenderContextInfo; Grid: TXTerrainDataLite; Material: TOSWMaterial; Framebuffer: TOSWFBOHandle);
const
  TextureOrigin = -BorderTextureSize / 2;
var
  UseColor: THeightFieldColorMode;
  ColorFace, ColorMode: Cardinal;
  BlendSource: TBlendFunction;
  BlendDestination: TDstBlendFunction;
  Depth: TComparisonFunction;
  ColorMaterial, Lighting, Fog, TextureEnabled, TexMatIdentity: Boolean;
  Y, X, Layer, ActiveMatIndex, MatIndex: Integer;
  U, V, StepX, StepY: Single;
  Faces: TMultMaterialLayerArray;
  Count: Byte;
  Color: TVector4f;
  SeasonMat: TMatrix;
  MatLib: TOSWLibMaterials;
begin
  if (Grid = nil) or (Grid.Width <= 0) or (Grid.Height <= 0) then Exit;
  PrepareMaterial(Material);
  if not Material.GetTexture.IsHandleAllocated then Material.GetTexture.GetHandle;
  if not GL_EXT_framebuffer_object then Exit;
  glMatrixMode($1700);
  glPushMatrix;
  glLoadIdentity;
  glScalef(2 / BorderTextureSize, 2 / BorderTextureSize, 1);
  glMatrixMode($1701);
  glPushMatrix;
  glLoadIdentity;
  glViewport(0, 0, BorderTextureSize, BorderTextureSize);
  UseColor := GetColorMode;
  Depth := RCI.States.DepthFunc;
  Lighting := stLighting in RCI.States.EnabledStates;
  Fog := stFog in RCI.States.EnabledStates;
  ColorMaterial := stColorMaterial in RCI.States.EnabledStates;
  ColorFace := RCI.States.ColorMaterialFace;
  ColorMode := RCI.States.ColorMaterialMode;
  BlendSource := RCI.States.BlendSourceAlpha;
  BlendDestination := RCI.States.BlendDestinationAlpha;
  TextureEnabled := stTexture2D in RCI.States.EnabledStates;
  RCI.States.BindFBOHandle(Framebuffer);
  glClear($4100);
  RCI.States.SetDepthFunc(cfLEqual);
  StepX := BorderTextureSize / Grid.Width;
  StepY := BorderTextureSize / Grid.Height;
  TexMatIdentity := Terrain.FHeightField.GetSeasonSet.TextureMatrixIdentity;
  if not TexMatIdentity then
    SeasonMat := Terrain.FHeightField.GetSeasonSet.TextureMatrix
  else
    SeasonMat := IdentityHmgMatrix;
  MatLib := Terrain.FHeightField.MaterialLibrary.Materials;
  ActiveMatIndex := -1;
  for X := 0 to Grid.Height - 1 do
  begin
    V := TextureOrigin + X * StepY;
    for Y := 0 to Grid.Width - 1 do
    begin
      U := TextureOrigin + Y * StepX;
      MultMaterial2Field(Grid, Y - Grid.Width div 2, X - Grid.Height div 2, Faces, Count);
      for Layer := 0 to Count - 1 do
      begin
        MatIndex := Faces[Layer].MaterialIndex;
        if MatIndex <> ActiveMatIndex then
        begin
          if ActiveMatIndex >= 0 then
          begin
            glEnd;
            if TexMatIdentity then
              MatLib.GetItems(ActiveMatIndex).UnApply(RCI)
            else
              MatLib.GetItems(ActiveMatIndex).UnApplyCustTexMatrix(RCI);
          end;
          ActiveMatIndex := MatIndex;
          if TexMatIdentity then
            MatLib.GetItems(ActiveMatIndex).Apply(RCI)
          else
            MatLib.GetItems(ActiveMatIndex).ApplyCustTexMatrix(RCI, SeasonMat);
          RCI.States.Disable(stLighting);
          RCI.States.Disable(stFog);
          glBegin(7);
        end;
        glMultiTexCoord2fARB($84C0, Faces[Layer].TextureCoords[3].S, Faces[Layer].TextureCoords[3].T);
        glMultiTexCoord2fARB($84C1, Faces[Layer].SecondTextureCoords[0].S, Faces[Layer].SecondTextureCoords[0].T);
        glVertex2f(U, V);
        glMultiTexCoord2fARB($84C0, Faces[Layer].TextureCoords[2].S, Faces[Layer].TextureCoords[2].T);
        glMultiTexCoord2fARB($84C1, Faces[Layer].SecondTextureCoords[1].S, Faces[Layer].SecondTextureCoords[1].T);
        glVertex2f(U + StepX, V);
        glMultiTexCoord2fARB($84C0, Faces[Layer].TextureCoords[1].S, Faces[Layer].TextureCoords[1].T);
        glMultiTexCoord2fARB($84C1, Faces[Layer].SecondTextureCoords[2].S, Faces[Layer].SecondTextureCoords[2].T);
        glVertex2f(U + StepX, V + StepY);
        glMultiTexCoord2fARB($84C0, Faces[Layer].TextureCoords[0].S, Faces[Layer].TextureCoords[0].T);
        glMultiTexCoord2fARB($84C1, Faces[Layer].SecondTextureCoords[3].S, Faces[Layer].SecondTextureCoords[3].T);
        glVertex2f(U, V + StepY);
      end;
    end;
  end;
  if ActiveMatIndex >= 0 then
  begin
    glEnd;
    if TexMatIdentity then
      MatLib.GetItems(ActiveMatIndex).UnApply(RCI)
    else
      MatLib.GetItems(ActiveMatIndex).UnApplyCustTexMatrix(RCI);
  end;
  RCI.States.ResetGLMaterialColors;
  if UseColor <> hfcmNone then
    for X := 0 to Grid.Height - 1 do
    begin
      V := TextureOrigin + X * StepY;
      for Y := 0 to Grid.Width - 1 do
      begin
        U := TextureOrigin + Y * StepX;
        MultMaterial2Field(Grid, Y - Grid.Width div 2, X - Grid.Height div 2, Faces, Count);
        for Layer := 0 to Count - 1 do
        begin
          if Terrain.FHeightField.GetSeasonSet.TextureMatrixIdentity then
            Terrain.FHeightField.MaterialLibrary.Materials.GetItems(Faces[Layer].MaterialIndex).Apply(RCI)
          else
            Terrain.FHeightField.MaterialLibrary.Materials.GetItems(Faces[Layer].MaterialIndex).ApplyCustTexMatrix(
              RCI, Terrain.FHeightField.GetSeasonSet.TextureMatrix);
          RCI.States.Disable(stLighting);
          RCI.States.Disable(stFog);
          RCI.States.Enable(stColorMaterial);
          RCI.States.SetGLColorMaterial($408, BorderColorMaterialModes[UseColor]);
          Color := Grid.GetColorData(X, Y);
          ScaleVector(Color, 0.5);
          RCI.States.Disable(stTexture2D);
          RCI.States.SetBlendFunc(bfDstColor, bfSrcAlpha);
          glBegin(7);
          glColor4fv(@Color);
          glVertex2f(U, V);
          glColor4fv(@Color);
          glVertex2f(U + StepX, V);
          glColor4fv(@Color);
          glVertex2f(U + StepX, V + StepY);
          glColor4fv(@Color);
          glVertex2f(U, V + StepY);
          glEnd;
          RCI.States.Disable(stColorMaterial);
          RCI.States.Enable(stTexture2D);
          if Terrain.FHeightField.GetSeasonSet.TextureMatrixIdentity then
            Terrain.FHeightField.MaterialLibrary.Materials.GetItems(Faces[Layer].MaterialIndex).UnApply(RCI)
          else
            Terrain.FHeightField.MaterialLibrary.Materials.GetItems(Faces[Layer].MaterialIndex).UnApplyCustTexMatrix(RCI);
        end;
      end;
    end;
  RCI.States.ResetGLMaterialColors;
  RCI.States.SetDepthFunc(Depth);
  RCI.States.UnbindFBOHandle(Framebuffer);
  RCI.States.SetGLState(stFog, Fog);
  RCI.States.SetGLState(stLighting, Lighting);
  if UseColor <> hfcmNone then
  begin
    RCI.States.SetBlendFunc(BlendSource, BlendDestination);
    RCI.States.SetGLState(stTexture2D, TextureEnabled);
    RCI.States.SetGLState(stColorMaterial, ColorMaterial);
    RCI.States.SetGLColorMaterial(ColorFace, ColorMode);
  end;
  glViewport(0, 0, RCI.ViewportSize.cx, RCI.ViewportSize.cy);
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);
  glPopMatrix;
  if Material.GetTexture.IsMipMapped and Assigned(glGenerateMipmapEXT) then
  begin
    Material.GetTexture.Apply(RCI);
    glGenerateMipmapEXT(Material.GetTexture.Image.NativeTextureTarget);
    Material.GetTexture.UnApply(RCI);
  end;
end;
{ @end $77C264 }

{ @routine $77CC40 TXTerrainBorders_DoRender }
procedure TXTerrainBorders.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  I, GridX, GridY, J: Integer;
  H: Single;
  Normal: TAffineVector;
  EdgeOverlap, StepX, StepY: Single;
  BuildSeam, OffsetEnabled: Boolean;
  Culling: TRenderContextClippingInfo;
  View, Projection: TMatrix;
  OldFactor, OldUnits: Single;

  function GetNormal(Grid: TXTerrainDataLite; X, Y: Integer): TAffineVector;
  var
    V: TAffineVector;
  begin
    V := YVector;
    if X + 1 <= Grid.Width then
      V[2] := (Grid.GetHeightData(X, Y) - Grid.GetHeightData(X + 1, Y)) + V[2];
    if X - 1 >= 0 then
      V[2] := (Grid.GetHeightData(X - 1, Y) - Grid.GetHeightData(X, Y)) + V[2];
    if Y + 1 <= Grid.Height then
      V[0] := (Grid.GetHeightData(X, Y) - Grid.GetHeightData(X, Y + 1)) + V[0];
    if Y - 1 >= 0 then
      V[0] := (Grid.GetHeightData(X, Y - 1) - Grid.GetHeightData(X, Y)) + V[0];
    Result := VectorNormalize(V);
  end;

  // @nested $77CA80 Draw
  procedure Draw(var List: TOSWListHandle; var Field: TOSWHeightField; var Changes: TXTerrainDataLiteChanges); // @addr $77CA80
  begin
    if UseDisplayLists then
    begin
      if List = nil then List := TOSWListHandle.Create;
      if (tdlcHeights in Changes) or (List.Handle = 0) then
      begin
        if List.Handle = 0 then List.AllocateHandle;
        glNewList(List.Handle, $1300);
        Field.BuildList(RCI);
        glEndList;
        Exclude(Changes, tdlcHeights);
      end;
      glCallList(List.Handle);
    end
    else
    begin
      if tdlcHeights in Changes then
      begin
        if Assigned(List) and (List.Handle <> 0) then List.DestroyHandle;
        Exclude(Changes, tdlcHeights);
      end;
      Field.BuildList(RCI);
    end;
  end;

  // @nested $77CB30 DrawExt
  function DrawExt(var List: TOSWListHandle; var SeamList: TOSWListHandle; var Field: TOSWHeightField; var Changes: TXTerrainDataLiteChanges): Boolean; // @addr $77CB30
  begin
    Result := False;
    if UseDisplayLists then
    begin
      if List = nil then List := TOSWListHandle.Create;
      if SeamList = nil then SeamList := TOSWListHandle.Create;
      if (tdlcHeights in Changes) or (List.Handle = 0) or (SeamList.Handle = 0) then
      begin
        if List.Handle = 0 then List.AllocateHandle;
        if SeamList.Handle = 0 then SeamList.AllocateHandle;
        glNewList(List.Handle, $1300);
        Field.BuildList(RCI);
        glEndList;
        Exclude(Changes, tdlcHeights);
        Result := True;
      end;
      glCallList(List.Handle);
    end
    else
    begin
      if tdlcHeights in Changes then
      begin
        if Assigned(List) and (List.Handle <> 0) then List.DestroyHandle;
        if Assigned(SeamList) and (SeamList.Handle <> 0) then SeamList.DestroyHandle;
        Exclude(Changes, tdlcHeights);
      end;
      Field.BuildList(RCI);
    end;
  end;

begin
  OffsetEnabled := stPolygonOffsetFill in RCI.States.EnabledStates;
  OldFactor := RCI.States.PolygonFactor;
  OldUnits := RCI.States.PolygonUnits;
  RCI.States.SetPolygonOffset(PolygonFactor, PolygonUnits);
  RCI.States.Enable(stPolygonOffsetFill);
  EdgeOverlap := 0.2;
  if not EdgesReady then NormalizeTerrainData;

  if tdlcTiles in Dirty[bdNorthWest] then
  begin
    RenderTilesToTexture(RCI, Grids[bdNorthWest], Fields[bdNorthWest].Material, Framebuffers[bdNorthWest]);
    if Fields[bdNorthWest].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdNorthWest], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdNorth] then
  begin
    RenderTilesToTexture(RCI, Grids[bdNorth], Fields[bdNorth].Material, Framebuffers[bdNorth]);
    if Fields[bdNorth].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdNorth], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdNorthEast] then
  begin
    RenderTilesToTexture(RCI, Grids[bdNorthEast], Fields[bdNorthEast].Material, Framebuffers[bdNorthEast]);
    if Fields[bdNorthEast].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdNorthEast], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdWest] then
  begin
    RenderTilesToTexture(RCI, Grids[bdWest], Fields[bdWest].Material, Framebuffers[bdWest]);
    if Fields[bdWest].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdWest], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdEast] then
  begin
    RenderTilesToTexture(RCI, Grids[bdEast], Fields[bdEast].Material, Framebuffers[bdEast]);
    if Fields[bdEast].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdEast], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdSouthWest] then
  begin
    RenderTilesToTexture(RCI, Grids[bdSouthWest], Fields[bdSouthWest].Material, Framebuffers[bdSouthWest]);
    if Fields[bdSouthWest].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdSouthWest], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdSouth] then
  begin
    RenderTilesToTexture(RCI, Grids[bdSouth], Fields[bdSouth].Material, Framebuffers[bdSouth]);
    if Fields[bdSouth].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdSouth], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdSouthEast] then
  begin
    RenderTilesToTexture(RCI, Grids[bdSouthEast], Fields[bdSouthEast].Material, Framebuffers[bdSouthEast]);
    if Fields[bdSouthEast].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdSouthEast], tdlcTiles);
  end;

  if Terrain.FHeightField.ShadowMap.LightShader.Enabled and Terrain.FHeightField.ShadowMap.LightShader.GetGLSLSupport then
  begin
    Terrain.FHeightField.ShadowMap.LightShader.SetShaderTarget(stNon);
    RCI.States.ApplyShader(Terrain.FHeightField.ShadowMap.LightShader, @RCI, Self);
  end;

  vBordersTriangleCount := 0;
  vBordersMeshCount := 0;
  glGetFloatv($0BA7, @Projection);
  View := RCI.ViewMatrix^;
  Culling.ViewPosition := RCI.CameraPosition;
  Culling.ViewDirection := RCI.CameraDirection;
  Culling.ClipDistance := RCI.Frustum.ClipDistance;
  Culling.FarClip := TOSWScene(RCI.Scene).CurrentCamera.NearPlane + TXHorizonRender(FParent).GetHDepthOfView;
  Culling.Planes := ExtractFrustumFromModelViewProjection(MatrixMultiply(View, Projection));

  if IsVolumeClipped1(Fields[bdNorthWest].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdNorthWest]), Culling) then
  begin
    Fields[bdNorthWest].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdNorthWest].AbsoluteMatrixAsAddress);
    Draw(DisplayLists[0], Fields[bdNorthWest], Dirty[bdNorthWest]);
    glPopMatrix;
    Fields[bdNorthWest].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdNorthWest]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if IsVolumeClipped1(Fields[bdNorthEast].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdNorthEast]), Culling) then
  begin
    Fields[bdNorthEast].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdNorthEast].AbsoluteMatrixAsAddress);
    Draw(DisplayLists[3], Fields[bdNorthEast], Dirty[bdNorthEast]);
    glPopMatrix;
    Fields[bdNorthEast].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdNorthEast]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if IsVolumeClipped1(Fields[bdSouthWest].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdSouthWest]), Culling) then
  begin
    Fields[bdSouthWest].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdSouthWest].AbsoluteMatrixAsAddress);
    Draw(DisplayLists[8], Fields[bdSouthWest], Dirty[bdSouthWest]);
    glPopMatrix;
    Fields[bdSouthWest].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdSouthWest]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if IsVolumeClipped1(Fields[bdSouthEast].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdSouthEast]), Culling) then
  begin
    Fields[bdSouthEast].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdSouthEast].AbsoluteMatrixAsAddress);
    Draw(DisplayLists[11], Fields[bdSouthEast], Dirty[bdSouthEast]);
    glPopMatrix;
    Fields[bdSouthEast].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdSouthEast]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if IsVolumeClipped1(Fields[bdSouth].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdSouth]), Culling) then
  begin
    Fields[bdSouth].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdSouth].AbsoluteMatrixAsAddress);
    BuildSeam := DrawExt(DisplayLists[9], DisplayLists[10], Fields[bdSouth], Dirty[bdSouth]);
    glPopMatrix;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then
      glNewList(DisplayLists[10].Handle, $1300);
    if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
    begin
      glBegin(4);
      for I := 0 to Terrain.Width - 1 do
      begin
        GridX := OSWGeometry.Round(SamplingStep);
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
        H := Grids[bdSouth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
          Normal[0] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
          Normal[2] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
        glVertex3f(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 + SamplingStep);

        GridX := 0;
        GridY := I + 1;
        H := Grids[bdSouth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if GridY > 0 then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, 0) - Terrain.TerrainData.GetHeightData(GridY, 0) + Normal[0];
        if GridY < Terrain.TerrainData.Width then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY, 0) - Terrain.TerrainData.GetHeightData(GridY + 1, 0) + Normal[0];
        Normal[2] := Terrain.TerrainData.GetHeightData(GridY, 1) - Terrain.TerrainData.GetHeightData(GridY, 0);
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
        if I = Terrain.Width - 1 then
          glVertex3f(I - Terrain.Width div 2 + 1 + EdgeOverlap, H, Terrain.Height div 2 - EdgeOverlap)
        else glVertex3f(I - Terrain.Width div 2 + 1, H, Terrain.Height div 2 - EdgeOverlap);

        GridX := 0;
        GridY := I;
        H := Grids[bdSouth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if GridY > 0 then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, 0) - Terrain.TerrainData.GetHeightData(GridY, 0) + Normal[0];
        if GridY < Terrain.TerrainData.Width then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY, 0) - Terrain.TerrainData.GetHeightData(GridY + 1, 0) + Normal[0];
        Normal[2] := Terrain.TerrainData.GetHeightData(GridY, 1) - Terrain.TerrainData.GetHeightData(GridY, 0);
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
        if I = 0 then
          glVertex3f(I - Terrain.Width div 2 - EdgeOverlap, H, Terrain.Height div 2 - EdgeOverlap)
        else glVertex3f(I - Terrain.Width div 2, H, Terrain.Height div 2 - EdgeOverlap);

        if I mod OSWGeometry.Round(SamplingStep) = 0 then
        begin
          GridX := OSWGeometry.Round(SamplingStep);
          GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          H := Grids[bdSouth].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
            Normal[0] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
            Normal[2] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
          glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 + SamplingStep);

          GridX := 0;
          GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          H := Grids[bdSouth].GetHeightData(GridX, GridY);
          Normal := YVector;
          if GridY > 0 then
            Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, 0) - Terrain.TerrainData.GetHeightData(GridY, 0) + Normal[0];
          if GridY < Terrain.TerrainData.Width then
            Normal[0] := Terrain.TerrainData.GetHeightData(GridY, 0) - Terrain.TerrainData.GetHeightData(GridY + 1, 0) + Normal[0];
          Normal[2] := Terrain.TerrainData.GetHeightData(GridY, 1) - Terrain.TerrainData.GetHeightData(GridY, 0);
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
          if I + SamplingStep >= Terrain.Width - 1 then
            glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2 + EdgeOverlap, H, Terrain.Height div 2 - EdgeOverlap)
          else glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 - EdgeOverlap);

          GridX := OSWGeometry.Round(SamplingStep);
          GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
          H := Grids[bdSouth].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
            Normal[0] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
            Normal[2] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
          glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 + SamplingStep);
        end;
      end;
      glEnd;
    end;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
    if UseDisplayLists then glCallList(DisplayLists[10].Handle);
    Fields[bdSouth].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdSouth]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if IsVolumeClipped1(Fields[bdNorth].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdNorth]), Culling) then
  begin
    Fields[bdNorth].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdNorth].AbsoluteMatrixAsAddress);
    BuildSeam := DrawExt(DisplayLists[1], DisplayLists[2], Fields[bdNorth], Dirty[bdNorth]);
    glPopMatrix;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then
      glNewList(DisplayLists[2].Handle, $1300);
    if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
    begin
      glBegin(4);
      for I := 0 to Terrain.Width - 1 do
      begin
        GridX := OSWGeometry.Round(Grids[bdNorth].Width - SamplingStep);
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
        H := Grids[bdNorth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
          Normal[0] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
          Normal[2] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
        glVertex3f(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 - SamplingStep);

        GridX := Grids[bdNorth].Width;
        GridY := I;
        H := Grids[bdNorth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if GridY > 0 then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) + Normal[0];
        if GridY < Terrain.TerrainData.Width then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY + 1, Terrain.TerrainData.Height) + Normal[0];
        Normal[2] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height - 1);
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
        if I = 0 then
          glVertex3f(I - Terrain.Width div 2 - EdgeOverlap, H, -Terrain.Height div 2 + EdgeOverlap)
        else glVertex3f(I - Terrain.Width div 2, H, -Terrain.Height div 2 + EdgeOverlap);

        GridX := Grids[bdNorth].Width;
        GridY := I + 1;
        H := Grids[bdNorth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if GridY > 0 then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) + Normal[0];
        if GridY < Terrain.TerrainData.Width then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY + 1, Terrain.TerrainData.Height) + Normal[0];
        Normal[2] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height - 1);
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
        if I = Terrain.Width - 1 then
          glVertex3f(I - Terrain.Width div 2 + 1 + EdgeOverlap, H, -Terrain.Height div 2 + EdgeOverlap)
        else glVertex3f(I - Terrain.Width div 2 + 1, H, -Terrain.Height div 2 + EdgeOverlap);

        if I mod OSWGeometry.Round(SamplingStep) = 0 then
        begin
          GridX := OSWGeometry.Round(Grids[bdNorth].Width - SamplingStep);
          GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          H := Grids[bdNorth].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
            Normal[0] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
            Normal[2] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
          glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 - SamplingStep);

          GridX := OSWGeometry.Round(Grids[bdNorth].Width - SamplingStep);
          GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
          H := Grids[bdNorth].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
            Normal[0] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
            Normal[2] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
          glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 - SamplingStep);

          GridX := Grids[bdNorth].Width;
          GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          H := Grids[bdNorth].GetHeightData(GridX, GridY);
          Normal := YVector;
          if GridY > 0 then
            Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) + Normal[0];
          if GridY < Terrain.TerrainData.Width then
            Normal[0] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY + 1, Terrain.TerrainData.Height) + Normal[0];
          Normal[2] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height - 1) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height);
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
          if I + SamplingStep >= Terrain.Width then
            glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2 + EdgeOverlap, H, -Terrain.Height div 2 + EdgeOverlap)
          else glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 + EdgeOverlap);
        end;
      end;
      glEnd;
    end;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
    if UseDisplayLists then glCallList(DisplayLists[2].Handle);
    Fields[bdNorth].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdNorth]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if IsVolumeClipped1(Fields[bdEast].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdEast]), Culling) then
  begin
    Fields[bdEast].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdEast].AbsoluteMatrixAsAddress);
    BuildSeam := DrawExt(DisplayLists[6], DisplayLists[7], Fields[bdEast], Dirty[bdEast]);
    glPopMatrix;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then
      glNewList(DisplayLists[7].Handle, $1300);
    if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
    begin
      glBegin(4);
      for I := 0 to Terrain.Height - 1 do
      begin
        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
        GridY := OSWGeometry.Round(SamplingStep);
        H := Grids[bdEast].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdEast].Height then
          Normal[0] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdEast].Width then
          Normal[2] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
        glVertex3f(Terrain.Width div 2 + SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Height div 2);

        GridX := I;
        GridY := 0;
        H := Grids[bdEast].GetHeightData(GridX, GridY);
        Normal := YVector;
        Normal[0] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width - 1, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX);
        if GridX > 0 then
          Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) + Normal[2];
        if GridX <= Terrain.TerrainData.Height then
          Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
        if I = 0 then
          glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2 - EdgeOverlap)
        else glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2);

        GridX := I + 1;
        GridY := 0;
        H := Grids[bdEast].GetHeightData(GridX, GridY);
        Normal := YVector;
        Normal[0] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width - 1, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX);
        if GridX > 0 then
          Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) + Normal[2];
        if GridX < Terrain.TerrainData.Height then
          Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
        if I = Terrain.Height - 1 then
          glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2 + 1 + EdgeOverlap)
        else glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2 + 1);

        if I mod OSWGeometry.Round(SamplingStep) = 0 then
        begin
          GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          GridY := OSWGeometry.Round(SamplingStep);
          H := Grids[bdEast].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdEast].Height then
            Normal[0] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdEast].Width then
            Normal[2] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
          glVertex3f(Terrain.Width div 2 + SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);

          GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep);
          GridY := OSWGeometry.Round(SamplingStep);
          H := Grids[bdEast].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdEast].Height then
            Normal[0] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdEast].Width then
            Normal[2] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
          glVertex3f(Terrain.Width div 2 + SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Height div 2);

          GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          GridY := 0;
          H := Grids[bdEast].GetHeightData(GridX, GridY);
          Normal := YVector;
          Normal[0] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width - 1, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX);
          if GridX > 0 then
            Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) + Normal[2];
          if GridX <= Terrain.TerrainData.Height then
            Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
          if I + SamplingStep >= Terrain.Height then
            glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2 + EdgeOverlap)
          else glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);
        end;
      end;
      glEnd;
    end;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
    if UseDisplayLists then glCallList(DisplayLists[7].Handle);
    Fields[bdEast].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdEast]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if IsVolumeClipped1(Fields[bdWest].GetAbsolutePosition, GetBoundingSphereRadius(Grids[bdWest]), Culling) then
  begin
    Fields[bdWest].Material.Apply(RCI);
    glPushMatrix;
    glMultMatrixf(Fields[bdWest].AbsoluteMatrixAsAddress);
    BuildSeam := DrawExt(DisplayLists[4], DisplayLists[5], Fields[bdWest], Dirty[bdWest]);
    glPopMatrix;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then
      glNewList(DisplayLists[5].Handle, $1300);
    if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
    begin
      glBegin(4);
      for I := 0 to Terrain.Height - 1 do
      begin
        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
        GridY := OSWGeometry.Round(Grids[bdWest].Height - SamplingStep);
        H := Grids[bdWest].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdWest].Height then
          Normal[0] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdWest].Width then
          Normal[2] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
        glVertex3f(-Terrain.Width div 2 - SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Height div 2);

        GridX := I + 1;
        GridY := OSWGeometry.Round(Grids[bdWest].Height);
        H := Grids[bdWest].GetHeightData(GridX, GridY);
        Normal := YVector;
        Normal[0] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(1, Terrain.TerrainData.Height - GridX);
        if GridX > 0 then
          Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) + Normal[2];
        if GridX <= Terrain.TerrainData.Height then
          Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
        if I = Terrain.Height - 1 then
          glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2 + 1 + EdgeOverlap)
        else glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2 + 1);

        GridX := I;
        GridY := OSWGeometry.Round(Grids[bdWest].Height);
        H := Grids[bdWest].GetHeightData(GridX, GridY);
        Normal := YVector;
        Normal[0] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(1, Terrain.TerrainData.Height - GridX);
        if GridX > 0 then
          Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) + Normal[2];
        if GridX <= Terrain.TerrainData.Height then
          Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
        if I = 0 then
          glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2 - EdgeOverlap)
        else glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2);

        if I mod OSWGeometry.Round(SamplingStep) = 0 then
        begin
          GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          GridY := OSWGeometry.Round(Grids[bdWest].Height - SamplingStep);
          H := Grids[bdWest].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdWest].Height then
            Normal[0] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdWest].Width then
            Normal[2] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
          glVertex3f(-Terrain.Width div 2 - SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);

          GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
          GridY := OSWGeometry.Round(Grids[bdWest].Height);
          H := Grids[bdWest].GetHeightData(GridX, GridY);
          Normal := YVector;
          Normal[0] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(1, Terrain.TerrainData.Height - GridX);
          if GridX > 0 then
            Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) + Normal[2];
          if GridX <= Terrain.TerrainData.Height then
            Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
          if I + SamplingStep >= Terrain.Height then
            glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2 + EdgeOverlap)
          else glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);

          GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep);
          GridY := OSWGeometry.Round(Grids[bdWest].Height - SamplingStep);
          H := Grids[bdWest].GetHeightData(GridX, GridY);
          Normal := YVector;
          if OSWGeometry.Round(GridY - SamplingStep) > 0 then
            Normal[0] := (Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdWest].Height then
            Normal[0] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
          if OSWGeometry.Round(GridX - SamplingStep) > 0 then
            Normal[2] := (Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
          if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdWest].Width then
            Normal[2] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
          NormalizeVector(Normal);
          glNormal3fv(@Normal);
          glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
          glVertex3f(-Terrain.Width div 2 - SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Height div 2);
        end;
      end;
      glEnd;
    end;
    if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
    if UseDisplayLists then glCallList(DisplayLists[5].Handle);
    Fields[bdWest].Material.UnApply(RCI);
    vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdWest]);
    vBordersMeshCount := vBordersMeshCount + 1;
  end;

  if Terrain.FHeightField.ShadowMap.LightShader.Enabled and Terrain.FHeightField.ShadowMap.LightShader.GetGLSLSupport then
    RCI.States.UnApplyShader(Terrain.FHeightField.ShadowMap.LightShader, @RCI);

  RCI.States.SetGLState(stPolygonOffsetFill, OffsetEnabled);
  RCI.States.SetPolygonOffset(OldFactor, OldUnits);
end;
{ @end $77CC40 }

{ @routine $7829A4 TXTerrainBorders_DoRenderPrepare }
procedure TXTerrainBorders.DoRenderPrepare(var RCI: TRenderContextInfo);
var
  I, GridX, GridY, J: Integer;
  H: Single;
  Normal: TAffineVector;
  EdgeOverlap, StepX, StepY: Single;
  BuildSeam, OffsetEnabled: Boolean;
  Culling: TRenderContextClippingInfo;
  View, Projection: TMatrix;
  OldFactor, OldUnits: Single;

  function GetNormal(Grid: TXTerrainDataLite; X, Y: Integer): TAffineVector;
  var
    V: TAffineVector;
  begin
    V := YVector;
    if X + 1 <= Grid.Width then
      V[2] := (Grid.GetHeightData(X, Y) - Grid.GetHeightData(X + 1, Y)) + V[2];
    if X - 1 >= 0 then
      V[2] := (Grid.GetHeightData(X - 1, Y) - Grid.GetHeightData(X, Y)) + V[2];
    if Y + 1 <= Grid.Height then
      V[0] := (Grid.GetHeightData(X, Y) - Grid.GetHeightData(X, Y + 1)) + V[0];
    if Y - 1 >= 0 then
      V[0] := (Grid.GetHeightData(X, Y - 1) - Grid.GetHeightData(X, Y)) + V[0];
    Result := VectorNormalize(V);
  end;

  // @nested $7827E4 Draw
  procedure Draw(var List: TOSWListHandle; var Field: TOSWHeightField; var Changes: TXTerrainDataLiteChanges); // @addr $7827E4
  begin
    if UseDisplayLists then
    begin
      if List = nil then List := TOSWListHandle.Create;
      if (tdlcHeights in Changes) or (List.Handle = 0) then
      begin
        if List.Handle = 0 then List.AllocateHandle;
        glNewList(List.Handle, $1300);
        Field.BuildList(RCI);
        glEndList;
        Exclude(Changes, tdlcHeights);
      end;
      glCallList(List.Handle);
    end
    else
    begin
      if tdlcHeights in Changes then
      begin
        if Assigned(List) and (List.Handle <> 0) then List.DestroyHandle;
        Exclude(Changes, tdlcHeights);
      end;
      Field.BuildList(RCI);
    end;
  end;

  // @nested $782894 DrawExt
  function DrawExt(var List: TOSWListHandle; var SeamList: TOSWListHandle; var Field: TOSWHeightField; var Changes: TXTerrainDataLiteChanges): Boolean; // @addr $782894
  begin
    Result := False;
    if UseDisplayLists then
    begin
      if List = nil then List := TOSWListHandle.Create;
      if SeamList = nil then SeamList := TOSWListHandle.Create;
      if (tdlcHeights in Changes) or (List.Handle = 0) or (SeamList.Handle = 0) then
      begin
        if List.Handle = 0 then List.AllocateHandle;
        if SeamList.Handle = 0 then SeamList.AllocateHandle;
        glNewList(List.Handle, $1300);
        Field.BuildList(RCI);
        glEndList;
        Exclude(Changes, tdlcHeights);
        Result := True;
      end;
      glCallList(List.Handle);
    end
    else
    begin
      if tdlcHeights in Changes then
      begin
        if Assigned(List) and (List.Handle <> 0) then List.DestroyHandle;
        if Assigned(SeamList) and (SeamList.Handle <> 0) then SeamList.DestroyHandle;
        Exclude(Changes, tdlcHeights);
      end;
      Field.BuildList(RCI);
    end;
  end;

begin
  OffsetEnabled := stPolygonOffsetFill in RCI.States.EnabledStates;
  OldFactor := RCI.States.PolygonFactor;
  OldUnits := RCI.States.PolygonUnits;
  RCI.States.SetPolygonOffset(PolygonFactor, PolygonUnits);
  RCI.States.Enable(stPolygonOffsetFill);
  EdgeOverlap := 0.2;
  if not EdgesReady then NormalizeTerrainData;

  if tdlcTiles in Dirty[bdNorthWest] then
  begin
    RenderTilesToTexture(RCI, Grids[bdNorthWest], Fields[bdNorthWest].Material, Framebuffers[bdNorthWest]);
    if Fields[bdNorthWest].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdNorthWest], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdNorth] then
  begin
    RenderTilesToTexture(RCI, Grids[bdNorth], Fields[bdNorth].Material, Framebuffers[bdNorth]);
    if Fields[bdNorth].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdNorth], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdNorthEast] then
  begin
    RenderTilesToTexture(RCI, Grids[bdNorthEast], Fields[bdNorthEast].Material, Framebuffers[bdNorthEast]);
    if Fields[bdNorthEast].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdNorthEast], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdWest] then
  begin
    RenderTilesToTexture(RCI, Grids[bdWest], Fields[bdWest].Material, Framebuffers[bdWest]);
    if Fields[bdWest].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdWest], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdEast] then
  begin
    RenderTilesToTexture(RCI, Grids[bdEast], Fields[bdEast].Material, Framebuffers[bdEast]);
    if Fields[bdEast].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdEast], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdSouthWest] then
  begin
    RenderTilesToTexture(RCI, Grids[bdSouthWest], Fields[bdSouthWest].Material, Framebuffers[bdSouthWest]);
    if Fields[bdSouthWest].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdSouthWest], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdSouth] then
  begin
    RenderTilesToTexture(RCI, Grids[bdSouth], Fields[bdSouth].Material, Framebuffers[bdSouth]);
    if Fields[bdSouth].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdSouth], tdlcTiles);
  end;

  if tdlcTiles in Dirty[bdSouthEast] then
  begin
    RenderTilesToTexture(RCI, Grids[bdSouthEast], Fields[bdSouthEast].Material, Framebuffers[bdSouthEast]);
    if Fields[bdSouthEast].Material.GetTexture.IsHandleAllocated or (not GL_EXT_framebuffer_object) then
      Exclude(Dirty[bdSouthEast], tdlcTiles);
  end;

  vBordersTriangleCount := 0;
  vBordersMeshCount := 0;
  glGetFloatv($0BA7, @Projection);
  View := RCI.ViewMatrix^;
  Culling.ViewPosition := RCI.CameraPosition;
  Culling.ViewDirection := RCI.CameraDirection;
  Culling.ClipDistance := RCI.Frustum.ClipDistance;
  Culling.FarClip := TOSWScene(RCI.Scene).CurrentCamera.NearPlane + TXHorizonRender(FParent).GetHDepthOfView;
  Culling.Planes := ExtractFrustumFromModelViewProjection(MatrixMultiply(View, Projection));

  Fields[bdNorthWest].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdNorthWest].AbsoluteMatrixAsAddress);
  Draw(DisplayLists[0], Fields[bdNorthWest], Dirty[bdNorthWest]);
  glPopMatrix;
  Fields[bdNorthWest].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdNorthWest]);
  vBordersMeshCount := vBordersMeshCount + 1;

  Fields[bdNorthEast].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdNorthEast].AbsoluteMatrixAsAddress);
  Draw(DisplayLists[3], Fields[bdNorthEast], Dirty[bdNorthEast]);
  glPopMatrix;
  Fields[bdNorthEast].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdNorthEast]);
  vBordersMeshCount := vBordersMeshCount + 1;

  Fields[bdSouthWest].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdSouthWest].AbsoluteMatrixAsAddress);
  Draw(DisplayLists[8], Fields[bdSouthWest], Dirty[bdSouthWest]);
  glPopMatrix;
  Fields[bdSouthWest].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdSouthWest]);
  vBordersMeshCount := vBordersMeshCount + 1;

  Fields[bdSouthEast].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdSouthEast].AbsoluteMatrixAsAddress);
  Draw(DisplayLists[11], Fields[bdSouthEast], Dirty[bdSouthEast]);
  glPopMatrix;
  Fields[bdSouthEast].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdSouthEast]);
  vBordersMeshCount := vBordersMeshCount + 1;

  Fields[bdSouth].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdSouth].AbsoluteMatrixAsAddress);
  BuildSeam := DrawExt(DisplayLists[9], DisplayLists[10], Fields[bdSouth], Dirty[bdSouth]);
  glPopMatrix;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then
    glNewList(DisplayLists[10].Handle, $1300);
  if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
  begin
    glBegin(4);
    for I := 0 to Terrain.Width - 1 do
    begin
      GridX := OSWGeometry.Round(SamplingStep);
      GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
      H := Grids[bdSouth].GetHeightData(GridX, GridY);
      Normal := YVector;
      if OSWGeometry.Round(GridY - SamplingStep) > 0 then
        Normal[0] := (Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
        Normal[0] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridX - SamplingStep) > 0 then
        Normal[2] := (Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
      if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
        Normal[2] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
      glVertex3f(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 + SamplingStep);

      GridX := 0;
      GridY := I + 1;
      H := Grids[bdSouth].GetHeightData(GridX, GridY);
      Normal := YVector;
      if GridY > 0 then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, 0) - Terrain.TerrainData.GetHeightData(GridY, 0) + Normal[0];
      if GridY < Terrain.TerrainData.Width then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY, 0) - Terrain.TerrainData.GetHeightData(GridY + 1, 0) + Normal[0];
      Normal[2] := Terrain.TerrainData.GetHeightData(GridY, 1) - Terrain.TerrainData.GetHeightData(GridY, 0);
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
      if I = Terrain.Width - 1 then
        glVertex3f(I - Terrain.Width div 2 + 1 + EdgeOverlap, H, Terrain.Height div 2 - EdgeOverlap)
      else glVertex3f(I - Terrain.Width div 2 + 1, H, Terrain.Height div 2 - EdgeOverlap);

      GridX := 0;
      GridY := I;
      H := Grids[bdSouth].GetHeightData(GridX, GridY);
      Normal := YVector;
      if GridY > 0 then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, 0) - Terrain.TerrainData.GetHeightData(GridY, 0) + Normal[0];
      if GridY < Terrain.TerrainData.Width then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY, 0) - Terrain.TerrainData.GetHeightData(GridY + 1, 0) + Normal[0];
      Normal[2] := Terrain.TerrainData.GetHeightData(GridY, 1) - Terrain.TerrainData.GetHeightData(GridY, 0);
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
      if I = 0 then
        glVertex3f(I - Terrain.Width div 2 - EdgeOverlap, H, Terrain.Height div 2 - EdgeOverlap)
      else glVertex3f(I - Terrain.Width div 2, H, Terrain.Height div 2 - EdgeOverlap);

      if I mod OSWGeometry.Round(SamplingStep) = 0 then
      begin
        GridX := OSWGeometry.Round(SamplingStep);
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        H := Grids[bdSouth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
          Normal[0] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
          Normal[2] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
        glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 + SamplingStep);

        GridX := 0;
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        H := Grids[bdSouth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if GridY > 0 then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, 0) - Terrain.TerrainData.GetHeightData(GridY, 0) + Normal[0];
        if GridY < Terrain.TerrainData.Width then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY, 0) - Terrain.TerrainData.GetHeightData(GridY + 1, 0) + Normal[0];
        Normal[2] := Terrain.TerrainData.GetHeightData(GridY, 1) - Terrain.TerrainData.GetHeightData(GridY, 0);
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
        if I + SamplingStep >= Terrain.Width - 1 then
          glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2 + EdgeOverlap, H, Terrain.Height div 2 - EdgeOverlap)
        else glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 - EdgeOverlap);

        GridX := OSWGeometry.Round(SamplingStep);
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
        H := Grids[bdSouth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
          Normal[0] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdSouth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
          Normal[2] := (Grids[bdSouth].GetHeightData(GridX, GridY) - Grids[bdSouth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdSouth].Width, GridY / Grids[bdSouth].Height);
        glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Width div 2, H, Terrain.Height div 2 + SamplingStep);
      end;
    end;
    glEnd;
  end;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
  if UseDisplayLists then glCallList(DisplayLists[10].Handle);
  Fields[bdSouth].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdSouth]);
  vBordersMeshCount := vBordersMeshCount + 1;

  Fields[bdNorth].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdNorth].AbsoluteMatrixAsAddress);
  BuildSeam := DrawExt(DisplayLists[1], DisplayLists[2], Fields[bdNorth], Dirty[bdNorth]);
  glPopMatrix;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then
    glNewList(DisplayLists[2].Handle, $1300);
  if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
  begin
    glBegin(4);
    for I := 0 to Terrain.Width - 1 do
    begin
      GridX := OSWGeometry.Round(Grids[bdNorth].Width - SamplingStep);
      GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
      H := Grids[bdNorth].GetHeightData(GridX, GridY);
      Normal := YVector;
      if OSWGeometry.Round(GridY - SamplingStep) > 0 then
        Normal[0] := (Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
        Normal[0] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridX - SamplingStep) > 0 then
        Normal[2] := (Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
      if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
        Normal[2] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
      glVertex3f(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 - SamplingStep);

      GridX := Grids[bdNorth].Width;
      GridY := I;
      H := Grids[bdNorth].GetHeightData(GridX, GridY);
      Normal := YVector;
      if GridY > 0 then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) + Normal[0];
      if GridY < Terrain.TerrainData.Width then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY + 1, Terrain.TerrainData.Height) + Normal[0];
      Normal[2] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height - 1);
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
      if I = 0 then
        glVertex3f(I - Terrain.Width div 2 - EdgeOverlap, H, -Terrain.Height div 2 + EdgeOverlap)
      else glVertex3f(I - Terrain.Width div 2, H, -Terrain.Height div 2 + EdgeOverlap);

      GridX := Grids[bdNorth].Width;
      GridY := I + 1;
      H := Grids[bdNorth].GetHeightData(GridX, GridY);
      Normal := YVector;
      if GridY > 0 then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) + Normal[0];
      if GridY < Terrain.TerrainData.Width then
        Normal[0] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY + 1, Terrain.TerrainData.Height) + Normal[0];
      Normal[2] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height - 1);
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
      if I = Terrain.Width - 1 then
        glVertex3f(I - Terrain.Width div 2 + 1 + EdgeOverlap, H, -Terrain.Height div 2 + EdgeOverlap)
      else glVertex3f(I - Terrain.Width div 2 + 1, H, -Terrain.Height div 2 + EdgeOverlap);

      if I mod OSWGeometry.Round(SamplingStep) = 0 then
      begin
        GridX := OSWGeometry.Round(Grids[bdNorth].Width - SamplingStep);
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        H := Grids[bdNorth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
          Normal[0] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
          Normal[2] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
        glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 - SamplingStep);

        GridX := OSWGeometry.Round(Grids[bdNorth].Width - SamplingStep);
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
        H := Grids[bdNorth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdSouth].Height then
          Normal[0] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdNorth].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdSouth].Width then
          Normal[2] := (Grids[bdNorth].GetHeightData(GridX, GridY) - Grids[bdNorth].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
        glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 - SamplingStep);

        GridX := Grids[bdNorth].Width;
        GridY := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        H := Grids[bdNorth].GetHeightData(GridX, GridY);
        Normal := YVector;
        if GridY > 0 then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY - 1, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) + Normal[0];
        if GridY < Terrain.TerrainData.Width then
          Normal[0] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height) - Terrain.TerrainData.GetHeightData(GridY + 1, Terrain.TerrainData.Height) + Normal[0];
        Normal[2] := Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height - 1) - Terrain.TerrainData.GetHeightData(GridY, Terrain.TerrainData.Height);
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdNorth].Width, GridY / Grids[bdNorth].Height);
        if I + SamplingStep >= Terrain.Width then
          glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2 + EdgeOverlap, H, -Terrain.Height div 2 + EdgeOverlap)
        else glVertex3f(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Width div 2, H, -Terrain.Height div 2 + EdgeOverlap);
      end;
    end;
    glEnd;
  end;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
  if UseDisplayLists then glCallList(DisplayLists[2].Handle);
  Fields[bdNorth].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdNorth]);
  vBordersMeshCount := vBordersMeshCount + 1;

  Fields[bdEast].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdEast].AbsoluteMatrixAsAddress);
  BuildSeam := DrawExt(DisplayLists[6], DisplayLists[7], Fields[bdEast], Dirty[bdEast]);
  glPopMatrix;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then
    glNewList(DisplayLists[7].Handle, $1300);
  if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
  begin
    glBegin(4);
    for I := 0 to Terrain.Height - 1 do
    begin
      GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
      GridY := OSWGeometry.Round(SamplingStep);
      H := Grids[bdEast].GetHeightData(GridX, GridY);
      Normal := YVector;
      if OSWGeometry.Round(GridY - SamplingStep) > 0 then
        Normal[0] := (Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdEast].Height then
        Normal[0] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridX - SamplingStep) > 0 then
        Normal[2] := (Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
      if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdEast].Width then
        Normal[2] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
      glVertex3f(Terrain.Width div 2 + SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Height div 2);

      GridX := I;
      GridY := 0;
      H := Grids[bdEast].GetHeightData(GridX, GridY);
      Normal := YVector;
      Normal[0] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width - 1, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX);
      if GridX > 0 then
        Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) + Normal[2];
      if GridX <= Terrain.TerrainData.Height then
        Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
      if I = 0 then
        glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2 - EdgeOverlap)
      else glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2);

      GridX := I + 1;
      GridY := 0;
      H := Grids[bdEast].GetHeightData(GridX, GridY);
      Normal := YVector;
      Normal[0] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width - 1, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX);
      if GridX > 0 then
        Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) + Normal[2];
      if GridX < Terrain.TerrainData.Height then
        Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
      if I = Terrain.Height - 1 then
        glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2 + 1 + EdgeOverlap)
      else glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, I - Terrain.Height div 2 + 1);

      if I mod OSWGeometry.Round(SamplingStep) = 0 then
      begin
        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        GridY := OSWGeometry.Round(SamplingStep);
        H := Grids[bdEast].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdEast].Height then
          Normal[0] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdEast].Width then
          Normal[2] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
        glVertex3f(Terrain.Width div 2 + SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);

        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep);
        GridY := OSWGeometry.Round(SamplingStep);
        H := Grids[bdEast].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdEast].Height then
          Normal[0] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdEast].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdEast].Width then
          Normal[2] := (Grids[bdEast].GetHeightData(GridX, GridY) - Grids[bdEast].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
        glVertex3f(Terrain.Width div 2 + SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Height div 2);

        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        GridY := 0;
        H := Grids[bdEast].GetHeightData(GridX, GridY);
        Normal := YVector;
        Normal[0] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width - 1, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX);
        if GridX > 0 then
          Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) + Normal[2];
        if GridX <= Terrain.TerrainData.Height then
          Normal[2] := Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(Terrain.TerrainData.Width, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdEast].Width, GridY / Grids[bdEast].Height);
        if I + SamplingStep >= Terrain.Height then
          glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2 + EdgeOverlap)
        else glVertex3f(Terrain.Width div 2 - EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);
      end;
    end;
    glEnd;
  end;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
  if UseDisplayLists then glCallList(DisplayLists[7].Handle);
  Fields[bdEast].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdEast]);
  vBordersMeshCount := vBordersMeshCount + 1;

  Fields[bdWest].Material.Apply(RCI);
  glPushMatrix;
  glMultMatrixf(Fields[bdWest].AbsoluteMatrixAsAddress);
  BuildSeam := DrawExt(DisplayLists[4], DisplayLists[5], Fields[bdWest], Dirty[bdWest]);
  glPopMatrix;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then
    glNewList(DisplayLists[5].Handle, $1300);
  if (not UseDisplayLists) or ((UseDisplayLists <> False) and (BuildSeam <> False)) then
  begin
    glBegin(4);
    for I := 0 to Terrain.Height - 1 do
    begin
      GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep) * SamplingStep);
      GridY := OSWGeometry.Round(Grids[bdWest].Height - SamplingStep);
      H := Grids[bdWest].GetHeightData(GridX, GridY);
      Normal := YVector;
      if OSWGeometry.Round(GridY - SamplingStep) > 0 then
        Normal[0] := (Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdWest].Height then
        Normal[0] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
      if OSWGeometry.Round(GridX - SamplingStep) > 0 then
        Normal[2] := (Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
      if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdWest].Width then
        Normal[2] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
      NormalizeVector(Normal);
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
      glVertex3f(-Terrain.Width div 2 - SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep) * SamplingStep - Terrain.Height div 2);

      GridX := I + 1;
      GridY := OSWGeometry.Round(Grids[bdWest].Height);
      H := Grids[bdWest].GetHeightData(GridX, GridY);
      Normal := YVector;
      Normal[0] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(1, Terrain.TerrainData.Height - GridX);
      if GridX > 0 then
        Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) + Normal[2];
      if GridX <= Terrain.TerrainData.Height then
        Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
      if I = Terrain.Height - 1 then
        glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2 + 1 + EdgeOverlap)
      else glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2 + 1);

      GridX := I;
      GridY := OSWGeometry.Round(Grids[bdWest].Height);
      H := Grids[bdWest].GetHeightData(GridX, GridY);
      Normal := YVector;
      Normal[0] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(1, Terrain.TerrainData.Height - GridX);
      if GridX > 0 then
        Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) + Normal[2];
      if GridX <= Terrain.TerrainData.Height then
        Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
      glNormal3fv(@Normal);
      glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
      if I = 0 then
        glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2 - EdgeOverlap)
      else glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, I - Terrain.Height div 2);

      if I mod OSWGeometry.Round(SamplingStep) = 0 then
      begin
        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        GridY := OSWGeometry.Round(Grids[bdWest].Height - SamplingStep);
        H := Grids[bdWest].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdWest].Height then
          Normal[0] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdWest].Width then
          Normal[2] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
        glVertex3f(-Terrain.Width div 2 - SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);

        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep);
        GridY := OSWGeometry.Round(Grids[bdWest].Height);
        H := Grids[bdWest].GetHeightData(GridX, GridY);
        Normal := YVector;
        Normal[0] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(1, Terrain.TerrainData.Height - GridX);
        if GridX > 0 then
          Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX - 1)) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) + Normal[2];
        if GridX <= Terrain.TerrainData.Height then
          Normal[2] := Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - GridX) - Terrain.TerrainData.GetHeightData(0, Terrain.TerrainData.Height - (GridX + 1)) + Normal[2];
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
        if I + SamplingStep >= Terrain.Height then
          glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2 + EdgeOverlap)
        else glVertex3f(-Terrain.Width div 2 + EdgeOverlap, H, OSWGeometry.Trunc(I / SamplingStep + 1) * SamplingStep - Terrain.Height div 2);

        GridX := OSWGeometry.Round(OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep);
        GridY := OSWGeometry.Round(Grids[bdWest].Height - SamplingStep);
        H := Grids[bdWest].GetHeightData(GridX, GridY);
        Normal := YVector;
        if OSWGeometry.Round(GridY - SamplingStep) > 0 then
          Normal[0] := (Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY - SamplingStep)) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridY + SamplingStep) < Grids[bdWest].Height then
          Normal[0] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(GridX, OSWGeometry.Round(GridY + SamplingStep))) / SamplingStep + Normal[0];
        if OSWGeometry.Round(GridX - SamplingStep) > 0 then
          Normal[2] := (Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX - SamplingStep), GridY) - Grids[bdWest].GetHeightData(GridX, GridY)) / SamplingStep + Normal[2];
        if OSWGeometry.Round(GridX + SamplingStep) < Grids[bdWest].Width then
          Normal[2] := (Grids[bdWest].GetHeightData(GridX, GridY) - Grids[bdWest].GetHeightData(OSWGeometry.Round(GridX + SamplingStep), GridY)) / SamplingStep + Normal[2];
        NormalizeVector(Normal);
        glNormal3fv(@Normal);
        glTexCoord2f(1 - GridX / Grids[bdWest].Width, GridY / Grids[bdWest].Height);
        glVertex3f(-Terrain.Width div 2 - SamplingStep, H, OSWGeometry.Trunc(I / SamplingStep + 0) * SamplingStep - Terrain.Height div 2);
      end;
    end;
    glEnd;
  end;
  if (UseDisplayLists <> False) and (BuildSeam <> False) then glEndList;
  if UseDisplayLists then glCallList(DisplayLists[5].Handle);
  Fields[bdWest].Material.UnApply(RCI);
  vBordersTriangleCount := vBordersTriangleCount + GetTriangleCount(Grids[bdWest]);
  vBordersMeshCount := vBordersMeshCount + 1;

  RCI.States.SetGLState(stPolygonOffsetFill, OffsetEnabled);
  RCI.States.SetPolygonOffset(OldFactor, OldUnits);
end;
{ @end $7829A4 }

{ @routine $78823C TXTerrainBorders_LTOnGetHeight }
procedure TXTerrainBorders.LTOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X - Fields[bdNorthWest].XSampling.Minimum) / Grids[bdNorthWest].Height) * Grids[bdNorthWest].Height);
  GridX := OSWGeometry.Round((Y - Fields[bdNorthWest].YSampling.Minimum) * Grids[bdNorthWest].Width / Grids[bdNorthWest].Width);
  Value := Grids[bdNorthWest].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdNorthWest].Width;
  TexCoord.T := GridY / Grids[bdNorthWest].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdNorthWest].GetColorData(GridX, GridY);
end;
{ @end $78823C }

{ @routine $788354 TXTerrainBorders_MTOnGetHeight }
procedure TXTerrainBorders.MTOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X - Fields[bdNorth].XSampling.Minimum) / Grids[bdNorth].Height) * Grids[bdNorth].Height);
  GridX := OSWGeometry.Round((Y - Fields[bdNorth].YSampling.Minimum) * Grids[bdNorth].Width / Grids[bdNorth].Width);
  Value := Grids[bdNorth].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdNorth].Width;
  TexCoord.T := GridY / Grids[bdNorth].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdNorth].GetColorData(GridX, GridY);
end;
{ @end $788354 }

{ @routine $78846C TXTerrainBorders_RTOnGetHeight }
procedure TXTerrainBorders.RTOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X - Fields[bdNorthEast].XSampling.Minimum) / Grids[bdNorthEast].Height) * Grids[bdNorthEast].Height);
  GridX := OSWGeometry.Round((Y - Fields[bdNorthEast].YSampling.Minimum) * Grids[bdNorthEast].Width / Grids[bdNorthEast].Width);
  Value := Grids[bdNorthEast].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdNorthEast].Width;
  TexCoord.T := GridY / Grids[bdNorthEast].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdNorthEast].GetColorData(GridX, GridY);
end;
{ @end $78846C }

{ @routine $788584 TXTerrainBorders_LMOnGetHeight }
procedure TXTerrainBorders.LMOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X + BorderSize / 2) / Grids[bdWest].Height) * Grids[bdWest].Height);
  GridX := OSWGeometry.Round((Y - Fields[bdWest].YSampling.Minimum) * Grids[bdWest].Width / Grids[bdWest].Width);
  Value := Grids[bdWest].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdWest].Width;
  TexCoord.T := GridY / Grids[bdWest].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdWest].GetColorData(GridX, GridY);
end;
{ @end $788584 }

{ @routine $78869C TXTerrainBorders_RMOnGetHeight }
procedure TXTerrainBorders.RMOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X - Fields[bdEast].XSampling.Minimum) / Grids[bdEast].Height) * Grids[bdEast].Height);
  GridX := OSWGeometry.Round((Y - Fields[bdEast].YSampling.Minimum) * Grids[bdEast].Width / Grids[bdEast].Width);
  Value := Grids[bdEast].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdEast].Width;
  TexCoord.T := GridY / Grids[bdEast].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdEast].GetColorData(GridX, GridY);
end;
{ @end $78869C }

{ @routine $7887B4 TXTerrainBorders_LBOnGetHeight }
procedure TXTerrainBorders.LBOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X - Fields[bdSouthWest].XSampling.Minimum) / Grids[bdSouthWest].Height) * Grids[bdSouthWest].Height);
  GridX := OSWGeometry.Round((Y - Fields[bdSouthWest].YSampling.Minimum) * Grids[bdSouthWest].Width / Grids[bdSouthWest].Width);
  Value := Grids[bdSouthWest].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdSouthWest].Width;
  TexCoord.T := GridY / Grids[bdSouthWest].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdSouthWest].GetColorData(GridX, GridY);
end;
{ @end $7887B4 }

{ @routine $7888CC TXTerrainBorders_MBOnGetHeight }
procedure TXTerrainBorders.MBOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X - Fields[bdSouth].XSampling.Minimum) / Grids[bdSouth].Height) * Grids[bdSouth].Height);
  GridX := OSWGeometry.Round((Y + BorderSize / 2) * Grids[bdSouth].Width / Grids[bdSouth].Width);
  Value := Grids[bdSouth].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdSouth].Width;
  TexCoord.T := GridY / Grids[bdSouth].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdSouth].GetColorData(GridX, GridY);
end;
{ @end $7888CC }

{ @routine $7889E4 TXTerrainBorders_RBOnGetHeight }
procedure TXTerrainBorders.RBOnGetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: TBorderTexCoord);
var GridX, GridY: Integer;
begin
  GridY := OSWGeometry.Round((1 - (X - Fields[bdSouthEast].XSampling.Minimum) / Grids[bdSouthEast].Height) * Grids[bdSouthEast].Height);
  GridX := OSWGeometry.Round((Y - Fields[bdSouthEast].YSampling.Minimum) * Grids[bdSouthEast].Width / Grids[bdSouthEast].Width);
  Value := Grids[bdSouthEast].GetHeightData(GridX, GridY);
  TexCoord.S := 1 - GridX / Grids[bdSouthEast].Width;
  TexCoord.T := GridY / Grids[bdSouthEast].Height;
  if GetColorMode = hfcmNone then Color := XYZWHmgVector
  else Color := Grids[bdSouthEast].GetColorData(GridX, GridY);
end;
{ @end $7889E4 }

{ @routine $788AFC TXTerrainBorders_LTChangeTerrainDataQuad }
procedure TXTerrainBorders.LTChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdNorthWest]) then Include(Dirty[bdNorthWest], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788AFC }

{ @routine $788B3C TXTerrainBorders_MTChangeTerrainDataQuad }
procedure TXTerrainBorders.MTChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdNorth]) then Include(Dirty[bdNorth], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788B3C }

{ @routine $788B7C TXTerrainBorders_RTChangeTerrainDataQuad }
procedure TXTerrainBorders.RTChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdNorthEast]) then Include(Dirty[bdNorthEast], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788B7C }

{ @routine $788BBC TXTerrainBorders_LMChangeTerrainDataQuad }
procedure TXTerrainBorders.LMChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdWest]) then Include(Dirty[bdWest], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788BBC }

{ @routine $788BFC TXTerrainBorders_RMChangeTerrainDataQuad }
procedure TXTerrainBorders.RMChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdEast]) then Include(Dirty[bdEast], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788BFC }

{ @routine $788C3C TXTerrainBorders_LBChangeTerrainDataQuad }
procedure TXTerrainBorders.LBChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdSouthWest]) then Include(Dirty[bdSouthWest], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788C3C }

{ @routine $788C7C TXTerrainBorders_MBChangeTerrainDataQuad }
procedure TXTerrainBorders.MBChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdSouth]) then Include(Dirty[bdSouth], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788C7C }

{ @routine $788CBC TXTerrainBorders_RBChangeTerrainDataQuad }
procedure TXTerrainBorders.RBChangeTerrainDataQuad(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if not (Change in Dirty[bdSouthEast]) then Include(Dirty[bdSouthEast], Change);
  if Change = tdlcHeights then EdgesReady := False;
end;
{ @end $788CBC }

function TXTerrainBorders.GetGLFBOSupport: Boolean;
begin
  Result := GL_EXT_framebuffer_object;
end;

{ @routine $788CFC TXTerrainBorders_LTPrepareImage }
procedure TXTerrainBorders.LTPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdNorthWest].Material.GetTexture then
  begin
    FBO := Framebuffers[bdNorthWest];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $788CFC }

{ @routine $788D98 TXTerrainBorders_MTPrepareImage }
procedure TXTerrainBorders.MTPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdNorth].Material.GetTexture then
  begin
    FBO := Framebuffers[bdNorth];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $788D98 }

{ @routine $788E34 TXTerrainBorders_RTPrepareImage }
procedure TXTerrainBorders.RTPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdNorthEast].Material.GetTexture then
  begin
    FBO := Framebuffers[bdNorthEast];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $788E34 }

{ @routine $788ED0 TXTerrainBorders_LMPrepareImage }
procedure TXTerrainBorders.LMPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdWest].Material.GetTexture then
  begin
    FBO := Framebuffers[bdWest];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $788ED0 }

{ @routine $788F6C TXTerrainBorders_RMPrepareImage }
procedure TXTerrainBorders.RMPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdEast].Material.GetTexture then
  begin
    FBO := Framebuffers[bdEast];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $788F6C }

{ @routine $789008 TXTerrainBorders_LBPrepareImage }
procedure TXTerrainBorders.LBPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdSouthWest].Material.GetTexture then
  begin
    FBO := Framebuffers[bdSouthWest];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $789008 }

{ @routine $7890A4 TXTerrainBorders_MBPrepareImage }
procedure TXTerrainBorders.MBPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdSouth].Material.GetTexture then
  begin
    FBO := Framebuffers[bdSouth];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $7890A4 }

{ @routine $789140 TXTerrainBorders_RBPrepareImage }
procedure TXTerrainBorders.RBPrepareImage(Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Format: Integer;
begin
  if Sender = Fields[bdSouthEast].Material.GetTexture then
  begin
    FBO := Framebuffers[bdSouthEast];
    with TOSWTexture(Sender) do
    begin
      Format := OpenGLTextureFormat;
      glTexImage2D(Target, 0, Format, BorderTextureSize, BorderTextureSize, 0, $1907, $1401, nil);
      if not GL_EXT_framebuffer_object then Exit;
      if IsMipMapped and Assigned(glGenerateMipmapEXT) then glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Initialize(Target, GetHandle, BorderTextureSize, BorderTextureSize, FBO.DepthBuffer, False);
    end;
  end;
end;
{ @end $789140 }

{ @routine $7891DC TXTerrainBorders_GetColorMode }
function TXTerrainBorders.GetColorMode: THeightFieldColorMode;
begin
  if Assigned(Terrain) then Result := Terrain.FHeightField.DrawMode
  else Result := hfcmNone;
end;
{ @end $7891DC }

{ @routine $7891F8 TXTerrainBorders_GetTriangleCount }
function TXTerrainBorders.GetTriangleCount(Grid: TXTerrainDataLite): Integer;
begin
  if (Grid = nil) or (SamplingStep <= 0) then
    Result := 0
  else
    Result := OSWGeometry.Round((4 * Grid.Width * Grid.Height) / (SamplingStep * SamplingStep));
end;
{ @end $7891F8 }

{ @routine $789224 TXTerrainBorders_GetBoundingSphereRadius }
function TXTerrainBorders.GetBoundingSphereRadius(Grid: TXTerrainDataLite): Single;
begin
  Result := Sqrt(Sqr(Grid.Width / 2) + Sqr(Grid.Height / 2));
end;
{ @end $789224 }

{ @routine $789260 TXTerrainBorders_LoadFromStream }
procedure TXTerrainBorders.LoadFromStream(Stream: TStream; Legacy: Boolean);
begin
  Stream.Read(BorderSize, 4);
  Stream.Read(SamplingStep, 4);
  SetWidthStep(BorderSize, SamplingStep);
  Grids[bdNorthWest].LoadAsBinary(Stream, Legacy);
  Grids[bdNorth].LoadAsBinary(Stream, Legacy);
  Grids[bdNorthEast].LoadAsBinary(Stream, Legacy);
  Grids[bdWest].LoadAsBinary(Stream, Legacy);
  Grids[bdEast].LoadAsBinary(Stream, Legacy);
  Grids[bdSouthWest].LoadAsBinary(Stream, Legacy);
  Grids[bdSouth].LoadAsBinary(Stream, Legacy);
  Grids[bdSouthEast].LoadAsBinary(Stream, Legacy);
  Enabled := True;
  SetVisible(True);
end;
{ @end $789260 }

{ @routine $789330 TXTerrainBorders_SaveToStream }
procedure TXTerrainBorders.SaveToStream(Stream: TStream);
begin
  Stream.Write(BorderSize, 4);
  Stream.Write(SamplingStep, 4);
  Grids[bdNorthWest].SaveAsBinary(Stream);
  Grids[bdNorth].SaveAsBinary(Stream);
  Grids[bdNorthEast].SaveAsBinary(Stream);
  Grids[bdWest].SaveAsBinary(Stream);
  Grids[bdEast].SaveAsBinary(Stream);
  Grids[bdSouthWest].SaveAsBinary(Stream);
  Grids[bdSouth].SaveAsBinary(Stream);
  Grids[bdSouthEast].SaveAsBinary(Stream);
end;
{ @end $789330 }

{ @routine $7893C8 TXTerrainBorders_NormalizeHeightData }
procedure TXTerrainBorders.NormalizeHeightData;
begin
  NormalizeHeightData(Grids[bdNorthWest]);
  NormalizeHeightData(Grids[bdNorth]);
  NormalizeHeightData(Grids[bdNorthEast]);
  NormalizeHeightData(Grids[bdWest]);
  NormalizeHeightData(Grids[bdEast]);
  NormalizeHeightData(Grids[bdSouthWest]);
  NormalizeHeightData(Grids[bdSouth]);
  NormalizeHeightData(Grids[bdSouthEast]);
end;
{ @end $7893C8 }

{ @routine $789438 TXTerrainBorders_InterpolateGrid }
procedure TXTerrainBorders.NormalizeHeightData(Grid: TXTerrainDataLite); // @identity InterpolateGrid
var
  X, Y, X0, Y0, X1, Y1: Integer;
  A, B, C: TVector3f;
  Plane: TVector4f;
  Height: Single;
begin
  for X := 0 to Grid.Width - 1 do
    for Y := 0 to Grid.Height - 1 do
    begin
      X0 := X - X mod OSWGeometry.Round(SamplingStep);
      Y0 := Y - Y mod OSWGeometry.Round(SamplingStep);
      X1 := X0 + OSWGeometry.Round(SamplingStep);
      Y1 := Y0 + OSWGeometry.Round(SamplingStep);
      SetVector(A, X1, Grid.GetHeightData(X1, Y1), Y1);
      SetVector(B, X0, Grid.GetHeightData(X0, Y0), Y0);
      if X - X0 + OSWGeometry.Round(SamplingStep) - (Y - Y0) > SamplingStep then
        SetVector(C, X1, Grid.GetHeightData(X1, Y0), Y0)
      else SetVector(C, X0, Grid.GetHeightData(X0, Y1), Y1);
      Plane := PlaneMake(A, B, C);
      Height := -(X * Plane[0] + Y * Plane[2] + Plane[3]) / Plane[1];
      Grid.SetHeightData(X, Y, Height);
    end;
end;
{ @end $789438 }

{ @routine $789650 TXTerrainBorders_UpdateTerrainData }
procedure TXTerrainBorders.UpdateTerrainData;
begin
  LTChangeTerrainDataQuad(Grids[bdNorthWest], 0, 0, tdlcTiles);
  MTChangeTerrainDataQuad(Grids[bdNorth], 0, 0, tdlcTiles);
  RTChangeTerrainDataQuad(Grids[bdNorthEast], 0, 0, tdlcTiles);
  LMChangeTerrainDataQuad(Grids[bdWest], 0, 0, tdlcTiles);
  RMChangeTerrainDataQuad(Grids[bdEast], 0, 0, tdlcTiles);
  LBChangeTerrainDataQuad(Grids[bdSouthWest], 0, 0, tdlcTiles);
  MBChangeTerrainDataQuad(Grids[bdSouth], 0, 0, tdlcTiles);
  RBChangeTerrainDataQuad(Grids[bdSouthEast], 0, 0, tdlcTiles);
end;
{ @end $789650 }

// @unit-initialization $789720
// @unit-finalization $7896F0
initialization
end.
