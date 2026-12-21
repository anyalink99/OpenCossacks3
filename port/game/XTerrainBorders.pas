unit XTerrainBorders;

{ FPC port of the game unit XTerrainBorders: the eight neighbour height fields drawn around the playable terrain.
  Layout of TXTerrainBorders from port/decl (proved field order). Bodies translated from the recovered carriers of
  this repository's decomp/ recovery (bundle XTerrainBorders), checked against, and where the carrier was wrong or
  missing written from, the disassembly of the game image. Grid order of FGrids / FFields / FFramebuffers:
  0 = (-X,-Z) corner, 1 = -Z edge, 2 = (+X,-Z) corner, 3 = -X edge, 4 = +X edge, 5 = (-X,+Z) corner, 6 = +Z edge,
  7 = (+X,+Z) corner. FDirty[i]: bit 0 = display list must be rebuilt, bit 1 = tile texture must be redrawn. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, OSWContext, OSWScene, OSWTexture, OSWVectorTypes, OSWGeometry, OSWGraph, OSWMisc,
  XTerrainDataLite;

type
  { One texture layer of a border cell as built by TXTerrainBorders.BuildCellLayers (0x77BEB8): 72-byte stride in
    the game image (nested 0x77BBA0 / 0x77BD50 write it). }
  TXTerrainBorderUV = packed record
    U, V: Single;
  end;

  TXTerrainBorderLayer = packed record
    TextureIndex: Integer;                         { 00 }
    Rotation: Byte;                                { 04 }
    UV: array[0..3] of TXTerrainBorderUV;          { 05 tile texture corners }
    AlphaUV: array[0..3] of TXTerrainBorderUV;     { 25 alpha mask corners }
    Pad: array[0..2] of Byte;                      { 45 }
  end;
  PXTerrainBorderLayers = ^TXTerrainBorderLayers;
  TXTerrainBorderLayers = array[0..3] of TXTerrainBorderLayer;

  { The brush record read by Sub_0077984C (register edx): the word at 0 and the bytes at 6, 9 and $A are read. }
  TXTerrainBorderBrushRef = packed record
    Index: SmallInt;                               { 00 }
    Reserved: array[0..3] of Byte;                 { 02 }
    Disabled: Byte;                                { 06 }
    Reserved2: array[0..1] of Byte;                { 07 }
    B9, BA: Byte;                                  { 09, 0A }
  end;

  { The local record Sub_0077984C hands to TXTerrainDataLite.Sub_0059C900 (game stack frame -$24 .. -$8). }
  TXTerrainLitePaint = TXTerrainDataLitePaint;   { Row = X (00), Col = Y (04), B8 = Radius, B9 = Round, B18 = Disabled }

  TXTerrainBorders = class(TOSWSceneObject)
  public { s4e: the fields up to FEnabled are read by XMapGenerator (order and types unchanged) }
    FGrids: array[0..7] of TXTerrainDataLite;    { A8 }
    FFields: array[0..7] of TOSWSceneObject;     { C8 TOSWHeightField }
    FDirty: array[0..7] of Byte;                 { E8 }
    FEdgesReady: Boolean;                        { F0 }
    FFramebuffers: array[0..7] of TOSWFBOHandle; { F4 }
    FTerrain: TOSWCameraInvariantObject;         { 114 TXTerrain }
    FBorderSize: Single;                         { 118 }
    FSamplingStep: Single;                       { 11C }
    FUseDisplayLists: Boolean;                   { 120 }
    FDisplayLists: array[0..11] of TOSWListHandle; { 124 }
    FPolygonFactor: Single;                      { 154 }
    FPolygonUnits: Single;                       { 158 }
    FEnabled: Boolean;                           { 15C }
  private
    function HF(Index: Integer): TOSWHeightField; inline;
    procedure Initialize;                                          { 0x77848C }
    procedure FreeParts;                                           { 0x778FCC }
    procedure CreateFramebuffers;                                  { 0x77919C }
    procedure DestroyFramebuffers;                                 { 0x779234 }
    procedure SetupTileMaterial(M: TOSWMaterial);                  { 0x77B99C }
    procedure BuildCellLayers(M: TXTerrainDataLite; P: PXTerrainBorderLayers; AX, AY: Single; var Res: Byte); { 0x77BEB8 }
    procedure RenderTileTexture(var P1: TRenderContextInfo; P2: TXTerrainDataLite; P3: TOSWMaterial;
      P4: TOSWFBOHandle);                                          { 0x77C264 }
    procedure SampleGrid(Index: Integer; const X, Y: Single; var Z: Single; var Color: TColorVector;
      var TexPoint: TTexPoint; FixedX, FixedY: Boolean; HalfSpan: Single);
    procedure Sample0(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x78823C }
    procedure Sample1(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x788354 }
    procedure Sample2(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x78846C }
    procedure Sample3(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x788584 }
    procedure Sample4(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x78869C }
    procedure Sample5(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x7887B4 }
    procedure Sample6(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x7888CC }
    procedure Sample7(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint); { 0x7889E4 }
    procedure GridChanged(Index: Integer; Kind: Byte);
    procedure Changed0(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788AFC }
    procedure Changed1(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788B3C }
    procedure Changed2(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788B7C }
    procedure Changed3(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788BBC }
    procedure Changed4(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788BFC }
    procedure Changed5(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788C3C }
    procedure Changed6(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788C7C }
    procedure Changed7(Sender: TObject; X, Y: Integer; TileChanged: Boolean);   { 0x788CBC }
    procedure UploadTileTexture(Index: Integer; Sender: TObject; Target: Cardinal);
    procedure LoadTexture0(Sender: TObject; Target: Cardinal);     { 0x788CFC }
    procedure LoadTexture1(Sender: TObject; Target: Cardinal);     { 0x788D98 }
    procedure LoadTexture2(Sender: TObject; Target: Cardinal);     { 0x788E34 }
    procedure LoadTexture3(Sender: TObject; Target: Cardinal);     { 0x788ED0 }
    procedure LoadTexture4(Sender: TObject; Target: Cardinal);     { 0x788F6C }
    procedure LoadTexture5(Sender: TObject; Target: Cardinal);     { 0x789008 }
    procedure LoadTexture6(Sender: TObject; Target: Cardinal);     { 0x7890A4 }
    procedure LoadTexture7(Sender: TObject; Target: Cardinal);     { 0x789140 }
    function TriangleCount(P: TXTerrainDataLite): Integer;         { 0x7891F8 }
    function GridRadius(P: TXTerrainDataLite): Single;             { 0x789224 }
    procedure FlattenGrid(P1: TXTerrainDataLite);                  { 0x789438 }
  public
    constructor Create(AOwner: TComponent); override;              { 0x7792A4 }
    destructor Destroy; override;                                  { 0x779318 }
    procedure Sub_004CBF58(var P1: TRenderContextInfo; DrawSelf, DrawChildren: Boolean); override; { 0x77CC40, VMT+$98 }
    procedure Sub_007829A4(var P1: TRenderContextInfo);            { 0x7829A4: all eight fields, no culling }
    procedure SetStep(Value: Single);                              { 0x7790BC }
    procedure SetEnabled(Value: Boolean);                          { 0x7790E4 }
    procedure SetBorder(Value, NewStep: Single);                   { 0x779344 }
    procedure FillNeighbors(Value: Byte);                          { 0x779370 }
    procedure Sub_007793EC(B1, B2: Byte; X, Y: Single; const C: TVector; B3, B4: Byte; P: Single);
    procedure Sub_0077984C(const Brush: TXTerrainBorderBrushRef; Apply: Boolean; X, Y: Single);
    procedure RaiseHeight(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);   { 0x779C48 }
    procedure LowerHeight(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);   { 0x779ED0 }
    procedure Plateau(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Reproduce: Boolean);  { 0x77A158 }
    procedure Smooth(X, Y: Integer; RoundShape: Boolean; Radius: Byte);                       { 0x77A3E8 }
    procedure RandomHeight(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);  { 0x77A658 }
    procedure RebuildNeighbors;                                    { 0x77A8E0 }
    procedure ResizeNeighbors;                                     { 0x77A8F4 }
    procedure UpdateFieldGeometry;                                 { 0x77AA2C }
    procedure RebuildMesh;                                         { 0x77B6E4 }
    function TileColorMode: Byte;                                  { 0x7891DC }
    procedure LoadFromStream(Stream: TStream; Legacy: Boolean);    { 0x789260 }
    procedure SaveToStream(Stream: TStream);                       { 0x789330 }
    procedure FlattenGrids;                                        { 0x7893C8 }
    procedure InvalidateAll;                                       { 0x789650 }
    { Sub_<VA> aliases of the named routines for callers in other units }
    procedure Sub_007790BC(Value: Single); inline;
    procedure Sub_007790E4(Value: Boolean); inline;
    procedure Sub_00779344(Value, NewStep: Single); inline;
    procedure Sub_00779370(Value: Byte); inline;
    procedure Sub_00779C48(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); inline;
    procedure Sub_00779ED0(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); inline;
    procedure Sub_0077A158(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Reproduce: Boolean); inline;
    procedure Sub_0077A3E8(X, Y: Integer; RoundShape: Boolean; Radius: Byte); inline;
    procedure Sub_0077A658(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single); inline;
    procedure Sub_0077A8E0; inline;
    procedure Sub_0077A8F4; inline;
    procedure Sub_0077AA2C; inline;
    procedure Sub_0077B6E4; inline;
    procedure Sub_00789260(Stream: TStream; Legacy: Boolean); inline;
    procedure Sub_00789330(Stream: TStream); inline;
    procedure Sub_007893C8; inline;
    procedure Sub_00789650; inline;
    function Sub_007891DC: Byte; inline;
    property Terrain: TOSWCameraInvariantObject read FTerrain write FTerrain;
    property BorderSize: Single read FBorderSize;
    property SamplingStep: Single read FSamplingStep write SetStep;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property UseDisplayLists: Boolean read FUseDisplayLists write FUseDisplayLists;
    property PolygonFactor: Single read FPolygonFactor write FPolygonFactor;
    property PolygonUnits: Single read FPolygonUnits write FPolygonUnits;
  end;

procedure PrepareMaterial(Mat: TOSWMaterial);                      { 0x7783FC }
procedure JoinHorizontal(A, B: TXTerrainDataLite);                 { 0x77B3F0 }
procedure JoinVertical(A, B: TXTerrainDataLite);                   { 0x77B568 }
procedure Sub_007783FC(Mat: TOSWMaterial); inline;
procedure Sub_0077B3F0(A, B: TXTerrainDataLite); inline;
procedure Sub_0077B568(A, B: TXTerrainDataLite); inline;

var
  { 0x8FA56C / 0x8FA570: statistics of the last border render (writable typed constants of the game). }
  BorderTrianglesRendered: Integer = 0;
  BorderTilesRendered: Integer = 0;

const
  { 0x8FA574: glColorMaterial modes indexed by TileColorMode (THeightFieldColorMode 1..4; 0x77C808 reads
    [mode * 4 + 0x8FA570]), the fourth one GL_AMBIENT_AND_DIFFUSE }
  BorderColorMaterialModes: array[1..4] of Cardinal = ($1600, $1200, $1201, $1602);  { emission, ambient, diffuse, both }

implementation

uses
  Math, OSWOpenGL, OSWState, XMath, XTerrain, XTerrainData, XTile, XHeightField, XHorizonRender, XLightShader;

type
  { XHeightField declares its own TTexPoint; the class interface uses the one of OSWVectorTypes }
  TTexPoint = OSWVectorTypes.TTexPoint;
  PXTerrainDataLiteVector = ^TXTerrainDataLiteVector;

const
  { OSWGeometry YVector (0x8F4A74) and the white colour constant (0x8F590C / 0x8F4AF4) the game code reads. }
  YVector: TAffineVector = (0, 1, 0);
  ClrWhite: TColorVector = (1, 1, 1, 1);

{ OSWGeometry 0x4A2188: AffineVectorMake (three stores). }
function AffineVectorMake(X, Y, Z: Single): TAffineVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
end;

function TXTerrainBorders.HF(Index: Integer): TOSWHeightField;
begin
  Result := TOSWHeightField(FFields[Index]);
end;

{ 0x7783FC }
procedure PrepareMaterial(Mat: TOSWMaterial);
begin
  Mat.RegUserEnabled := False;
  Mat.NotifyTexEnabled := False;
  Mat.Texture.TextureFormat := TOSWTextureFormat(1);
  Mat.Texture.MinFilter := TGLMinFilter(5);
  Mat.Texture.MagFilter := TGLMagFilter(1);
  Mat.Texture.Compression := TOSWTextureCompression(1);
  Mat.Texture.Disabled := False;
  Mat.Texture.TextureMode := TOSWTextureMode(1);
  Mat.BlendingMode := TBlendingMode(0);
  Mat.FrontProperties.Diffuse.Sub_004E9A90(ClrWhite);
  Mat.BackProperties.Diffuse.Sub_004E9A90(ClrWhite);
end;

{ 0x77848C }
procedure TXTerrainBorders.Initialize;
var
  I: Integer;
begin
  for I := 0 to 7 do
    FGrids[I] := TXTerrainDataLite.Create;
  FGrids[0].OnChange := Changed0;
  FGrids[1].OnChange := Changed1;
  FGrids[2].OnChange := Changed2;
  FGrids[3].OnChange := Changed3;
  FGrids[4].OnChange := Changed4;
  FGrids[5].OnChange := Changed5;
  FGrids[6].OnChange := Changed6;
  FGrids[7].OnChange := Changed7;
  for I := 0 to 7 do
  begin
    FFields[I] := TOSWSceneObject(Sub_004C9EE4(TOSWHeightField));    { VMT+$6C }
    FFields[I].Direction.X := 0;
    FFields[I].Direction.Y := 1;
    FFields[I].Direction.Z := 0;
    FFields[I].Up.X := 0;
    FFields[I].Up.Y := 0;
    FFields[I].Up.Z := 1;
    FFields[I].Scale.X := 1;
    FFields[I].Scale.Y := 1;
    FFields[I].Scale.Z := 1;
    case I of
      0: HF(I).OnGetHeight := Sample0;
      1: HF(I).OnGetHeight := Sample1;
      2: HF(I).OnGetHeight := Sample2;
      3: HF(I).OnGetHeight := Sample3;
      4: HF(I).OnGetHeight := Sample4;
      5: HF(I).OnGetHeight := Sample5;
      6: HF(I).OnGetHeight := Sample6;
      7: HF(I).OnGetHeight := Sample7;
    end;
    PrepareMaterial(FFields[I].Material);
    case I of                                                     { TOSWTexture event at +$68 }
      0: FFields[I].Material.Texture.OnLoad := LoadTexture0;
      1: FFields[I].Material.Texture.OnLoad := LoadTexture1;
      2: FFields[I].Material.Texture.OnLoad := LoadTexture2;
      3: FFields[I].Material.Texture.OnLoad := LoadTexture3;
      4: FFields[I].Material.Texture.OnLoad := LoadTexture4;
      5: FFields[I].Material.Texture.OnLoad := LoadTexture5;
      6: FFields[I].Material.Texture.OnLoad := LoadTexture6;
      7: FFields[I].Material.Texture.OnLoad := LoadTexture7;
    end;
    FFields[I].ObjectStyle := [osDirectDraw];                     { byte 0x778FC4 = 1 }
    HF(I).Options := [TOSWHeightFieldOption(0)];                  { byte 0x778FC4 = 1 }
  end;
  for I := 0 to 7 do
    FDirty[I] := 3;                                               { byte 0x778FC8 }
  FEdgesReady := False;
  CreateFramebuffers;
  for I := 0 to 11 do
    FDisplayLists[I] := nil;
  SetBorder(128, 16);
end;

{ 0x778FCC }
procedure TXTerrainBorders.FreeParts;
var
  I: Integer;
begin
  for I := 0 to 7 do
    FGrids[I].Free;
  for I := 0 to 11 do
    FDisplayLists[I].Free;
  Sub_004C9A64;                                                   { VMT+$78 DeleteChildren }
  DestroyFramebuffers;
end;

{ 0x7790BC }
procedure TXTerrainBorders.SetStep(Value: Single);
begin
  if FSamplingStep <> Value then
  begin
    FSamplingStep := Value;
    UpdateFieldGeometry;
  end;
end;

{ 0x7790E4 }
procedure TXTerrainBorders.SetEnabled(Value: Boolean);
var
  T: TXTerrain;
begin
  if Value <> FEnabled then
  begin
    T := TXTerrain(FTerrain);
    if not FEnabled then
    begin
      if Max(T.FD4, T.FD8) <> FBorderSize then
        SetBorder(Max(T.FD4, T.FD8), FSamplingStep);
      Visible := True;
    end
    else
    begin
      SetBorder(FSamplingStep * 2, FSamplingStep);
      Visible := False;
    end;
    FEnabled := Value;
  end;
end;

{ 0x77919C }
procedure TXTerrainBorders.CreateFramebuffers;
var
  I: Integer;
begin
  for I := 0 to 7 do
    FFramebuffers[I] := TOSWFBOHandle.Create;
end;

{ 0x779234 }
procedure TXTerrainBorders.DestroyFramebuffers;
var
  I: Integer;
begin
  for I := 0 to 7 do
    FFramebuffers[I].Destroy;
end;

{ 0x7792A4 }
constructor TXTerrainBorders.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  VisibilityCulling := vcNone;
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];                     { byte 0x779314 }
  FUseDisplayLists := True;
  FPolygonFactor := 0.5;
  FPolygonUnits := 0.5;
  FEnabled := True;
  Initialize;
end;

{ 0x779318 }
destructor TXTerrainBorders.Destroy;
begin
  FreeParts;
  inherited Destroy;
end;

{ 0x779344 }
procedure TXTerrainBorders.SetBorder(Value, NewStep: Single);
begin
  FBorderSize := Value;
  FSamplingStep := NewStep;
  ResizeNeighbors;
  UpdateFieldGeometry;
end;

{ 0x779370 }
procedure TXTerrainBorders.FillNeighbors(Value: Byte);
begin
  if FTerrain <> nil then
  begin
    FGrids[0].Sub_0059B96C(Value);
    FGrids[2].Sub_0059B96C(Value);
    FGrids[7].Sub_0059B96C(Value);
    FGrids[5].Sub_0059B96C(Value);
    FGrids[1].Sub_0059B96C(Value);
    FGrids[6].Sub_0059B96C(Value);
    FGrids[3].Sub_0059B96C(Value);
    FGrids[4].Sub_0059B96C(Value);
  end;
end;

{ 0x7793EC: forwards a tile paint at terrain coordinates (X, Y) to the eight neighbour grids. Parameter order of
  TXTerrainDataLite.Sub_0059C704 as pushed at 0x779477: Radius B3, Round B4, Mode B1, Color C, Blend B2, Exponent P. }
procedure TXTerrainBorders.Sub_007793EC(B1, B2: Byte; X, Y: Single; const C: TVector; B3, B4: Byte; P: Single);
var
  IX, IY: Integer;
  T: TXTerrain;
begin
  if FTerrain <> nil then
  begin
    T := TXTerrain(FTerrain);
    IX := Floor(X * 2 + T.FD4 + Trunc(FBorderSize * 2));
    IY := Floor(Y * 2 - T.FD8);
    FGrids[0].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
    IX := Floor(X * 2 + T.FD4);
    IY := Floor(Y * 2 - T.FD8);
    FGrids[1].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
    IX := Floor(X * 2 - T.FD4);
    IY := Floor(Y * 2 - T.FD8);
    FGrids[2].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
    IX := Floor(Trunc(FBorderSize * 2) + (X * 2 + T.FD4));
    IY := Floor(Y * 2 + T.FD8);
    FGrids[3].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
    IX := Floor(X * 2 - T.FD4);
    IY := Floor(Y * 2 + T.FD8);
    FGrids[4].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
    IX := Floor(Trunc(FBorderSize * 2) + (X * 2 + T.FD4));
    IY := Floor(Trunc(FBorderSize * 2) + (Y * 2 + T.FD8));
    FGrids[5].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
    IX := Floor(X * 2 + T.FD4);
    IY := Floor(Trunc(FBorderSize * 2) + (Y * 2 + T.FD8));
    FGrids[6].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
    IX := Floor(X * 2 - T.FD4);
    IY := Floor(Trunc(FBorderSize * 2) + (Y * 2 + T.FD8));
    FGrids[7].Sub_0059C704(IX, IY, B3, Boolean(B4), B1, TXTerrainDataLiteVector(C), Boolean(B2), P);
  end;
end;

{ 0x77984C (written from the disassembly; the bundle carrier belonged to another routine): the brush variant of
  Sub_007793EC with the same neighbour coordinates, TXTerrainDataLite.Sub_0059C900 per grid. }
procedure TXTerrainBorders.Sub_0077984C(const Brush: TXTerrainBorderBrushRef; Apply: Boolean; X, Y: Single);
var
  T: TXTerrain;
  Info: TXTerrainLitePaint;
  Res: Byte;
begin
  T := TXTerrain(FTerrain);
  if (T = nil) or not Apply or (Brush.Index <= -1) or (Brush.Disabled <> 0) then
    Exit;
  FillChar(Info, SizeOf(Info), 0);
  Info.Disabled := 0;
  Info.Index := Brush.Index;
  Info.Radius := Brush.B9;
  Info.Round := Brush.BA;
  Info.Y := Floor(Trunc(FBorderSize * 2) + (X * 2 + T.FD4));
  Info.X := Floor(Y * 2 - T.FD8);
  FGrids[0].Sub_0059C900(Info, Res);
  Info.Y := Floor(X * 2 + T.FD4);
  Info.X := Floor(Y * 2 - T.FD8);
  FGrids[1].Sub_0059C900(Info, Res);
  Info.Y := Floor(X * 2 - T.FD4);
  Info.X := Floor(Y * 2 - T.FD8);
  FGrids[2].Sub_0059C900(Info, Res);
  Info.Y := Floor(Trunc(FBorderSize * 2) + (X * 2 + T.FD4));
  Info.X := Floor(Y * 2 + T.FD8);
  FGrids[3].Sub_0059C900(Info, Res);
  Info.Y := Floor(X * 2 - T.FD4);
  Info.X := Floor(Y * 2 + T.FD8);
  FGrids[4].Sub_0059C900(Info, Res);
  Info.Y := Floor(Trunc(FBorderSize * 2) + (X * 2 + T.FD4));
  Info.X := Floor(Trunc(FBorderSize * 2) + (Y * 2 + T.FD8));
  FGrids[5].Sub_0059C900(Info, Res);
  Info.Y := Floor(X * 2 + T.FD4);
  Info.X := Floor(Trunc(FBorderSize * 2) + (Y * 2 + T.FD8));
  FGrids[6].Sub_0059C900(Info, Res);
  Info.Y := Floor(X * 2 - T.FD4);
  Info.X := Floor(Trunc(FBorderSize * 2) + (Y * 2 + T.FD8));
  FGrids[7].Sub_0059C900(Info, Res);
end;

{ 0x779C48: the height brushes forwarded to the neighbour grids as (row, column) of each grid. }
procedure TXTerrainBorders.RaiseHeight(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);
var
  T: TXTerrain;
begin
  if FTerrain <> nil then
  begin
    T := TXTerrain(FTerrain);
    FGrids[0].Sub_0059BAB0(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[1].Sub_0059BAB0(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Delta);
    FGrids[2].Sub_0059BAB0(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[3].Sub_0059BAB0(-Y, X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[4].Sub_0059BAB0(-Y, X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[5].Sub_0059BAB0(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[6].Sub_0059BAB0(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Delta);
    FGrids[7].Sub_0059BAB0(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
  end;
end;

{ 0x779ED0 }
procedure TXTerrainBorders.LowerHeight(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);
var
  T: TXTerrain;
begin
  if FTerrain <> nil then
  begin
    T := TXTerrain(FTerrain);
    FGrids[0].Sub_0059BAD0(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[1].Sub_0059BAD0(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Delta);
    FGrids[2].Sub_0059BAD0(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[3].Sub_0059BAD0(-Y, X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[4].Sub_0059BAD0(-Y, X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[5].Sub_0059BAD0(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[6].Sub_0059BAD0(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Delta);
    FGrids[7].Sub_0059BAD0(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
  end;
end;

{ 0x77A158 }
procedure TXTerrainBorders.Plateau(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Reproduce: Boolean);
var
  T: TXTerrain;
begin
  if FTerrain <> nil then
  begin
    T := TXTerrain(FTerrain);
    FGrids[0].Sub_0059BAF8(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Reproduce);
    FGrids[1].Sub_0059BAF8(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Reproduce);
    FGrids[2].Sub_0059BAF8(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Reproduce);
    FGrids[3].Sub_0059BAF8(-Y, X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Reproduce);
    FGrids[4].Sub_0059BAF8(-Y, X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Reproduce);
    FGrids[5].Sub_0059BAF8(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Reproduce);
    FGrids[6].Sub_0059BAF8(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Reproduce);
    FGrids[7].Sub_0059BAF8(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Reproduce);
  end;
end;

{ 0x77A3E8 }
procedure TXTerrainBorders.Smooth(X, Y: Integer; RoundShape: Boolean; Radius: Byte);
var
  T: TXTerrain;
begin
  if FTerrain <> nil then
  begin
    T := TXTerrain(FTerrain);
    FGrids[0].Sub_0059BD88(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius);
    FGrids[1].Sub_0059BD88(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius);
    FGrids[2].Sub_0059BD88(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius);
    FGrids[3].Sub_0059BD88(-Y, X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius);
    FGrids[4].Sub_0059BD88(-Y, X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius);
    FGrids[5].Sub_0059BD88(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius);
    FGrids[6].Sub_0059BD88(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius);
    FGrids[7].Sub_0059BD88(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius);
  end;
end;

{ 0x77A658 }
procedure TXTerrainBorders.RandomHeight(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);
var
  T: TXTerrain;
begin
  if FTerrain <> nil then
  begin
    T := TXTerrain(FTerrain);
    FGrids[0].Sub_0059C000(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[1].Sub_0059C000(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Delta);
    FGrids[2].Sub_0059C000(-Y + ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[3].Sub_0059C000(-Y, X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[4].Sub_0059C000(-Y, X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[5].Sub_0059C000(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X + ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
    FGrids[6].Sub_0059C000(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X, RoundShape, Radius, Delta);
    FGrids[7].Sub_0059C000(-Y - ((Trunc(FBorderSize) + T.FD8) div 2), X - ((Trunc(FBorderSize) + T.FD4) div 2), RoundShape, Radius, Delta);
  end;
end;

{ 0x77A8E0 }
procedure TXTerrainBorders.RebuildNeighbors;
begin
  UpdateFieldGeometry;
  ResizeNeighbors;
end;

{ 0x77A8F4 }
procedure TXTerrainBorders.ResizeNeighbors;
var
  T: TXTerrain;
begin
  if FTerrain <> nil then
  begin
    T := TXTerrain(FTerrain);
    FGrids[0].Sub_0059BA44(Round(FBorderSize), Round(FBorderSize));
    FGrids[2].Sub_0059BA44(Round(FBorderSize), Round(FBorderSize));
    FGrids[7].Sub_0059BA44(Round(FBorderSize), Round(FBorderSize));
    FGrids[5].Sub_0059BA44(Round(FBorderSize), Round(FBorderSize));
    FGrids[1].Sub_0059BA44(Round(FBorderSize), T.FD4);
    FGrids[6].Sub_0059BA44(Round(FBorderSize), T.FD4);
    FGrids[3].Sub_0059BA44(T.FD8, Round(FBorderSize));
    FGrids[4].Sub_0059BA44(T.FD8, Round(FBorderSize));
  end;
end;

{ 0x77AA2C (written from the disassembly): sampling ranges and positions of the eight height fields. }
procedure TXTerrainBorders.UpdateFieldGeometry;
var
  T: TXTerrain;

  procedure Corner(I: Integer; PX, PZ: Single);
  begin
    HF(I).XSamplingScale.Min := -FBorderSize / 2;
    HF(I).XSamplingScale.Max := FBorderSize / 2 + 0.5;
    HF(I).XSamplingScale.Step := FSamplingStep;
    HF(I).YSamplingScale.Min := -FBorderSize / 2;
    HF(I).YSamplingScale.Max := FBorderSize / 2 + 0.5;
    HF(I).YSamplingScale.Step := FSamplingStep;
    FFields[I].Position.Sub_00890CA4(PX, 0, PZ);
  end;

begin
  if FTerrain = nil then
    Exit;
  T := TXTerrain(FTerrain);
  Corner(0, -(T.FD4 / 2 + FBorderSize / 2), -(T.FD8 / 2 + FBorderSize / 2));
  Corner(2, T.FD4 / 2 + FBorderSize / 2, -(T.FD8 / 2 + FBorderSize / 2));
  Corner(5, -(T.FD4 / 2 + FBorderSize / 2), T.FD8 / 2 + FBorderSize / 2);
  Corner(7, T.FD4 / 2 + FBorderSize / 2, T.FD8 / 2 + FBorderSize / 2);
  { 1: -Z edge }
  HF(1).XSamplingScale.Min := (-T.FD4) / 2;
  HF(1).XSamplingScale.Max := T.FD4 / 2 + 0.5;
  HF(1).XSamplingScale.Step := FSamplingStep;
  HF(1).YSamplingScale.Min := -FBorderSize / 2;
  HF(1).YSamplingScale.Max := FBorderSize / 2 + 0.5 - FSamplingStep;
  HF(1).YSamplingScale.Step := FSamplingStep;
  FFields[1].Position.Sub_00890CA4(0, 0, -(T.FD8 / 2 + FBorderSize / 2));
  { 6: +Z edge }
  HF(6).XSamplingScale.Min := (-T.FD4) / 2;
  HF(6).XSamplingScale.Max := T.FD4 / 2 + 0.5;
  HF(6).XSamplingScale.Step := FSamplingStep;
  HF(6).YSamplingScale.Min := -FBorderSize / 2 + FSamplingStep;
  HF(6).YSamplingScale.Max := FBorderSize / 2 + 0.5;
  HF(6).YSamplingScale.Step := FSamplingStep;
  FFields[6].Position.Sub_00890CA4(0, 0, T.FD8 / 2 + FBorderSize / 2);
  { 3: -X edge }
  HF(3).XSamplingScale.Min := -FBorderSize / 2 + FSamplingStep;
  HF(3).XSamplingScale.Max := FBorderSize / 2 + 0.5;
  HF(3).XSamplingScale.Step := FSamplingStep;
  HF(3).YSamplingScale.Min := (-T.FD8) / 2;
  HF(3).YSamplingScale.Max := T.FD8 / 2 + 0.5;
  HF(3).YSamplingScale.Step := FSamplingStep;
  FFields[3].Position.Sub_00890CA4(-(T.FD4 / 2 + FBorderSize / 2), 0, 0);
  { 4: +X edge }
  HF(4).XSamplingScale.Min := -FBorderSize / 2;
  HF(4).XSamplingScale.Max := FBorderSize / 2 + 0.5 - FSamplingStep;
  HF(4).XSamplingScale.Step := FSamplingStep;
  HF(4).YSamplingScale.Min := (-T.FD8) / 2;
  HF(4).YSamplingScale.Max := T.FD8 / 2 + 0.5;
  HF(4).YSamplingScale.Step := FSamplingStep;
  FFields[4].Position.Sub_00890CA4(T.FD4 / 2 + FBorderSize / 2, 0, 0);
end;

{ 0x77B3F0 }
procedure JoinHorizontal(A, B: TXTerrainDataLite);
var
  I, Edge, Count: Integer;
  Total: Single;
begin
  Edge := A.Height;
  for I := 0 to A.Width do
  begin
    Total := 0;
    Count := 0;
    if I <> 0 then
    begin
      Total := Total + A.Sub_0059B8FC(I - 1, Edge);
      Total := Total + B.Sub_0059B8FC(I - 1, 0);
      Total := Total + A.Sub_0059B8FC(I - 1, Edge - 1);
      Total := Total + B.Sub_0059B8FC(I - 1, 1);
      Inc(Count, 4);
    end;
    Total := Total + A.Sub_0059B8FC(I, Edge);
    Total := Total + B.Sub_0059B8FC(I, 0);
    Total := Total + A.Sub_0059B8FC(I, Edge - 1);
    Total := Total + B.Sub_0059B8FC(I, 1);
    Inc(Count, 4);
    if I <> B.Width then
    begin
      Total := Total + A.Sub_0059B8FC(I + 1, Edge);
      Total := Total + B.Sub_0059B8FC(I + 1, 0);
      Total := Total + A.Sub_0059B8FC(I + 1, Edge - 1);
      Total := Total + B.Sub_0059B8FC(I + 1, 1);
      Inc(Count, 4);
    end;
    A.Sub_0059B934(I, Edge, Total / Count);
    B.Sub_0059B934(I, 0, Total / Count);
  end;
end;

{ 0x77B568 }
procedure JoinVertical(A, B: TXTerrainDataLite);
var
  I, Edge, Count: Integer;
  Total: Single;
begin
  Edge := A.Width;
  for I := 0 to A.Height do
  begin
    Total := 0;
    Count := 0;
    if I <> 0 then
    begin
      Total := Total + A.Sub_0059B8FC(Edge, I - 1);
      Total := Total + B.Sub_0059B8FC(0, I - 1);
      Total := Total + A.Sub_0059B8FC(Edge - 1, I - 1);
      Total := Total + B.Sub_0059B8FC(1, I - 1);
      Inc(Count, 4);
    end;
    Total := Total + A.Sub_0059B8FC(Edge, I);
    Total := Total + B.Sub_0059B8FC(0, I);
    Total := Total + A.Sub_0059B8FC(Edge - 1, I);
    Total := Total + B.Sub_0059B8FC(1, I);
    Inc(Count, 4);
    if Edge <> B.Width then
    begin
      Total := Total + A.Sub_0059B8FC(Edge, I + 1);
      Total := Total + B.Sub_0059B8FC(0, I + 1);
      Total := Total + A.Sub_0059B8FC(Edge - 1, I + 1);
      Total := Total + B.Sub_0059B8FC(1, I + 1);
      Inc(Count, 4);
    end;
    A.Sub_0059B934(Edge, I, Total / Count);
    B.Sub_0059B934(0, I, Total / Count);
  end;
end;

{ 0x77B6E4: joins the neighbour grids along their shared edges and to the terrain heights. }
procedure TXTerrainBorders.RebuildMesh;
var
  X, Y: Integer;
  Grid: TXTerrainDataLite;
  D: TXTerrainData;
begin
  if FTerrain <> nil then
  begin
    D := TXTerrainData(TXTerrain(FTerrain).FC8);
    JoinHorizontal(FGrids[0], FGrids[1]);
    JoinHorizontal(FGrids[1], FGrids[2]);
    JoinHorizontal(FGrids[5], FGrids[6]);
    JoinHorizontal(FGrids[6], FGrids[7]);
    JoinVertical(FGrids[0], FGrids[3]);
    JoinVertical(FGrids[3], FGrids[5]);
    JoinVertical(FGrids[2], FGrids[4]);
    JoinVertical(FGrids[4], FGrids[7]);
    Grid := FGrids[0];
    Y := Grid.Height;
    X := Grid.Width;
    Grid.Sub_0059B934(X, Y, D.Sub_0082EDCC(0, D.Height));
    Y := 0;
    X := FGrids[2].Width;
    FGrids[2].Sub_0059B934(X, Y, D.Sub_0082EDCC(D.Width, D.Height));
    Y := 0;
    X := 0;
    FGrids[7].Sub_0059B934(X, Y, D.Sub_0082EDCC(D.Width, 0));
    Grid := FGrids[5];
    Y := Grid.Height;
    X := 0;
    Grid.Sub_0059B934(X, Y, D.Sub_0082EDCC(0, 0));
    X := FGrids[1].Width;
    for Y := 0 to FGrids[1].Height do
      FGrids[1].Sub_0059B934(X, Y, D.Sub_0082EDCC(Y, D.Height));
    X := 0;
    for Y := 0 to FGrids[6].Height do
      FGrids[6].Sub_0059B934(X, Y, D.Sub_0082EDCC(Y, 0));
    Y := FGrids[3].Height;
    for X := 0 to FGrids[3].Width do
      FGrids[3].Sub_0059B934(X, Y, D.Sub_0082EDCC(0, FGrids[3].Width - X));
    Y := 0;
    for X := 0 to FGrids[4].Width do
      FGrids[4].Sub_0059B934(X, Y, D.Sub_0082EDCC(D.Width, FGrids[4].Width - X));
    FEdgesReady := True;
  end;
end;

{ 0x77B99C: the tile render material takes the default tile block's library material. }
procedure TXTerrainBorders.SetupTileMaterial(M: TOSWMaterial);
var
  Tex: TOSWMaterial;
  Idx: Integer;
  T: TXTerrain;
begin
  T := TXTerrain(FTerrain);
  Tex := nil;
  Idx := 1;
  if (T.FD0 <> nil) and (TXTerrainSet(T.FD0).GetDefaultTileBlock <> nil) then
    Idx := TXTerrainSet(T.FD0).GetDefaultTileBlock.LibMatIndex;
  if (T.FCC.MaterialLibrary <> nil) and (Idx < T.FCC.MaterialLibrary.Materials.Count) then
    Tex := TOSWLibMaterial(T.FCC.MaterialLibrary.Materials.Sub_004F0BE4(Idx)).Material;
  if Tex <> nil then
  begin
    M.Texture.FilteringQuality := Tex.Texture.FilteringQuality;
    M.Texture.TextureFormat := TOSWTextureFormat(1);
    M.Texture.MinFilter := TGLMinFilter(5);
    M.Texture.MagFilter := TGLMagFilter(1);
    M.Texture.ImageAlpha := Tex.Texture.ImageAlpha;
    M.Texture.Disabled := Tex.Texture.Disabled;
    M.FrontProperties.Assign(Tex.FrontProperties);
    M.BackProperties.Assign(Tex.BackProperties);
    M.FrontProperties.Diffuse.Sub_004E9A90(ClrWhite);
    M.BackProperties.Diffuse.Sub_004E9A90(ClrWhite);
  end
  else
  begin
    M.Texture.Disabled := False;
    M.Texture.TextureMode := TOSWTextureMode(1);
    M.Texture.TextureFormat := TOSWTextureFormat(1);
    M.Texture.MinFilter := TGLMinFilter(5);
    M.Texture.MagFilter := TGLMagFilter(1);
    M.FrontProperties.Diffuse.Sub_004E9A90(ClrWhite);
    M.BackProperties.Diffuse.Sub_004E9A90(ClrWhite);
  end;
end;

{ 0x77BEB8: the (up to four) texture layers of the border cell at (AX, AY). Nested 0x77BBA0 / 0x77BD50 fill the
  texture and alpha corners; their nested 0x77BB68 / 0x77BD18 rotate the corner index. }
procedure TXTerrainBorders.BuildCellLayers(M: TXTerrainDataLite; P: PXTerrainBorderLayers; AX, AY: Single;
  var Res: Byte);
var
  SX, SY: Single;

  function Corner(K: Byte; Rot, Mirror: Integer): Byte;          { 0x77BB68 / 0x77BD18 }
  begin
    if Mirror = 0 then
      Result := (K + Rot) and 3
    else
      Result := 3 - ((K + Rot) and 3);
  end;

  { 0x77BBA0: A = layer, B = texture index, C/D = tile width/height, E = tile size, (X, Y) = tile origin,
    F = rotation, G = flip V, H = mirror, I = layer kind }
  procedure FillTexture(A, B: Byte; C, D, E: Integer; X, Y: Single; F, G, H, I: Integer);
  var
    L: ^TXTerrainBorderLayer;
    K: Byte;
  begin
    L := @P^[A];
    L^.TextureIndex := B;
    L^.Rotation := I;
    K := Corner(0, F, H);
    L^.UV[K].U := X / C + SX;
    L^.UV[K].V := Y / D + SY;
    if G <> 0 then L^.UV[K].V := 1 - L^.UV[K].V;
    K := Corner(1, F, H);
    L^.UV[K].U := (E + X) / C - SX;
    L^.UV[K].V := Y / D + SY;
    if G <> 0 then L^.UV[K].V := 1 - L^.UV[K].V;
    K := Corner(2, F, H);
    L^.UV[K].U := (E + X) / C - SX;
    L^.UV[K].V := (E + Y) / D - SY;
    if G <> 0 then L^.UV[K].V := 1 - L^.UV[K].V;
    K := Corner(3, F, H);
    L^.UV[K].U := X / C + SX;
    L^.UV[K].V := (E + Y) / D - SY;
    if G <> 0 then L^.UV[K].V := 1 - L^.UV[K].V;
  end;

  { 0x77BD50: the same corners into the alpha set (B and I are not stored) }
  procedure FillAlpha(A, B: Byte; C, D, E: Integer; X, Y: Single; F, G, H, I: Integer);
  var
    L: ^TXTerrainBorderLayer;
    K: Byte;
  begin
    L := @P^[A];
    K := Corner(0, F, H);
    L^.AlphaUV[K].U := X / C + SX;
    L^.AlphaUV[K].V := Y / D + SY;
    if G <> 0 then L^.AlphaUV[K].V := 1 - L^.AlphaUV[K].V;
    K := Corner(1, F, H);
    L^.AlphaUV[K].U := (E + X) / C - SX;
    L^.AlphaUV[K].V := Y / D + SY;
    if G <> 0 then L^.AlphaUV[K].V := 1 - L^.AlphaUV[K].V;
    K := Corner(2, F, H);
    L^.AlphaUV[K].U := (E + X) / C - SX;
    L^.AlphaUV[K].V := (E + Y) / D - SY;
    if G <> 0 then L^.AlphaUV[K].V := 1 - L^.AlphaUV[K].V;
    K := Corner(3, F, H);
    L^.AlphaUV[K].U := X / C + SX;
    L^.AlphaUV[K].V := (E + Y) / D - SY;
    if G <> 0 then L^.AlphaUV[K].V := 1 - L^.AlphaUV[K].V;
  end;

  { the four corner materials are the bytes of the cell's first Integer, the transition kind its second }
  function QCell(const Q: TXTerrainDataLiteCell; I: Integer): Byte;
  begin
    Result := PByte(PAnsiChar(@Q.A) + I)^;
  end;

var
  Count, J, I, Mask, V, Idx: Integer;
  Uniq: array[0..3] of Byte;
  PtX, PtY: Integer;
  N, C: Byte;
  Found: Boolean;
  E: TXTileBlock;
  Q: TXTerrainDataLiteCell;
begin
  Res := 0;
  SX := 0;
  SY := 0;
  Q := M.Sub_0059B854(Round(AX) + M.Width div 2, Round(AY) + M.Height div 2);
  Count := 0;
  for I := 0 to 3 do
  begin
    C := QCell(Q, (I div 2) * 2 + I mod 2);
    Found := False;
    for J := 0 to Count - 1 do
      if C = Uniq[J] then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Uniq[Count] := C;
      Inc(Count);
    end;
  end;
  for I := 0 to Count - 1 do
    for J := I + 1 to Count - 1 do
      if Uniq[I] > Uniq[J] then
      begin
        C := Uniq[I];
        Uniq[I] := Uniq[J];
        Uniq[J] := C;
      end;
  N := 0;
  PtX := 0;
  PtY := 0;
  for J := 0 to Count - 1 do
  begin
    Mask := 0;
    Idx := Uniq[J];
    if Uniq[J] = QCell(Q, 0) then Inc(Mask, 8);
    if Uniq[J] = QCell(Q, 2) then Inc(Mask, 4);
    if Uniq[J] = QCell(Q, 1) then Inc(Mask, 2);
    if Uniq[J] = QCell(Q, 3) then Inc(Mask);
    E := TXTerrainSet(TXTerrain(FTerrain).FD0).Sub_0082E2F4(Idx);
    case Ord(E.TileScheme) of
      0:
        begin
          if (Count = 1) or (J = 0) then Mask := 15;
          V := Sub_0050DB08(Mask, Byte(Q.B), Ord(E.TileType));
          case Ord(E.TileType) of
            0, 1:
              begin
                PtX := V div E.Cols * E.TileSize;
                PtY := V mod E.Cols * E.TileSize;
                SX := E.XOffset;
                SY := E.YOffset;
              end;
          end;
          FillTexture(N, E.LibMatIndex, E.GetTileWidth, E.GetTileHeight, E.TileSize, PtX, PtY, 0, 1, 0, 0);
          Inc(N);
        end;
      1:
        begin
          SX := 1 / 256;
          SY := 1 / 256;
          PtX := (Round(AX) + M.Width div 2) mod E.Rows * E.TileSize;
          PtY := (Round(AY) + M.Height div 2) mod E.Rows * E.TileSize;
          FillTexture(N, E.LibMatIndex, E.GetTileWidth, E.GetTileHeight, E.TileSize, PtX, PtY, 0, 0, 1, 0);
          if J = 0 then
          begin
            Mask := 0;
            V := Sub_0050DAEC(Mask, Byte(Q.B));
          end
          else
          begin
            if Mask = 15 then Mask := 0;
            V := Sub_0050DAEC(Mask, Byte(Q.B));
          end;
          PtX := V div E.AlphaCols * E.AlphaTileSize;
          PtY := V mod E.AlphaCols * E.AlphaTileSize;
          FillAlpha(N, E.AlphaLibMatIndex, E.AlphaRows * E.AlphaTileSize, E.AlphaCols * E.AlphaTileSize,
            E.AlphaTileSize, PtX, PtY, 2, 1, 0, 1);
          Inc(N);
        end;
    end;
  end;
  Res := N;
end;

{ 0x77C264: draws the tile textures of one neighbour grid into its 512x512 texture through the frame buffer. }
procedure TXTerrainBorders.RenderTileTexture(var P1: TRenderContextInfo; P2: TXTerrainDataLite; P3: TOSWMaterial;
  P4: TOSWFBOHandle);
var
  L5: Byte;
  LC, L10: Integer;
  L11, L12, L13: Byte;
  L14, L15, L16, L17: Boolean;
  J, I, K, N: Integer;
  X, Y, SX, SY: Single;
  Cnt: Byte;
  Arr: TXTerrainBorderLayers;
  Col: TColorVector;
  S: TOSWStateCache;
  T: TXTerrain;

  procedure ApplyLayer(const L: TXTerrainBorderLayer);
  begin
    if T.FCC.Sub_0081872C.Member1217 then
      T.FCC.MaterialLibrary.Materials.Sub_004F0BE4(L.TextureIndex).Sub_004F00DC(P1)
    else
      T.FCC.MaterialLibrary.Materials.Sub_004F0BE4(L.TextureIndex).Sub_004F0304(P1, T.FCC.Sub_0081872C.TextureMatrix);
  end;

  procedure UnApplyLayer(const L: TXTerrainBorderLayer);
  begin
    if T.FCC.Sub_0081872C.Member1217 then
      T.FCC.MaterialLibrary.Materials.Sub_004F0BE4(L.TextureIndex).Sub_004F025C(P1)
    else
      T.FCC.MaterialLibrary.Materials.Sub_004F0BE4(L.TextureIndex).Sub_004F047C(P1);
  end;

begin
  T := TXTerrain(FTerrain);
  S := TOSWStateCache(P1.GLStates);
  SetupTileMaterial(P3);
  if not P3.Texture.Sub_004ED140 then
    P3.Texture.Sub_004ED14C;                                           { virtual at VMT+$14, no parameters }
  if not GL_EXT_framebuffer_object then                           { flag 0x901B8D }
    Exit;
  glMatrixMode(GL_TEXTURE); glPushMatrix; glLoadIdentity; glScalef(1 / 256, 1 / 256, 1);
  glMatrixMode(GL_MODELVIEW); glPushMatrix; glLoadIdentity; glViewport(0, 0, 512, 512);
  L5 := TileColorMode;
  L13 := Byte(S.DepthFunc);
  L15 := S.Sub_StateEnabled(stLighting);                       { bit 8 }
  L16 := S.Sub_StateEnabled(stFog);                            { bit 7 }
  L14 := S.Sub_StateEnabled(stColorMaterial);                  { bit 3 }
  LC := S.ColorMaterialFace;
  L10 := S.ColorMaterialMode;
  L11 := Byte(S.BlendSrc);                                     { +131 }
  L12 := Byte(S.BlendDst);                                     { +133 }
  L17 := S.Sub_StateEnabled(stTexture2D);                      { bit 20 }
  S.Sub_0088F2D0(P4);
  glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);
  S.Sub_0088FB14(3);
  SX := 512 / P2.Width;
  N := P2.Height;
  SY := 512 / N;
  for I := 0 to N - 1 do
  begin
    Y := I * SY + -256;
    for J := 0 to P2.Width - 1 do
    begin
      X := J * SX + -256;
      BuildCellLayers(P2, @Arr, J - P2.Width div 2, I - P2.Height div 2, Cnt);
      for K := 0 to Cnt - 1 do
      begin
        ApplyLayer(Arr[K]);
        S.Sub_0088EFE8(8);
        S.Sub_0088EFE8(7);
        glBegin(GL_QUADS);
        glMultiTexCoord2fARB(GL_TEXTURE0_ARB, Arr[K].UV[3].U, Arr[K].UV[3].V);
        glMultiTexCoord2fARB(GL_TEXTURE1_ARB, Arr[K].AlphaUV[0].U, Arr[K].AlphaUV[0].V);
        glVertex2f(X, Y);
        glMultiTexCoord2fARB(GL_TEXTURE0_ARB, Arr[K].UV[2].U, Arr[K].UV[2].V);
        glMultiTexCoord2fARB(GL_TEXTURE1_ARB, Arr[K].AlphaUV[1].U, Arr[K].AlphaUV[1].V);
        glVertex2f(X + SX, Y);
        glMultiTexCoord2fARB(GL_TEXTURE0_ARB, Arr[K].UV[1].U, Arr[K].UV[1].V);
        glMultiTexCoord2fARB(GL_TEXTURE1_ARB, Arr[K].AlphaUV[2].U, Arr[K].AlphaUV[2].V);
        glVertex2f(X + SX, Y + SY);
        glMultiTexCoord2fARB(GL_TEXTURE0_ARB, Arr[K].UV[0].U, Arr[K].UV[0].V);
        glMultiTexCoord2fARB(GL_TEXTURE1_ARB, Arr[K].AlphaUV[3].U, Arr[K].AlphaUV[3].V);
        glVertex2f(X, Y + SY);
        glEnd;
        UnApplyLayer(Arr[K]);
      end;
    end;
  end;
  S.Sub_0088F7BC;
  if L5 <> 0 then
    for I := 0 to P2.Height - 1 do
    begin
      Y := I * SY + -256;
      for J := 0 to P2.Width - 1 do
      begin
        X := J * SX + -256;
        BuildCellLayers(P2, @Arr, J - P2.Width div 2, I - P2.Height div 2, Cnt);
        for K := 0 to Cnt - 1 do
        begin
          ApplyLayer(Arr[K]);
          S.Sub_0088EFE8(8);
          S.Sub_0088EFE8(7);
          S.Sub_0088EF90(3);
          S.Sub_0088FC8C(GL_FRONT_AND_BACK, BorderColorMaterialModes[L5]);
          PXTerrainDataLiteVector(@Col)^ := P2.Sub_0059B808(I, J);
          Sub_004A35F4(Col, 0.5);
          S.Sub_0088EFE8($14);
          S.Sub_0088FB78(4, 6);
          glBegin(GL_QUADS);
          glColor4fv(PGLfloat(@Col[0])); glVertex2f(X, Y);
          glColor4fv(PGLfloat(@Col[0])); glVertex2f(X + SX, Y);
          glColor4fv(PGLfloat(@Col[0])); glVertex2f(X + SX, Y + SY);
          glColor4fv(PGLfloat(@Col[0])); glVertex2f(X, Y + SY);
          glEnd;
          S.Sub_0088EFE8(3);
          S.Sub_0088EF90($14);
          UnApplyLayer(Arr[K]);
        end;
      end;
    end;
  S.Sub_0088F7BC;
  S.Sub_0088FB14(L13);
  S.Sub_0088F318(P4);
  S.Sub_0088F0E0(7, L16);
  S.Sub_0088F0E0(8, L15);
  if L5 <> 0 then
  begin
    S.Sub_0088FB78(L11, L12);
    S.Sub_0088F0E0($14, L17);
    S.Sub_0088F0E0(3, L14);
    S.Sub_0088FC8C(LC, L10);
  end;
  glViewport(0, 0, P1.viewPortSize.cx, P1.viewPortSize.cy);
  glMatrixMode(GL_MODELVIEW); glPopMatrix; glMatrixMode(GL_TEXTURE); glPopMatrix;
  if P3.Texture.Sub_004ED284 then
  begin
    P3.Texture.Sub_004EC794(P1);
    glGenerateMipmapEXT(P3.Texture.Image.NativeTextureTarget);    { image virtual at VMT+$30 }
    P3.Texture.Sub_004ECB24(P1);
  end;
end;

{ 0x77CC40 }
procedure TXTerrainBorders.Sub_004CBF58(var P1: TRenderContextInfo; DrawSelf, DrawChildren: Boolean);
var
  LC: Integer;
  L14, L18: Single;
  L21, B22: Boolean;
  L28, L2C: Single;
  I, J: Integer;
  N: TAffineVector;
  R: TRenderContextClippingInfo;
  L104, L144: TMatrix;
  Radius: Single;
  Center: TVector;
  Shader: TXLightShader;
  { the game reads [Self+$114] (TXTerrain) and its +$C8 (TXTerrainData) at every use }
  function Terrain: TXTerrain;
  begin
    Result := TXTerrain(FTerrain);
  end;
  function TerrainData: TXTerrainData;
  begin
    Result := TXTerrain(FTerrain).FC8;
  end;
  procedure Sub_0077CA80(var List: TOSWListHandle; var Field: TOSWSceneObject; var Dirty: Byte);
  begin
    if FUseDisplayLists then
    begin
      if List = nil then List := TOSWListHandle.Create;
      if ((Dirty and 1) <> 0) or (List.Handle = 0) then
      begin
        if List.Handle = 0 then List.AllocateHandle;
        glNewList(List.Handle, GL_COMPILE);
        Field.Sub_004C9A0C(P1);
        glEndList;
        Dirty := Dirty and $FE;
      end;
      glCallList(List.Handle);
    end
    else
    begin
      if (Dirty and 1) <> 0 then
      begin
        if (List <> nil) and (List.Handle <> 0) then List.DestroyHandle;
        Dirty := Dirty and $FE;
      end;
      Field.Sub_004C9A0C(P1);
    end;
  end;

  function Sub_0077CB30(var A, B: TOSWListHandle; var Field: TOSWSceneObject; var Dirty: Byte): Boolean;
  begin
    Result := False;
    if FUseDisplayLists then
    begin
      if A = nil then A := TOSWListHandle.Create;
      if B = nil then B := TOSWListHandle.Create;
      if ((Dirty and 1) <> 0) or (A.Handle = 0) or (B.Handle = 0) then
      begin
        if A.Handle = 0 then A.AllocateHandle;
        if B.Handle = 0 then B.AllocateHandle;
        glNewList(A.Handle, GL_COMPILE);
        Field.Sub_004C9A0C(P1);
        glEndList;
        Dirty := Dirty and $FE;
        Result := True;
      end;
      glCallList(A.Handle);
    end
    else
    begin
      if (Dirty and 1) <> 0 then
      begin
        if (A <> nil) and (A.Handle <> 0) then A.DestroyHandle;
        if (B <> nil) and (B.Handle <> 0) then B.DestroyHandle;
        Dirty := Dirty and $FE;
      end;
      Field.Sub_004C9A0C(P1);
    end;
  end;

begin
  B22 := TOSWStateCache(P1.GLStates).Sub_StateEnabled(stPolygonOffsetFill); { bit 26 }
  L28 := TOSWStateCache(P1.GLStates).PolygonOffsetFactor;
  L2C := TOSWStateCache(P1.GLStates).PolygonOffsetUnits;
  TOSWStateCache(P1.GLStates).Sub_0088FC48(FPolygonFactor, FPolygonUnits);
  TOSWStateCache(P1.GLStates).Sub_0088EF90(26);
  L18 := 0.2;
  if not FEdgesReady then RebuildMesh;
  if (FDirty[0] and 2) <> 0 then begin
    if FFields[0].Material.Texture.Sub_004ED140 then FDirty[0] := FDirty[0] and not 2;
    RenderTileTexture(P1, FGrids[0], FFields[0].Material, FFramebuffers[0]);
  end;
  if (FDirty[1] and 2) <> 0 then begin
    if FFields[1].Material.Texture.Sub_004ED140 then FDirty[1] := FDirty[1] and not 2;
    RenderTileTexture(P1, FGrids[1], FFields[1].Material, FFramebuffers[1]);
  end;
  if (FDirty[2] and 2) <> 0 then begin
    if FFields[2].Material.Texture.Sub_004ED140 then FDirty[2] := FDirty[2] and not 2;
    RenderTileTexture(P1, FGrids[2], FFields[2].Material, FFramebuffers[2]);
  end;
  if (FDirty[3] and 2) <> 0 then begin
    if FFields[3].Material.Texture.Sub_004ED140 then FDirty[3] := FDirty[3] and not 2;
    RenderTileTexture(P1, FGrids[3], FFields[3].Material, FFramebuffers[3]);
  end;
  if (FDirty[4] and 2) <> 0 then begin
    if FFields[4].Material.Texture.Sub_004ED140 then FDirty[4] := FDirty[4] and not 2;
    RenderTileTexture(P1, FGrids[4], FFields[4].Material, FFramebuffers[4]);
  end;
  if (FDirty[5] and 2) <> 0 then begin
    if FFields[5].Material.Texture.Sub_004ED140 then FDirty[5] := FDirty[5] and not 2;
    RenderTileTexture(P1, FGrids[5], FFields[5].Material, FFramebuffers[5]);
  end;
  if (FDirty[6] and 2) <> 0 then begin
    if FFields[6].Material.Texture.Sub_004ED140 then FDirty[6] := FDirty[6] and not 2;
    RenderTileTexture(P1, FGrids[6], FFields[6].Material, FFramebuffers[6]);
  end;
  if (FDirty[7] and 2) <> 0 then begin
    if FFields[7].Material.Texture.Sub_004ED140 then FDirty[7] := FDirty[7] and not 2;
    RenderTileTexture(P1, FGrids[7], FFields[7].Material, FFramebuffers[7]);
  end;
  Shader := TXLightShader(Terrain.FCC.ShadowMap.LightShader);
  if Shader.F30 and Shader.GetGLSLSupport then
  begin
    Shader.SetShaderTarget(2);
    TOSWStateCache(P1.GLStates).Sub_0088F1B8(Shader, P1, Self);
  end;
  BorderTrianglesRendered := 0;
  BorderTilesRendered := 0;
  glGetFloatv(GL_PROJECTION_MATRIX, PGLfloat(@L144));
  L104 := P1.modelViewMatrix^;
  R.origin := P1.cameraPosition;
  R.clippingDirection := P1.cameraDirection;
  R.viewPortRadius := P1.rcci.viewPortRadius;
  R.farClippingDistance := TXHorizonRender(Parent).Sub_00777CD0 + TOSWScene(P1.scene).CurrentGLCamera.DepthOfView;
  R.frustum := Sub_004A7D00(Sub_004A405C(L104, L144));
  Radius := GridRadius(FGrids[0]);
  Center := FFields[0].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[0].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[0].Sub_004CA154));
    Sub_0077CA80(FDisplayLists[0], FFields[0], FDirty[0]);
    glPopMatrix;
    FFields[0].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[0]));
    Inc(BorderTilesRendered);
  end;
  Radius := GridRadius(FGrids[2]);
  Center := FFields[2].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[2].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[2].Sub_004CA154));
    Sub_0077CA80(FDisplayLists[3], FFields[2], FDirty[2]);
    glPopMatrix;
    FFields[2].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[2]));
    Inc(BorderTilesRendered);
  end;
  Radius := GridRadius(FGrids[5]);
  Center := FFields[5].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[5].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[5].Sub_004CA154));
    Sub_0077CA80(FDisplayLists[8], FFields[5], FDirty[5]);
    glPopMatrix;
    FFields[5].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[5]));
    Inc(BorderTilesRendered);
  end;
  Radius := GridRadius(FGrids[7]);
  Center := FFields[7].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[7].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[7].Sub_004CA154));
    Sub_0077CA80(FDisplayLists[11], FFields[7], FDirty[7]);
    glPopMatrix;
    FFields[7].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[7]));
    Inc(BorderTilesRendered);
  end;
  Radius := GridRadius(FGrids[6]);
  Center := FFields[6].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[6].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[6].Sub_004CA154));
    L21 := Sub_0077CB30(FDisplayLists[9], FDisplayLists[10], FFields[6], FDirty[6]);
    glPopMatrix;
    if FUseDisplayLists and L21 then glNewList(FDisplayLists[10].Handle, GL_COMPILE);
    if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
      glBegin(4);
      for LC := 0 to Terrain.FD4 - 1 do begin
        I := Round(FSamplingStep);
        J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
        L14 := FGrids[6].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[6].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[6].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
        glVertex3f(Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 + FSamplingStep);
        I := 0;
        J := LC + 1;
        L14 := FGrids[6].Sub_0059B8FC(I, J);
        N := YVector;
        if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, 0) - TerrainData.Sub_0082EDCC(J, 0)) + N[0];
        if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, 0) - TerrainData.Sub_0082EDCC(J + 1, 0)) + N[0];
        N[2] := TerrainData.Sub_0082EDCC(J, 1) - TerrainData.Sub_0082EDCC(J, 0);
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
        if LC = Terrain.FD4 - 1 then
          glVertex3f(LC - Terrain.FD4 div 2 + 1 + L18, L14, Terrain.FD8 div 2 - L18)
        else
          glVertex3f(LC - Terrain.FD4 div 2 + 1, L14, Terrain.FD8 div 2 - L18);
        I := 0;
        J := LC;
        L14 := FGrids[6].Sub_0059B8FC(I, J);
        N := YVector;
        if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, 0) - TerrainData.Sub_0082EDCC(J, 0)) + N[0];
        if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, 0) - TerrainData.Sub_0082EDCC(J + 1, 0)) + N[0];
        N[2] := TerrainData.Sub_0082EDCC(J, 1) - TerrainData.Sub_0082EDCC(J, 0);
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
        if LC = 0 then
          glVertex3f(LC - Terrain.FD4 div 2 - L18, L14, Terrain.FD8 div 2 - L18)
        else
          glVertex3f(LC - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 - L18);
        if LC mod Round(FSamplingStep) = 0 then begin
          I := Round(FSamplingStep);
          J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          L14 := FGrids[6].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[6].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[6].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
          glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 + FSamplingStep);
          I := 0;
          J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          L14 := FGrids[6].Sub_0059B8FC(I, J);
          N := YVector;
          if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, 0) - TerrainData.Sub_0082EDCC(J, 0)) + N[0];
          if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, 0) - TerrainData.Sub_0082EDCC(J + 1, 0)) + N[0];
          N[2] := TerrainData.Sub_0082EDCC(J, 1) - TerrainData.Sub_0082EDCC(J, 0);
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
          if LC + FSamplingStep >= Terrain.FD4 - 1 then
            glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2 + L18, L14, Terrain.FD8 div 2 - L18)
          else
            glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 - L18);
          I := Round(FSamplingStep);
          J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
          L14 := FGrids[6].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[6].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[6].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
          glVertex3f(Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 + FSamplingStep);
        end;
      end;
      glEnd;
    end;
    if FUseDisplayLists and L21 then glEndList;
    if FUseDisplayLists then glCallList(FDisplayLists[10].Handle);
    FFields[6].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[6]));
    Inc(BorderTilesRendered);
  end;
  Radius := GridRadius(FGrids[1]);
  Center := FFields[1].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[1].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[1].Sub_004CA154));
    L21 := Sub_0077CB30(FDisplayLists[1], FDisplayLists[2], FFields[1], FDirty[1]);
    glPopMatrix;
    if FUseDisplayLists and L21 then glNewList(FDisplayLists[2].Handle, GL_COMPILE);
    if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
      glBegin(4);
      for LC := 0 to Terrain.FD4 - 1 do begin
        I := Round(FGrids[1].Width - FSamplingStep);
        J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
        L14 := FGrids[1].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[1].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[1].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
        glVertex3f(Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 - FSamplingStep);
        I := FGrids[1].Width;
        J := LC;
        L14 := FGrids[1].Sub_0059B8FC(I, J);
        N := YVector;
        if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height)) + N[0];
        if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J + 1, TerrainData.Height)) + N[0];
        N[2] := TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height - 1);
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
        if LC = 0 then
          glVertex3f(LC - Terrain.FD4 div 2 - L18, L14, (-Terrain.FD8) div 2 + L18)
        else
          glVertex3f(LC - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 + L18);
        I := FGrids[1].Width;
        J := LC + 1;
        L14 := FGrids[1].Sub_0059B8FC(I, J);
        N := YVector;
        if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height)) + N[0];
        if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J + 1, TerrainData.Height)) + N[0];
        N[2] := TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height - 1);
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
        if LC = Terrain.FD4 - 1 then
          glVertex3f(LC - Terrain.FD4 div 2 + 1 + L18, L14, (-Terrain.FD8) div 2 + L18)
        else
          glVertex3f(LC - Terrain.FD4 div 2 + 1, L14, (-Terrain.FD8) div 2 + L18);
        if LC mod Round(FSamplingStep) = 0 then begin
          I := Round(FGrids[1].Width - FSamplingStep);
          J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          L14 := FGrids[1].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[1].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[1].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
          glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 - FSamplingStep);
          I := Round(FGrids[1].Width - FSamplingStep);
          J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
          L14 := FGrids[1].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[1].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[1].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
          glVertex3f(Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 - FSamplingStep);
          I := FGrids[1].Width;
          J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          L14 := FGrids[1].Sub_0059B8FC(I, J);
          N := YVector;
          if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height)) + N[0];
          if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J + 1, TerrainData.Height)) + N[0];
          N[2] := TerrainData.Sub_0082EDCC(J, TerrainData.Height - 1) - TerrainData.Sub_0082EDCC(J, TerrainData.Height);
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
          if LC + FSamplingStep >= Terrain.FD4 then
            glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2 + L18, L14, (-Terrain.FD8) div 2 + L18)
          else
            glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 + L18);
        end;
      end;
      glEnd;
    end;
    if FUseDisplayLists and L21 then glEndList;
    if FUseDisplayLists then glCallList(FDisplayLists[2].Handle);
    FFields[1].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[1]));
    Inc(BorderTilesRendered);
  end;
  Radius := GridRadius(FGrids[4]);
  Center := FFields[4].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[4].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[4].Sub_004CA154));
    L21 := Sub_0077CB30(FDisplayLists[6], FDisplayLists[7], FFields[4], FDirty[4]);
    glPopMatrix;
    if FUseDisplayLists and L21 then glNewList(FDisplayLists[7].Handle, GL_COMPILE);
    if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
      glBegin(4);
      for LC := 0 to Terrain.FD8 - 1 do begin
        I := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
        J := Round(FSamplingStep);
        L14 := FGrids[4].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[4].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[4].Height then N[0] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[4].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[4].Width then N[2] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
        glVertex3f(Terrain.FD4 div 2 + FSamplingStep, L14, Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD8 div 2);
        I := LC;
        J := 0;
        L14 := FGrids[4].Sub_0059B8FC(I, J);
        N := YVector;
        N[0] := TerrainData.Sub_0082EDCC(TerrainData.Width - 1, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I);
        if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I)) + N[2];
        if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I + 1))) + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
        if LC = 0 then
          glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2 - L18)
        else
          glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2);
        I := LC + 1;
        J := 0;
        L14 := FGrids[4].Sub_0059B8FC(I, J);
        N := YVector;
        N[0] := TerrainData.Sub_0082EDCC(TerrainData.Width - 1, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I);
        if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I)) + N[2];
        if I < TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I + 1))) + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
        if LC = Terrain.FD8 - 1 then
          glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2 + 1 + L18)
        else
          glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2 + 1);
        if LC mod Round(FSamplingStep) = 0 then begin
          I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          J := Round(FSamplingStep);
          L14 := FGrids[4].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[4].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[4].Height then N[0] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[4].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[4].Width then N[2] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
          glVertex3f(Terrain.FD4 div 2 + FSamplingStep, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
          I := Round(Trunc(LC / FSamplingStep + 0) * FSamplingStep);
          J := Round(FSamplingStep);
          L14 := FGrids[4].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[4].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[4].Height then N[0] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[4].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[4].Width then N[2] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
          glVertex3f(Terrain.FD4 div 2 + FSamplingStep, L14, Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD8 div 2);
          I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          J := 0;
          L14 := FGrids[4].Sub_0059B8FC(I, J);
          N := YVector;
          N[0] := TerrainData.Sub_0082EDCC(TerrainData.Width - 1, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I);
          if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I)) + N[2];
          if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I + 1))) + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
          if LC + FSamplingStep >= Terrain.FD8 then
            glVertex3f(Terrain.FD4 div 2 - L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2 + L18)
          else
            glVertex3f(Terrain.FD4 div 2 - L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
        end;
      end;
      glEnd;
    end;
    if FUseDisplayLists and L21 then glEndList;
    if FUseDisplayLists then glCallList(FDisplayLists[7].Handle);
    FFields[4].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[4]));
    Inc(BorderTilesRendered);
  end;
  Radius := GridRadius(FGrids[3]);
  Center := FFields[3].Sub_004CA428;
  if Sub_004A7E28(PAffineVector(@Center)^, R, Radius) then begin
    FFields[3].Material.Sub_004EF810(P1);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FFields[3].Sub_004CA154));
    L21 := Sub_0077CB30(FDisplayLists[4], FDisplayLists[5], FFields[3], FDirty[3]);
    glPopMatrix;
    if FUseDisplayLists and L21 then glNewList(FDisplayLists[5].Handle, GL_COMPILE);
    if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
      glBegin(4);
      for LC := 0 to Terrain.FD8 - 1 do begin
        I := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
        J := Round(FGrids[3].Height - FSamplingStep);
        L14 := FGrids[3].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[3].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[3].Height then N[0] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[3].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[3].Width then N[2] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
        glVertex3f((-Terrain.FD4) div 2 - FSamplingStep, L14, Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD8 div 2);
        I := LC + 1;
        J := Round(FGrids[3].Height);
        L14 := FGrids[3].Sub_0059B8FC(I, J);
        N := YVector;
        N[0] := TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(1, TerrainData.Height - I);
        if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - I)) + N[2];
        if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I + 1))) + N[2];
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
        if LC = Terrain.FD8 - 1 then
          glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2 + 1 + L18)
        else
          glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2 + 1);
        I := LC;
        J := Round(FGrids[3].Height);
        L14 := FGrids[3].Sub_0059B8FC(I, J);
        N := YVector;
        N[0] := TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(1, TerrainData.Height - I);
        if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - I)) + N[2];
        if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I + 1))) + N[2];
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
        if LC = 0 then
          glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2 - L18)
        else
          glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2);
        if LC mod Round(FSamplingStep) = 0 then begin
          I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          J := Round(FGrids[3].Height - FSamplingStep);
          L14 := FGrids[3].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[3].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[3].Height then N[0] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[3].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[3].Width then N[2] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
          glVertex3f((-Terrain.FD4) div 2 - FSamplingStep, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
          I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
          J := Round(FGrids[3].Height);
          L14 := FGrids[3].Sub_0059B8FC(I, J);
          N := YVector;
          N[0] := TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(1, TerrainData.Height - I);
          if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - I)) + N[2];
          if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I + 1))) + N[2];
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
          if LC + FSamplingStep >= Terrain.FD8 then
            glVertex3f((-Terrain.FD4) div 2 + L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2 + L18)
          else
            glVertex3f((-Terrain.FD4) div 2 + L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
          I := Round(Trunc(LC / FSamplingStep + 0) * FSamplingStep);
          J := Round(FGrids[3].Height - FSamplingStep);
          L14 := FGrids[3].Sub_0059B8FC(I, J);
          N := YVector;
          if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[3].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
          if Round(J + FSamplingStep) < FGrids[3].Height then N[0] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
          if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[3].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
          if Round(I + FSamplingStep) < FGrids[3].Width then N[2] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
          Sub_004A328C(N);
          glNormal3fv(PGLfloat(@N[0]));
          glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
          glVertex3f((-Terrain.FD4) div 2 - FSamplingStep, L14, Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD8 div 2);
        end;
      end;
      glEnd;
    end;
    if FUseDisplayLists and L21 then glEndList;
    if FUseDisplayLists then glCallList(FDisplayLists[5].Handle);
    FFields[3].Material.Sub_004EFAFC(P1);
    Inc(BorderTrianglesRendered, TriangleCount(FGrids[3]));
    Inc(BorderTilesRendered);
  end;
  Shader := TXLightShader(Terrain.FCC.ShadowMap.LightShader);
  if Shader.F30 and Shader.GetGLSLSupport then
    TOSWStateCache(P1.GLStates).Sub_0088F244(Shader, P1);
  TOSWStateCache(P1.GLStates).Sub_0088F0E0(26, B22);
  TOSWStateCache(P1.GLStates).Sub_0088FC48(L28, L2C);
end;


{ 0x7829A4 }
procedure TXTerrainBorders.Sub_007829A4(var P1: TRenderContextInfo);
var
  LC: Integer;
  L14, L18: Single;
  L21, B22: Boolean;
  L28, L2C: Single;
  I, J: Integer;
  N: TAffineVector;
  R: TRenderContextClippingInfo;
  L104, L144: TMatrix;
  Radius: Single;
  Center: TVector;
  Shader: TXLightShader;
  { the game reads [Self+$114] (TXTerrain) and its +$C8 (TXTerrainData) at every use }
  function Terrain: TXTerrain;
  begin
    Result := TXTerrain(FTerrain);
  end;
  function TerrainData: TXTerrainData;
  begin
    Result := TXTerrain(FTerrain).FC8;
  end;
  procedure Sub_007827E4(var List: TOSWListHandle; var Field: TOSWSceneObject; var Dirty: Byte);
  begin
    if FUseDisplayLists then
    begin
      if List = nil then List := TOSWListHandle.Create;
      if ((Dirty and 1) <> 0) or (List.Handle = 0) then
      begin
        if List.Handle = 0 then List.AllocateHandle;
        glNewList(List.Handle, GL_COMPILE);
        Field.Sub_004C9A0C(P1);
        glEndList;
        Dirty := Dirty and $FE;
      end;
      glCallList(List.Handle);
    end
    else
    begin
      if (Dirty and 1) <> 0 then
      begin
        if (List <> nil) and (List.Handle <> 0) then List.DestroyHandle;
        Dirty := Dirty and $FE;
      end;
      Field.Sub_004C9A0C(P1);
    end;
  end;

  function Sub_00782894(var A, B: TOSWListHandle; var Field: TOSWSceneObject; var Dirty: Byte): Boolean;
  begin
    Result := False;
    if FUseDisplayLists then
    begin
      if A = nil then A := TOSWListHandle.Create;
      if B = nil then B := TOSWListHandle.Create;
      if ((Dirty and 1) <> 0) or (A.Handle = 0) or (B.Handle = 0) then
      begin
        if A.Handle = 0 then A.AllocateHandle;
        if B.Handle = 0 then B.AllocateHandle;
        glNewList(A.Handle, GL_COMPILE);
        Field.Sub_004C9A0C(P1);
        glEndList;
        Dirty := Dirty and $FE;
        Result := True;
      end;
      glCallList(A.Handle);
    end
    else
    begin
      if (Dirty and 1) <> 0 then
      begin
        if (A <> nil) and (A.Handle <> 0) then A.DestroyHandle;
        if (B <> nil) and (B.Handle <> 0) then B.DestroyHandle;
        Dirty := Dirty and $FE;
      end;
      Field.Sub_004C9A0C(P1);
    end;
  end;

begin
  B22 := TOSWStateCache(P1.GLStates).Sub_StateEnabled(stPolygonOffsetFill); { bit 26 }
  L28 := TOSWStateCache(P1.GLStates).PolygonOffsetFactor;
  L2C := TOSWStateCache(P1.GLStates).PolygonOffsetUnits;
  TOSWStateCache(P1.GLStates).Sub_0088FC48(FPolygonFactor, FPolygonUnits);
  TOSWStateCache(P1.GLStates).Sub_0088EF90(26);
  L18 := 0.2;
  if not FEdgesReady then RebuildMesh;
  if (FDirty[0] and 2) <> 0 then begin
    if FFields[0].Material.Texture.Sub_004ED140 then FDirty[0] := FDirty[0] and not 2;
    RenderTileTexture(P1, FGrids[0], FFields[0].Material, FFramebuffers[0]);
  end;
  if (FDirty[1] and 2) <> 0 then begin
    if FFields[1].Material.Texture.Sub_004ED140 then FDirty[1] := FDirty[1] and not 2;
    RenderTileTexture(P1, FGrids[1], FFields[1].Material, FFramebuffers[1]);
  end;
  if (FDirty[2] and 2) <> 0 then begin
    if FFields[2].Material.Texture.Sub_004ED140 then FDirty[2] := FDirty[2] and not 2;
    RenderTileTexture(P1, FGrids[2], FFields[2].Material, FFramebuffers[2]);
  end;
  if (FDirty[3] and 2) <> 0 then begin
    if FFields[3].Material.Texture.Sub_004ED140 then FDirty[3] := FDirty[3] and not 2;
    RenderTileTexture(P1, FGrids[3], FFields[3].Material, FFramebuffers[3]);
  end;
  if (FDirty[4] and 2) <> 0 then begin
    if FFields[4].Material.Texture.Sub_004ED140 then FDirty[4] := FDirty[4] and not 2;
    RenderTileTexture(P1, FGrids[4], FFields[4].Material, FFramebuffers[4]);
  end;
  if (FDirty[5] and 2) <> 0 then begin
    if FFields[5].Material.Texture.Sub_004ED140 then FDirty[5] := FDirty[5] and not 2;
    RenderTileTexture(P1, FGrids[5], FFields[5].Material, FFramebuffers[5]);
  end;
  if (FDirty[6] and 2) <> 0 then begin
    if FFields[6].Material.Texture.Sub_004ED140 then FDirty[6] := FDirty[6] and not 2;
    RenderTileTexture(P1, FGrids[6], FFields[6].Material, FFramebuffers[6]);
  end;
  if (FDirty[7] and 2) <> 0 then begin
    if FFields[7].Material.Texture.Sub_004ED140 then FDirty[7] := FDirty[7] and not 2;
    RenderTileTexture(P1, FGrids[7], FFields[7].Material, FFramebuffers[7]);
  end;
  BorderTrianglesRendered := 0;
  BorderTilesRendered := 0;
  glGetFloatv(GL_PROJECTION_MATRIX, PGLfloat(@L144));
  L104 := P1.modelViewMatrix^;
  R.origin := P1.cameraPosition;
  R.clippingDirection := P1.cameraDirection;
  R.viewPortRadius := P1.rcci.viewPortRadius;
  R.farClippingDistance := TXHorizonRender(Parent).Sub_00777CD0 + TOSWScene(P1.scene).CurrentGLCamera.DepthOfView;
  R.frustum := Sub_004A7D00(Sub_004A405C(L104, L144));
  FFields[0].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[0].Sub_004CA154));
  Sub_007827E4(FDisplayLists[0], FFields[0], FDirty[0]);
  glPopMatrix;
  FFields[0].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[0]));
  Inc(BorderTilesRendered);
  FFields[2].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[2].Sub_004CA154));
  Sub_007827E4(FDisplayLists[3], FFields[2], FDirty[2]);
  glPopMatrix;
  FFields[2].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[2]));
  Inc(BorderTilesRendered);
  FFields[5].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[5].Sub_004CA154));
  Sub_007827E4(FDisplayLists[8], FFields[5], FDirty[5]);
  glPopMatrix;
  FFields[5].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[5]));
  Inc(BorderTilesRendered);
  FFields[7].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[7].Sub_004CA154));
  Sub_007827E4(FDisplayLists[11], FFields[7], FDirty[7]);
  glPopMatrix;
  FFields[7].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[7]));
  Inc(BorderTilesRendered);
  FFields[6].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[6].Sub_004CA154));
  L21 := Sub_00782894(FDisplayLists[9], FDisplayLists[10], FFields[6], FDirty[6]);
  glPopMatrix;
  if FUseDisplayLists and L21 then glNewList(FDisplayLists[10].Handle, GL_COMPILE);
  if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
    glBegin(4);
    for LC := 0 to Terrain.FD4 - 1 do begin
      I := Round(FSamplingStep);
      J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
      L14 := FGrids[6].Sub_0059B8FC(I, J);
      N := YVector;
      if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[6].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
      if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
      if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[6].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
      if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
      glVertex3f(Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 + FSamplingStep);
      I := 0;
      J := LC + 1;
      L14 := FGrids[6].Sub_0059B8FC(I, J);
      N := YVector;
      if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, 0) - TerrainData.Sub_0082EDCC(J, 0)) + N[0];
      if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, 0) - TerrainData.Sub_0082EDCC(J + 1, 0)) + N[0];
      N[2] := TerrainData.Sub_0082EDCC(J, 1) - TerrainData.Sub_0082EDCC(J, 0);
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
      if LC = Terrain.FD4 - 1 then
        glVertex3f(LC - Terrain.FD4 div 2 + 1 + L18, L14, Terrain.FD8 div 2 - L18)
      else
        glVertex3f(LC - Terrain.FD4 div 2 + 1, L14, Terrain.FD8 div 2 - L18);
      I := 0;
      J := LC;
      L14 := FGrids[6].Sub_0059B8FC(I, J);
      N := YVector;
      if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, 0) - TerrainData.Sub_0082EDCC(J, 0)) + N[0];
      if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, 0) - TerrainData.Sub_0082EDCC(J + 1, 0)) + N[0];
      N[2] := TerrainData.Sub_0082EDCC(J, 1) - TerrainData.Sub_0082EDCC(J, 0);
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
      if LC = 0 then
        glVertex3f(LC - Terrain.FD4 div 2 - L18, L14, Terrain.FD8 div 2 - L18)
      else
        glVertex3f(LC - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 - L18);
      if LC mod Round(FSamplingStep) = 0 then begin
        I := Round(FSamplingStep);
        J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        L14 := FGrids[6].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[6].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[6].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
        glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 + FSamplingStep);
        I := 0;
        J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        L14 := FGrids[6].Sub_0059B8FC(I, J);
        N := YVector;
        if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, 0) - TerrainData.Sub_0082EDCC(J, 0)) + N[0];
        if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, 0) - TerrainData.Sub_0082EDCC(J + 1, 0)) + N[0];
        N[2] := TerrainData.Sub_0082EDCC(J, 1) - TerrainData.Sub_0082EDCC(J, 0);
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
        if LC + FSamplingStep >= Terrain.FD4 - 1 then
          glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2 + L18, L14, Terrain.FD8 div 2 - L18)
        else
          glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 - L18);
        I := Round(FSamplingStep);
        J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
        L14 := FGrids[6].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[6].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[6].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[6].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[6].Sub_0059B8FC(I, J) - FGrids[6].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[6].Width, J / FGrids[6].Height);
        glVertex3f(Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD4 div 2, L14, Terrain.FD8 div 2 + FSamplingStep);
      end;
    end;
    glEnd;
  end;
  if FUseDisplayLists and L21 then glEndList;
  if FUseDisplayLists then glCallList(FDisplayLists[10].Handle);
  FFields[6].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[6]));
  Inc(BorderTilesRendered);
  FFields[1].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[1].Sub_004CA154));
  L21 := Sub_00782894(FDisplayLists[1], FDisplayLists[2], FFields[1], FDirty[1]);
  glPopMatrix;
  if FUseDisplayLists and L21 then glNewList(FDisplayLists[2].Handle, GL_COMPILE);
  if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
    glBegin(4);
    for LC := 0 to Terrain.FD4 - 1 do begin
      I := Round(FGrids[1].Width - FSamplingStep);
      J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
      L14 := FGrids[1].Sub_0059B8FC(I, J);
      N := YVector;
      if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[1].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
      if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
      if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[1].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
      if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
      glVertex3f(Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 - FSamplingStep);
      I := FGrids[1].Width;
      J := LC;
      L14 := FGrids[1].Sub_0059B8FC(I, J);
      N := YVector;
      if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height)) + N[0];
      if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J + 1, TerrainData.Height)) + N[0];
      N[2] := TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height - 1);
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
      if LC = 0 then
        glVertex3f(LC - Terrain.FD4 div 2 - L18, L14, (-Terrain.FD8) div 2 + L18)
      else
        glVertex3f(LC - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 + L18);
      I := FGrids[1].Width;
      J := LC + 1;
      L14 := FGrids[1].Sub_0059B8FC(I, J);
      N := YVector;
      if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height)) + N[0];
      if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J + 1, TerrainData.Height)) + N[0];
      N[2] := TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height - 1);
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
      if LC = Terrain.FD4 - 1 then
        glVertex3f(LC - Terrain.FD4 div 2 + 1 + L18, L14, (-Terrain.FD8) div 2 + L18)
      else
        glVertex3f(LC - Terrain.FD4 div 2 + 1, L14, (-Terrain.FD8) div 2 + L18);
      if LC mod Round(FSamplingStep) = 0 then begin
        I := Round(FGrids[1].Width - FSamplingStep);
        J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        L14 := FGrids[1].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[1].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[1].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
        glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 - FSamplingStep);
        I := Round(FGrids[1].Width - FSamplingStep);
        J := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
        L14 := FGrids[1].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[1].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[6].Height then N[0] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[1].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[1].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[6].Width then N[2] := (FGrids[1].Sub_0059B8FC(I, J) - FGrids[1].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
        glVertex3f(Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 - FSamplingStep);
        I := FGrids[1].Width;
        J := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        L14 := FGrids[1].Sub_0059B8FC(I, J);
        N := YVector;
        if J > 0 then N[0] := (TerrainData.Sub_0082EDCC(J - 1, TerrainData.Height) - TerrainData.Sub_0082EDCC(J, TerrainData.Height)) + N[0];
        if J < TerrainData.Width then N[0] := (TerrainData.Sub_0082EDCC(J, TerrainData.Height) - TerrainData.Sub_0082EDCC(J + 1, TerrainData.Height)) + N[0];
        N[2] := TerrainData.Sub_0082EDCC(J, TerrainData.Height - 1) - TerrainData.Sub_0082EDCC(J, TerrainData.Height);
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[1].Width, J / FGrids[1].Height);
        if LC + FSamplingStep >= Terrain.FD4 then
          glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2 + L18, L14, (-Terrain.FD8) div 2 + L18)
        else
          glVertex3f(Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD4 div 2, L14, (-Terrain.FD8) div 2 + L18);
      end;
    end;
    glEnd;
  end;
  if FUseDisplayLists and L21 then glEndList;
  if FUseDisplayLists then glCallList(FDisplayLists[2].Handle);
  FFields[1].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[1]));
  Inc(BorderTilesRendered);
  FFields[4].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[4].Sub_004CA154));
  L21 := Sub_00782894(FDisplayLists[6], FDisplayLists[7], FFields[4], FDirty[4]);
  glPopMatrix;
  if FUseDisplayLists and L21 then glNewList(FDisplayLists[7].Handle, GL_COMPILE);
  if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
    glBegin(4);
    for LC := 0 to Terrain.FD8 - 1 do begin
      I := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
      J := Round(FSamplingStep);
      L14 := FGrids[4].Sub_0059B8FC(I, J);
      N := YVector;
      if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[4].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
      if Round(J + FSamplingStep) < FGrids[4].Height then N[0] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
      if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[4].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
      if Round(I + FSamplingStep) < FGrids[4].Width then N[2] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
      glVertex3f(Terrain.FD4 div 2 + FSamplingStep, L14, Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD8 div 2);
      I := LC;
      J := 0;
      L14 := FGrids[4].Sub_0059B8FC(I, J);
      N := YVector;
      N[0] := TerrainData.Sub_0082EDCC(TerrainData.Width - 1, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I);
      if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I)) + N[2];
      if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I + 1))) + N[2];
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
      if LC = 0 then
        glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2 - L18)
      else
        glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2);
      I := LC + 1;
      J := 0;
      L14 := FGrids[4].Sub_0059B8FC(I, J);
      N := YVector;
      N[0] := TerrainData.Sub_0082EDCC(TerrainData.Width - 1, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I);
      if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I)) + N[2];
      if I < TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I + 1))) + N[2];
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
      if LC = Terrain.FD8 - 1 then
        glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2 + 1 + L18)
      else
        glVertex3f(Terrain.FD4 div 2 - L18, L14, LC - Terrain.FD8 div 2 + 1);
      if LC mod Round(FSamplingStep) = 0 then begin
        I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        J := Round(FSamplingStep);
        L14 := FGrids[4].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[4].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[4].Height then N[0] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[4].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[4].Width then N[2] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
        glVertex3f(Terrain.FD4 div 2 + FSamplingStep, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
        I := Round(Trunc(LC / FSamplingStep + 0) * FSamplingStep);
        J := Round(FSamplingStep);
        L14 := FGrids[4].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[4].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[4].Height then N[0] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[4].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[4].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[4].Width then N[2] := (FGrids[4].Sub_0059B8FC(I, J) - FGrids[4].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
        glVertex3f(Terrain.FD4 div 2 + FSamplingStep, L14, Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD8 div 2);
        I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        J := 0;
        L14 := FGrids[4].Sub_0059B8FC(I, J);
        N := YVector;
        N[0] := TerrainData.Sub_0082EDCC(TerrainData.Width - 1, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I);
        if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I)) + N[2];
        if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(TerrainData.Width, TerrainData.Height - (I + 1))) + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[4].Width, J / FGrids[4].Height);
        if LC + FSamplingStep >= Terrain.FD8 then
          glVertex3f(Terrain.FD4 div 2 - L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2 + L18)
        else
          glVertex3f(Terrain.FD4 div 2 - L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
      end;
    end;
    glEnd;
  end;
  if FUseDisplayLists and L21 then glEndList;
  if FUseDisplayLists then glCallList(FDisplayLists[7].Handle);
  FFields[4].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[4]));
  Inc(BorderTilesRendered);
  FFields[3].Material.Sub_004EF810(P1);
    glPushMatrix;
  glMultMatrixf(PGLfloat(FFields[3].Sub_004CA154));
  L21 := Sub_00782894(FDisplayLists[4], FDisplayLists[5], FFields[3], FDirty[3]);
  glPopMatrix;
  if FUseDisplayLists and L21 then glNewList(FDisplayLists[5].Handle, GL_COMPILE);
  if (not FUseDisplayLists) or (FUseDisplayLists and L21) then begin
    glBegin(4);
    for LC := 0 to Terrain.FD8 - 1 do begin
      I := Round(Trunc(LC / FSamplingStep) * FSamplingStep);
      J := Round(FGrids[3].Height - FSamplingStep);
      L14 := FGrids[3].Sub_0059B8FC(I, J);
      N := YVector;
      if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[3].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
      if Round(J + FSamplingStep) < FGrids[3].Height then N[0] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
      if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[3].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
      if Round(I + FSamplingStep) < FGrids[3].Width then N[2] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
      Sub_004A328C(N);
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
      glVertex3f((-Terrain.FD4) div 2 - FSamplingStep, L14, Trunc(LC / FSamplingStep) * FSamplingStep - Terrain.FD8 div 2);
      I := LC + 1;
      J := Round(FGrids[3].Height);
      L14 := FGrids[3].Sub_0059B8FC(I, J);
      N := YVector;
      N[0] := TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(1, TerrainData.Height - I);
      if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - I)) + N[2];
      if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I + 1))) + N[2];
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
      if LC = Terrain.FD8 - 1 then
        glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2 + 1 + L18)
      else
        glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2 + 1);
      I := LC;
      J := Round(FGrids[3].Height);
      L14 := FGrids[3].Sub_0059B8FC(I, J);
      N := YVector;
      N[0] := TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(1, TerrainData.Height - I);
      if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - I)) + N[2];
      if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I + 1))) + N[2];
      glNormal3fv(PGLfloat(@N[0]));
      glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
      if LC = 0 then
        glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2 - L18)
      else
        glVertex3f((-Terrain.FD4) div 2 + L18, L14, LC - Terrain.FD8 div 2);
      if LC mod Round(FSamplingStep) = 0 then begin
        I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        J := Round(FGrids[3].Height - FSamplingStep);
        L14 := FGrids[3].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[3].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[3].Height then N[0] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[3].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[3].Width then N[2] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
        glVertex3f((-Terrain.FD4) div 2 - FSamplingStep, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
        I := Round(Trunc(LC / FSamplingStep + 1) * FSamplingStep);
        J := Round(FGrids[3].Height);
        L14 := FGrids[3].Sub_0059B8FC(I, J);
        N := YVector;
        N[0] := TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(1, TerrainData.Height - I);
        if I > 0 then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I - 1)) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - I)) + N[2];
        if I <= TerrainData.Height then N[2] := (TerrainData.Sub_0082EDCC(0, TerrainData.Height - I) - TerrainData.Sub_0082EDCC(0, TerrainData.Height - (I + 1))) + N[2];
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
        if LC + FSamplingStep >= Terrain.FD8 then
          glVertex3f((-Terrain.FD4) div 2 + L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2 + L18)
        else
          glVertex3f((-Terrain.FD4) div 2 + L18, L14, Trunc(LC / FSamplingStep + 1) * FSamplingStep - Terrain.FD8 div 2);
        I := Round(Trunc(LC / FSamplingStep + 0) * FSamplingStep);
        J := Round(FGrids[3].Height - FSamplingStep);
        L14 := FGrids[3].Sub_0059B8FC(I, J);
        N := YVector;
        if Round(J - FSamplingStep) > 0 then N[0] := (FGrids[3].Sub_0059B8FC(I, Round(J - FSamplingStep)) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[0];
        if Round(J + FSamplingStep) < FGrids[3].Height then N[0] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(I, Round(J + FSamplingStep))) / FSamplingStep + N[0];
        if Round(I - FSamplingStep) > 0 then N[2] := (FGrids[3].Sub_0059B8FC(Round(I - FSamplingStep), J) - FGrids[3].Sub_0059B8FC(I, J)) / FSamplingStep + N[2];
        if Round(I + FSamplingStep) < FGrids[3].Width then N[2] := (FGrids[3].Sub_0059B8FC(I, J) - FGrids[3].Sub_0059B8FC(Round(I + FSamplingStep), J)) / FSamplingStep + N[2];
        Sub_004A328C(N);
        glNormal3fv(PGLfloat(@N[0]));
        glTexCoord2f(1 - I / FGrids[3].Width, J / FGrids[3].Height);
        glVertex3f((-Terrain.FD4) div 2 - FSamplingStep, L14, Trunc(LC / FSamplingStep + 0) * FSamplingStep - Terrain.FD8 div 2);
      end;
    end;
    glEnd;
  end;
  if FUseDisplayLists and L21 then glEndList;
  if FUseDisplayLists then glCallList(FDisplayLists[5].Handle);
  FFields[3].Material.Sub_004EFAFC(P1);
  Inc(BorderTrianglesRendered, TriangleCount(FGrids[3]));
  Inc(BorderTilesRendered);
  TOSWStateCache(P1.GLStates).Sub_0088F0E0(26, B22);
  TOSWStateCache(P1.GLStates).Sub_0088FC48(L28, L2C);
end;

{ 0x78823C .. 0x7889E4: OnGetHeight of the eight height fields. Grid 3 replaces X - XSamplingScale.Min by
  BorderSize / 2 + X, grid 6 replaces Y - YSamplingScale.Min by BorderSize / 2 + Y. }
procedure TXTerrainBorders.SampleGrid(Index: Integer; const X, Y: Single; var Z: Single; var Color: TColorVector;
  var TexPoint: TTexPoint; FixedX, FixedY: Boolean; HalfSpan: Single);
var
  K, J: Integer;
  G: TXTerrainDataLite;
  XO, YO: Single;
begin
  G := FGrids[Index];
  if FixedX then
    XO := HalfSpan + X
  else
    XO := X - HF(Index).XSamplingScale.Min;
  J := Round((1 - XO / G.Height) * G.Height);
  if FixedY then
    YO := HalfSpan + Y
  else
    YO := Y - HF(Index).YSamplingScale.Min;
  K := Round(YO * G.Width / G.Width);
  Z := G.Sub_0059B8FC(K, J);
  TexPoint.S := 1 - K / G.Width;
  TexPoint.T := J / G.Height;
  if TileColorMode = 0 then
    Color := ClrWhite
  else
    PXTerrainDataLiteVector(@Color)^ := G.Sub_0059B808(K, J);
end;

procedure TXTerrainBorders.Sample0(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(0, X, Y, Z, Color, TexPoint, False, False, 0);
end;

procedure TXTerrainBorders.Sample1(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(1, X, Y, Z, Color, TexPoint, False, False, 0);
end;

procedure TXTerrainBorders.Sample2(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(2, X, Y, Z, Color, TexPoint, False, False, 0);
end;

procedure TXTerrainBorders.Sample3(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(3, X, Y, Z, Color, TexPoint, True, False, FBorderSize / 2);
end;

procedure TXTerrainBorders.Sample4(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(4, X, Y, Z, Color, TexPoint, False, False, 0);
end;

procedure TXTerrainBorders.Sample5(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(5, X, Y, Z, Color, TexPoint, False, False, 0);
end;

procedure TXTerrainBorders.Sample6(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(6, X, Y, Z, Color, TexPoint, False, True, FBorderSize / 2);
end;

procedure TXTerrainBorders.Sample7(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint);
begin
  SampleGrid(7, X, Y, Z, Color, TexPoint, False, False, 0);
end;

{ 0x788AFC .. 0x788CBC: OnChange of the grids; Kind 0 = height (edges must be joined again), 1 = tile. }
procedure TXTerrainBorders.GridChanged(Index: Integer; Kind: Byte);
begin
  if (FDirty[Index] and (1 shl Kind)) = 0 then
    FDirty[Index] := FDirty[Index] or (1 shl Kind);
  if Kind = 0 then
    FEdgesReady := False;
end;

procedure TXTerrainBorders.Changed0(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(0, Ord(TileChanged));
end;

procedure TXTerrainBorders.Changed1(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(1, Ord(TileChanged));
end;

procedure TXTerrainBorders.Changed2(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(2, Ord(TileChanged));
end;

procedure TXTerrainBorders.Changed3(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(3, Ord(TileChanged));
end;

procedure TXTerrainBorders.Changed4(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(4, Ord(TileChanged));
end;

procedure TXTerrainBorders.Changed5(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(5, Ord(TileChanged));
end;

procedure TXTerrainBorders.Changed6(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(6, Ord(TileChanged));
end;

procedure TXTerrainBorders.Changed7(Sender: TObject; X, Y: Integer; TileChanged: Boolean);
begin
  GridChanged(7, Ord(TileChanged));
end;

{ 0x788CFC .. 0x789140: texture upload event of field I: an empty 512x512 RGB image, then the frame buffer I is
  (re)attached to it. }
procedure TXTerrainBorders.UploadTileTexture(Index: Integer; Sender: TObject; Target: Cardinal);
var
  FBO: TOSWFBOHandle;
  Tex: TOSWTexture;
begin
  if Sender = FFields[Index].Material.Texture then
  begin
    FBO := FFramebuffers[Index];
    Tex := TOSWTexture(Sender);
    glTexImage2D(Target, 0, Tex.Sub_004ED28C, 512, 512, 0, GL_RGB, GL_UNSIGNED_BYTE, nil);
    if GL_EXT_framebuffer_object then
    begin
      if Tex.Sub_004ED284 then
        glGenerateMipmapEXT(Target);
      FBO.DestroyHandle;
      FBO.Sub_004C18C0(Target, Tex.Sub_004ED14C, 512, 512, FBO.DepthBuffer, False);
    end;
  end;
end;

procedure TXTerrainBorders.LoadTexture0(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(0, Sender, Target);
end;

procedure TXTerrainBorders.LoadTexture1(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(1, Sender, Target);
end;

procedure TXTerrainBorders.LoadTexture2(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(2, Sender, Target);
end;

procedure TXTerrainBorders.LoadTexture3(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(3, Sender, Target);
end;

procedure TXTerrainBorders.LoadTexture4(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(4, Sender, Target);
end;

procedure TXTerrainBorders.LoadTexture5(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(5, Sender, Target);
end;

procedure TXTerrainBorders.LoadTexture6(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(6, Sender, Target);
end;

procedure TXTerrainBorders.LoadTexture7(Sender: TObject; Target: Cardinal);
begin
  UploadTileTexture(7, Sender, Target);
end;

{ 0x7891DC }
function TXTerrainBorders.TileColorMode: Byte;
begin
  if FTerrain <> nil then
  begin
    Result := Byte(TXTerrain(FTerrain).FCC.ColorMode);
    Exit;
  end;
  Result := 0;
end;

{ 0x7891F8 }
function TXTerrainBorders.TriangleCount(P: TXTerrainDataLite): Integer;
begin
  Result := Round((P.Width * 4 * P.Height) / (FSamplingStep * FSamplingStep));
end;

{ 0x789224 }
function TXTerrainBorders.GridRadius(P: TXTerrainDataLite): Single;
begin
  Result := Sqrt(Sqr(P.Width / 2) + Sqr(P.Height / 2));
end;

{ 0x789260 }
procedure TXTerrainBorders.LoadFromStream(Stream: TStream; Legacy: Boolean);
var
  I: Integer;
begin
  Stream.Read(FBorderSize, 4);
  Stream.Read(FSamplingStep, 4);
  SetBorder(FBorderSize, FSamplingStep);
  for I := 0 to 7 do
    FGrids[I].Sub_0059C17C(Stream, Legacy);
  FEnabled := True;
  Visible := True;
end;

{ 0x789330 }
procedure TXTerrainBorders.SaveToStream(Stream: TStream);
var
  I: Integer;
begin
  Stream.Write(FBorderSize, 4);
  Stream.Write(FSamplingStep, 4);
  for I := 0 to 7 do
    FGrids[I].Sub_0059C32C(Stream);
end;

{ 0x7893C8 }
procedure TXTerrainBorders.FlattenGrids;
var
  I: Integer;
begin
  for I := 0 to 7 do
    FlattenGrid(FGrids[I]);
end;

{ 0x789438: every sample is moved onto the plane of the sampling-step triangle that contains it. }
procedure TXTerrainBorders.FlattenGrid(P1: TXTerrainDataLite);
var
  I, J, A, B, X0, Y0: Integer;
  H: Single;
  V0, V1, V2: TAffineVector;
  Pl: THmgPlane;
begin
  for I := 0 to P1.Width - 1 do
    for J := 0 to P1.Height - 1 do
    begin
      X0 := I - I mod Round(FSamplingStep);
      Y0 := J - J mod Round(FSamplingStep);
      A := X0 + Round(FSamplingStep);
      B := Y0 + Round(FSamplingStep);
      V0 := AffineVectorMake(A, P1.Sub_0059B8FC(A, B), B);
      V1 := AffineVectorMake(X0, P1.Sub_0059B8FC(X0, Y0), Y0);
      if Round(FSamplingStep) + (I - X0) - (J - Y0) > FSamplingStep then
        V2 := AffineVectorMake(A, P1.Sub_0059B8FC(A, Y0), Y0)
      else
        V2 := AffineVectorMake(X0, P1.Sub_0059B8FC(X0, B), B);
      Pl := Sub_004A5784(V0, V1, V2);
      H := -(I * Pl[0] + J * Pl[2] + Pl[3]) / Pl[1];
      P1.Sub_0059B934(I, J, H);
    end;
end;

{ 0x789650 }
procedure TXTerrainBorders.InvalidateAll;
begin
  Changed0(FGrids[0], 0, 0, True);
  Changed1(FGrids[1], 0, 0, True);
  Changed2(FGrids[2], 0, 0, True);
  Changed3(FGrids[3], 0, 0, True);
  Changed4(FGrids[4], 0, 0, True);
  Changed5(FGrids[5], 0, 0, True);
  Changed6(FGrids[6], 0, 0, True);
  Changed7(FGrids[7], 0, 0, True);
end;


{ ---- Sub_<VA> aliases ---- }
procedure TXTerrainBorders.Sub_007790BC(Value: Single);
begin
  SetStep(Value);
end;

procedure TXTerrainBorders.Sub_007790E4(Value: Boolean);
begin
  SetEnabled(Value);
end;

procedure TXTerrainBorders.Sub_00779344(Value, NewStep: Single);
begin
  SetBorder(Value, NewStep);
end;

procedure TXTerrainBorders.Sub_00779370(Value: Byte);
begin
  FillNeighbors(Value);
end;

procedure TXTerrainBorders.Sub_00779C48(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);
begin
  RaiseHeight(X, Y, RoundShape, Radius, Delta);
end;

procedure TXTerrainBorders.Sub_00779ED0(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);
begin
  LowerHeight(X, Y, RoundShape, Radius, Delta);
end;

procedure TXTerrainBorders.Sub_0077A158(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Reproduce: Boolean);
begin
  Plateau(X, Y, RoundShape, Radius, Reproduce);
end;

procedure TXTerrainBorders.Sub_0077A3E8(X, Y: Integer; RoundShape: Boolean; Radius: Byte);
begin
  Smooth(X, Y, RoundShape, Radius);
end;

procedure TXTerrainBorders.Sub_0077A658(X, Y: Integer; RoundShape: Boolean; Radius: Byte; Delta: Single);
begin
  RandomHeight(X, Y, RoundShape, Radius, Delta);
end;

procedure TXTerrainBorders.Sub_0077A8E0;
begin
  RebuildNeighbors;
end;

procedure TXTerrainBorders.Sub_0077A8F4;
begin
  ResizeNeighbors;
end;

procedure TXTerrainBorders.Sub_0077AA2C;
begin
  UpdateFieldGeometry;
end;

procedure TXTerrainBorders.Sub_0077B6E4;
begin
  RebuildMesh;
end;

procedure TXTerrainBorders.Sub_00789260(Stream: TStream; Legacy: Boolean);
begin
  LoadFromStream(Stream, Legacy);
end;

procedure TXTerrainBorders.Sub_00789330(Stream: TStream);
begin
  SaveToStream(Stream);
end;

procedure TXTerrainBorders.Sub_007893C8;
begin
  FlattenGrids;
end;

procedure TXTerrainBorders.Sub_00789650;
begin
  InvalidateAll;
end;

function TXTerrainBorders.Sub_007891DC: Byte;
begin
  Result := TileColorMode;
end;

procedure Sub_007783FC(Mat: TOSWMaterial);
begin
  PrepareMaterial(Mat);
end;

procedure Sub_0077B3F0(A, B: TXTerrainDataLite);
begin
  JoinHorizontal(A, B);
end;

procedure Sub_0077B568(A, B: TXTerrainDataLite);
begin
  JoinVertical(A, B);
end;

{ Initialization 0x789720 / finalization 0x7896F0: only the compiler's unit init counter. }

end.
