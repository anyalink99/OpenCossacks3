unit XHeightField;
{$I oc3.inc}

{ The height field scene object of the native unit XHeightField (RTTI/IDR unit name) and its build helpers:
  TXHeightFieldCacheInfo (VMT 0x81243C, size 0x1CC), TXHeightFieldFaceGroup (0x8124C4, 0x10), TXHeightFieldSector
  (0x812528, 0x30) and TXHeightField (0x8126AC, parent OSWScene.TOSWBaseSceneObject, size 0x1A4).
  Ported from this repository's decomp/ recovery (carrier bodies of decomp/recovered) and the disassembly of
  decomp/game-g/cossacks.exe. Field comments give the native 32-bit offsets.

  Virtual slots of TXHeightField (VMT offset: own implementation / introducing implementation):
    $2C Create 0x8127E0                 $30 progress     0x817A50 / OSWMisc 0x890850
    $48 0x81868C / OSWScene 0x4C99EC (Blended)    $90 build list   0x8139A0 / OSWScene 0x4C9A0C
    $98 render 0x8179C4 / OSWScene 0x4CBF58
  Overrides take the name of the introducing method (Sub_<VA of the introducer>). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWPersistentClasses, OSWMisc, OSWScene, OSWContext, OSWTexture,
  XTerrainData, XTile, XSeason, XCover, XShadowMap;

type
  TTexPoint = record
    S, T: Single;
  end;

  TTexPointQuad = array[0..3] of TTexPoint;

  { vertex bucket entry of the cache info (44 bytes native) }
  TMultMaterialVertexData = record
    Position: TVector;
    Color: TVector;
    Normal: TAffineVector;
  end;
  TMultMaterialVertexDataArray = array of TMultMaterialVertexData;

  TMultMaterialQuadData = record
    Indices: array[0..3] of Integer;
    TexPoints: TTexPointQuad;
    TexPoints2: TTexPointQuad;
  end;
  TMultMaterialQuadDataArray = array of TMultMaterialQuadData;

  { per-material quad bucket (16 bytes native, Quads at +8) }
  TMultMaterialGroupData = record
    Material: Integer;
    Flag: Boolean;
    Quads: TMultMaterialQuadDataArray;
    Count: Integer;
  end;
  TMultMaterialGroupDataArray = array of TMultMaterialGroupData;

  { cache cell (48 bytes native): position, colour, texture point, normal }
  TCacheCell = record
    Position: TAffineVector;                      { 00 }
    Color: TVector;                               { 0C }
    TexPoint: TTexPoint;                          { 1C }
    Normal: TAffineVector;                        { 24 }
  end;
  TCacheCellsLine = array of TCacheCell;

  { face description (72 bytes native: Material 0, Flag 4, TexPoints 5, TexPoints2 $25) }
  TFaceDescription = record
    Material: Integer;
    Flag: Boolean;
    TexPoints: TTexPointQuad;
    TexPoints2: TTexPointQuad;
  end;
  TFaceDescriptions = array[0..4] of TFaceDescription;

  TFaceQueryEvent = procedure(var Faces: TFaceDescriptions; var Count: Byte; X, Y: Single) of object;
  TGetHeightEvent = procedure(const X, Y: Single; var Z: Single; var Color: TVector;
    var TexPoint: TTexPoint) of object;
  TGetHeight2Event = procedure(Sender: TObject; const X, Y: Single; var Z: Single; var Color: TVector;
    var TexPoint: TTexPoint) of object;
  TCellChangedEvent = procedure(X, Y: Single) of object;

  THeightFieldColorMode = (hfcmNone, hfcmEmission, hfcmAmbient, hfcmDiffuse, hfcmAmbientAndDiffuse);
  THeightFieldOption = (hfoTextureCoordinates, hfoTwoSided);
  THeightFieldOptions = set of THeightFieldOption;
  { debug grids drawn by the render routine 0x814EF8 (element names descriptive) }
  THeightFieldGrid = (hgNone, hgStep, hgCells4, hgCells2, hgCells1, hgOverlay);
  THeightFieldGrids = set of THeightFieldGrid;
  TCacheFlag = (cfSectors, cfCoordinates);
  TCacheFlags = set of TCacheFlag;

  TFrustumQuad = array[0..3] of TAffineVector;

  TXHeightField = class;
  TXHeightFieldSector = class;

  TXHeightFieldCacheInfo = class(TObject)
  private
    FCells: array of TCacheCellsLine;             { 04 }
    FLineLength: Integer;                         { 08 }
    FColumn: Integer;                             { 0C }
    FRow: Integer;                                { 10 }
    FMinX: Single;                                { 14 }
    FMinY: Single;                                { 18 }
    FMaxX: Single;                                { 1C }
    FMaxY: Single;                                { 20 }
    FStepX: Single;                               { 24 }
    FStepY: Single;                               { 28 }
    FInvStepX: Single;                            { 2C }
    FInvStepY: Single;                            { 30 }
    FGroupLists: TPersistentObjectList;           { 34 per-material face group lists }
    FSectorList: TPersistentObjectList;           { 38 sectors of the current frame }
    FReserved3C: Integer;                         { 3C layout-only }
    FOnFaceQuery: TFaceQueryEvent;                { 40 }
    FOnGetHeight: TGetHeightEvent;                { 48 }
    FFaces: TFaceDescriptions;                    { 50 }
    FVertices: TMultMaterialVertexDataArray;      { 1B8 }
    FVertexCount: Integer;                        { 1BC }
    FGroups: TMultMaterialGroupDataArray;         { 1C0 }
    FGroupCount: Integer;                         { 1C4 }
    FOwner: TXHeightField;                        { 1C8 }
  public
    constructor Create(AOwner: TXHeightField);
    destructor Destroy; override;
    procedure Sub_0081AA3C(const Value: TMultMaterialQuadData; Material: Integer; Flag: Boolean);
    procedure Sub_0081AB9C(const Value: TCacheCell);
    procedure Sub_0081AC54(var Count: Byte; X, Y: Single);
    function Sub_0081AC70(Index: Integer): Boolean;
    procedure Sub_0081AC98(Size: Integer; StepX, StepY: Single);
    procedure Sub_0081ADF8(Size: Integer; StepX, StepY: Single);
    procedure Sub_0081AE94(Column: Integer; MinX, MaxX: Single);
    procedure Sub_0081AEAC(Row: Integer; MinY, MaxY: Single);
    function Sub_0081AF84(Index: Integer): TCacheCellsLine;
  end;

  TXHeightFieldFaceGroup = class(TObject)
  private
    FMaterial: Integer;                           { 04 }
    FListHandle: TOSWListHandle;                  { 08 }
    FSector: TXHeightFieldSector;                 { 0C }
  public
    constructor Create;
    destructor Destroy; override;
    function Sub_0081A8E4: Cardinal;
  end;

  TXHeightFieldSector = class(TObject)
  private
    FMinX: Single;                                { 04 }
    FMinY: Single;                                { 08 }
    FMaxX: Single;                                { 0C }
    FMaxY: Single;                                { 10 }
    FColumns: Integer;                            { 14 }
    FRows: Integer;                               { 18 }
    FGroups: TPersistentObjectList;               { 1C }
    FListHandle: TOSWListHandle;                  { 20 }
    FDirty: Boolean;                              { 24 }
    FTriangles: Integer;                          { 28 }
    FVertexCount: Integer;                        { 2C }
  public
    constructor Create;
    destructor Destroy; override;
    function Sub_008187E4: TXHeightFieldFaceGroup;
    function Sub_00818808(Index: Integer): TXHeightFieldFaceGroup;
    function Sub_0081881C: Integer;
    procedure Sub_00818824(Count: Integer; const Current, Previous: TCacheCellsLine;
      Info: TXHeightFieldCacheInfo);
    procedure Sub_00818920(Info: TXHeightFieldCacheInfo; DrawLowDetail: Boolean);
    procedure Sub_00819E58(Info: TXHeightFieldCacheInfo);
    function Sub_0081A85C: Cardinal;
  end;

  TXHeightField = class(TOSWBaseSceneObject)
  private
  public { f2: read/written directly by XMiniMap (native field access) }
    FData: TXTerrainData;                         { A0 }
  public { t5c: FLinkA8 (the TXMap) written by XProject }
    FTerrainSet: TXTerrainSet;                    { A4 }
    FLinkA8: TObject;                             { A8 object holding a TXSeasonSet at +$18 (class unidentified) }
    FMaterialLibrary: TOSWMaterialLibrary;        { AC }
    FOnFaceQuery: TFaceQueryEvent;                { B0 }
    FOnGetHeight: TGetHeightEvent;                { B8 }
    FOnGetHeight2: TGetHeight2Event;              { C0 }
    FHasFaceQuery: Boolean;                       { C8 }
    FDrawMode: Byte;                              { C9 0 textured, 1 lines, 2 hidden }
    FGrids: THeightFieldGrids;                    { CA }
  public { f2: read/written directly by XMiniMap (native field access) }
    FViewQuad: TFrustumQuad;                      { CC }
  public { t5c: FColumns/FRows read by XProject }
    FViewQuad2: TFrustumQuad;                     { FC }
    FCacheInfo: TXHeightFieldCacheInfo;           { 12C }
    FSectors: array of array of TXHeightFieldSector; { 130 }
    FColumns: Integer;                            { 134 }
    FRows: Integer;                               { 138 }
    FStep: Integer;                               { 13C }
    FCornerHeights: array of array of SmallInt;   { 140 }
    FCornerMarks: array of array of ShortInt;     { 144 }
    FCacheFlags: TCacheFlags;                     { 148 }
    FOptions: THeightFieldOptions;                { 149 }
    FTriangleCount: Integer;                      { 14C }
  public { f2: read/written directly by XMiniMap (native field access) }
    FColorMode: THeightFieldColorMode;            { 150 }
  public { t5c: cover flags read/written by XProject options }
    FScaleX: Single;                              { 154 }
    FScaleY: Single;                              { 158 }
    FFlag15C: Boolean;                            { 15C normal sign of the sector builders }
    FOnCellChanged: TCellChangedEvent;            { 160 }
    FLowDetail: Boolean;                          { 168 }
    FCacheDirty: Boolean;                         { 169 }
    FMaterial: TOSWMaterial;                      { 16C }
    FFBOHandle: TOSWFBOHandle;                    { 170 }
    FFBOEnabled: Boolean;                         { 174 }
    FShadowMap: TXShadowMap;                      { 178 }
    FCoverManager: TXCoverManager;                { 17C }
    FFlag180: Boolean;                            { 180 }
    FFlag181: Boolean;                            { 181 }
    FFlag182: Boolean;                            { 182 layout-only }
    FFlag183: Boolean;                            { 183 }
    FFlag184: Boolean;                            { 184 }
    FSingle188: Single;                           { 188 }
    FBoundsMin: TAffineVector;                    { 18C }
    FBoundsMax: TAffineVector;                    { 198 }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    function Sub_004C99EC: Boolean; override;
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    { non-virtual }
    procedure Sub_008127B8;
    procedure Sub_008127D8;
    procedure Sub_00812AE0(Value: TFaceQueryEvent);
    procedure Sub_00812E34(var Faces: TFaceDescriptions; var Count: Byte; X, Y: Single);
    procedure Sub_008133C8(Value: TOSWMaterialLibrary);
    function Sub_0081348C(X, Y: Integer): Boolean;
    function Sub_0081364C: Boolean;
    function Sub_0081366C: Boolean;
    procedure Sub_00813688;
    procedure Sub_008136B4;
    procedure Sub_008136E0(Sender: TObject; Target: Cardinal);
    procedure Sub_008137A4;
    procedure Sub_00813AC8(var rci: TRenderContextInfo);
    procedure Sub_00813FF0(var rci: TRenderContextInfo);
    procedure Sub_00814EF8(var rci: TRenderContextInfo);
    function Sub_00815868(X, Z: Single): TXTileBlock;
    procedure Sub_00815A78(var rci: TRenderContextInfo; const Min, Max: TAffineVector);
    procedure Sub_00816258(var rci: TRenderContextInfo; const Min, Max: TAffineVector);
    procedure Sub_00816F70(var rci: TRenderContextInfo; const Min, Max: TAffineVector);
    procedure Sub_008177F0(I, J: Integer);
    procedure Sub_00817A64(const X, Y: Single; var Z: Single; var Color: TVector; var TexPoint: TTexPoint);
    function Sub_00817C30(X, Z: Single): Single;
    procedure Sub_00817DBC(Value: TXTerrainSet);
    procedure Sub_00817DF4(Value: TXTerrainData);
    procedure Sub_00817E2C(X, Y: Integer);
    procedure Sub_00817F70;
    procedure Sub_0081805C;
    function Sub_008181F4(Index: Integer): Single;
    function Sub_00818238(Index: Integer): Single;
    function Sub_0081827C(X: Single): Integer;
    function Sub_008182CC(Y: Single): Integer;
    procedure Sub_0081831C(const Color: TVector; const TexPoint: TTexPoint; X, Y, Z: Single;
      const Normal: TAffineVector);
    procedure Sub_00818428(const Color: TVector; const TexPoint: TTexPoint; X, Y, Z: Single;
      const TexPoint2: TTexPoint; const Normal: TAffineVector);
    procedure Sub_008184D8(Sender: TObject; X, Y: Integer);
    procedure Sub_0081854C(Sender: TObject);
    procedure Sub_00818554(const X, Y: Single; var Z: Single; var Color: TVector; var TexPoint: TTexPoint);
    procedure Sub_008185C0(const X, Y: Single; var Z: Single; var Color: TVector; var TexPoint: TTexPoint);
    procedure Sub_008185E8;
    procedure Sub_008185F0;
    procedure Sub_00818690(Value: THeightFieldColorMode);
    procedure Sub_008186E4(Value: TGetHeightEvent);
    function Sub_00818708: Boolean;
    function Sub_0081872C: TXSeasonSet;
    property Data: TXTerrainData read FData write Sub_00817DF4;
    property TerrainSet: TXTerrainSet read FTerrainSet write Sub_00817DBC;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write Sub_008133C8;
    property OnFaceQuery: TFaceQueryEvent read FOnFaceQuery write Sub_00812AE0;
    property OnGetHeight: TGetHeightEvent read FOnGetHeight write Sub_008186E4;
    property OnGetHeight2: TGetHeight2Event read FOnGetHeight2 write FOnGetHeight2;
    property OnCellChanged: TCellChangedEvent read FOnCellChanged write FOnCellChanged;
    property ColorMode: THeightFieldColorMode read FColorMode write Sub_00818690;
    property Options: THeightFieldOptions read FOptions write FOptions;
    property Grids: THeightFieldGrids read FGrids write FGrids;
    property DrawMode: Byte read FDrawMode write FDrawMode;
    property Step: Integer read FStep write FStep;
    property TriangleCount: Integer read FTriangleCount;
    property ShadowMap: TXShadowMap read FShadowMap write FShadowMap;
    property CoverManager: TXCoverManager read FCoverManager write FCoverManager;
    property ViewQuad: TFrustumQuad read FViewQuad write FViewQuad;
    property ViewQuad2: TFrustumQuad read FViewQuad2 write FViewQuad2;
    property LowDetail: Boolean read FLowDetail write FLowDetail;             { 168 }
    property CacheDirty: Boolean read FCacheDirty write FCacheDirty;          { 169 }
    property Material: TOSWMaterial read FMaterial;                           { 16C }
    property Flag180: Boolean read FFlag180 write FFlag180;                   { 180 CoverEnabled (project option) }
    property Flag181: Boolean read FFlag181 write FFlag181;                   { 181 CoverPPLEnabled, read by XShadowMap }
    property Flag184: Boolean read FFlag184 write FFlag184;                   { 184 SelfShadowingTerrain (project option) }
    property FBOHandle: TOSWFBOHandle read FFBOHandle;                        { 170 }
  end;

{ pure parts of the ground cover sample placement (nested routines 0x815BA0 / 0x8168A4) }
function CoverSampleSeed(X, Z: Single): Single;
procedure CoverSimpleJitter(I, J, M: Integer; out SX, SZ: Single);
function CoverBilinear(H00, H10, H11, H01, FX, FZ: Single): Single;
function CoverPickMesh(Obj: TXCoverObj; R: Single): Integer;
function CoverTriangleUp(X, Z: Single; H10, H01, H11, H00: Single): TAffineVector;
{ the vertex normal of the overlay grid (nested routine 0x814770): Z the height of the vertex, HL / HR / HD / HU
  the heights one step left / right / down / up, BL..BU True when that side is closed by cliffs }
function OverlayNormal(Z, HL, HR, HD, HU: Single; BL, BR, BD, BU: Boolean; Sign: Integer): TAffineVector;

implementation

uses
  Math, OSWOpenGL, OSWXOpenGL, OSWGeometry, OSWState, XLightShader, XViewFrustum, XTerrain, XTerrainBorders, XMath, XMap,
  XBaseActor;

const
  { 0x8FA690: glColorMaterial modes by colour mode }
  cColorMaterialModes: array[THeightFieldColorMode] of Cardinal = ($1602, $1600, $1200, $1201, $1602);
  { 0x8FA714 }
  cEpsilon: Single = 1E-10;
  { OSWGeometry / OSWTexture constants the native code reads (values copied from the executable) }
  cZHmgVector: TVector = (0, 0, 1, 1);           { 0x8F4A80 }
  cZVector: TAffineVector = (0, 0, 1);           { 0x8F4A80 read as an affine vector }
  cXYZHmgVector: TVector = (1, 1, 1, 1);         { 0x8F4AF4 }
  cColorBlack: TVector = (0, 0, 0, 1);           { 0x8F58CC }
  cColorGray80: TVector = (0.8, 0.8, 0.8, 1);    { 0x8F58FC }
  cColorWhite: TVector = (1, 1, 1, 1);           { 0x8F590C }
  cColorPurple: TVector = (0.419608, 0.137255, 0.556863, 1); { 0x8F592C }
  cColorRed: TVector = (1, 0, 0, 1);             { 0x8F595C }
  cColorYellow: TVector = (1, 1, 0, 1);          { 0x8F597C }

{ Small OSWGeometry routines (the native code runs them with the control word $1F3F, i.e. truncating) }

{ 0x4A6A5C: fistp under the current control word }
function GeomRound(X: Single): Integer; inline;
begin
  Result := Round(X);
end;

{ 0x4A698C: Trunc }
function GeomTrunc(X: Single): Integer; inline;
begin
  Result := Trunc(X);
end;

{ 0x4A6AA0: Floor }
function GeomFloor(X: Single): Integer;
var
  F: Extended;
begin
  Result := Trunc(X);
  F := X - Result;
  if F < 0 then
    Dec(Result);
end;

{ 0x4A69D8 (Extended) / 0x4A69FC (Single): Frac }
function GeomFrac(X: Extended): Extended; inline;
begin
  Result := X - Int(X);
end;

{ 0x4A2144: affine vector make }
function GeomAffineVectorMake(X, Y, Z: Single): TAffineVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
end;

{ 0x4A2224: point make (W = 1) }
function GeomPointMake(X, Y, Z: Single): TVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := 1;
end;

{ 0x4A225C: vector set }
procedure GeomSetVector(var V: TVector; X, Y, Z, W: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
  V[3] := W;
end;

{ 0x4A3930: distance of two points (x87, Extended intermediate) }
function GeomVectorDistance(const A, B: TVector): Single;
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]));
end;

{ 0x4A323C: X * X + Y * Y }
function GeomNorm2(X, Y: Single): Single;
var
  E: Extended;
begin
  E := X * X;
  Result := Y * Y + E;
end;

{ 0x814770: the vertex normal of the overlay grid }
function OverlayNormal(Z, HL, HR, HD, HU: Single; BL, BR, BD, BU: Boolean; Sign: Integer): TAffineVector;
var
  NX, NY: Integer;
  SX, SY: Single;
begin
  NX := 0;
  NY := 0;
  SX := 0;
  SY := 0;
  if not BL then
  begin
    SX := (HL - Z) * 1;
    Inc(NX);
  end;
  if not BR then
  begin
    SX := (Z - HR) * 1 + SX;
    Inc(NX);
  end;
  if not BD then
  begin
    SY := (HD - Z) * 1;
    Inc(NY);
  end;
  if not BU then
  begin
    SY := (Z - HU) * 1 + SY;
    Inc(NY);
  end;
  if (NX > 0) and (NY > 0) then
    Result := OSWGeometry.Sub_004A3308(GeomAffineVectorMake(SX / NX, SY / NY, Sign))
  else
    Result := cZVector;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXHeightField                                                                                                     }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x8127B8: installs the default face query when no material library is set }
procedure TXHeightField.Sub_008127B8;
begin
  if FMaterialLibrary <> nil then Exit;
  FMaterialLibrary := nil;
  Sub_00812AE0(Sub_00812E34);
end;

{ 0x8127D8 }
procedure TXHeightField.Sub_008127D8;
begin
  FHasFaceQuery := False;
end;

{ 0x8127E0 }
constructor TXHeightField.Create(AOwner: TComponent);
var
  M: TOSWMaterial;
begin
  inherited Create(AOwner);
  VisibilityCulling := vcNone;
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  Sub_008127B8;
  FData := nil;
  FTerrainSet := nil;
  FLinkA8 := nil;
  FCacheFlags := [];
  FOptions := [hfoTextureCoordinates];
  FDrawMode := 0;
  FGrids := [hgNone];
  FScaleX := 1;
  FScaleY := 1;
  Direction.Sub_00890CD0(GeomPointMake(0, 1, 0));
  Position.Sub_00890CD0(GeomPointMake(0, 0, 0));
  Sub_008186E4(Sub_00817A64);
  FTriangleCount := 0;
  FSectors := nil;
  FColumns := 0;
  FRows := 0;
  FCornerHeights := nil;
  FCornerMarks := nil;
  FStep := 16;
  FFlag15C := True;
  FOnCellChanged := nil;
  FCacheInfo := TXHeightFieldCacheInfo.Create(Self);
  FLowDetail := True;
  FCacheDirty := True;
  FFBOEnabled := True;
  FFBOHandle := TOSWFBOHandle.Create;
  M := TOSWMaterial.Create(nil);
  FMaterial := M;
  M.RegUserEnabled := False;
  M.NotifyTexEnabled := False;
  M.Texture.TextureFormat := tfRGB;
  FMaterial.BlendingMode := bmOpaque;
  FMaterial.Texture.ImageClassName := 'TOSWBlankImage';
  TOSWBlankImage(FMaterial.Texture.Image).Width := 1024;
  TOSWBlankImage(FMaterial.Texture.Image).Height := 1024;
  Sub_008137A4;
  FShadowMap := nil;
  FCoverManager := nil;
  FFlag180 := False;
  FFlag181 := False;
  FFlag183 := False;
  FFlag184 := False;
  FSingle188 := -0.7;
end;

{ 0x812A54 }
destructor TXHeightField.Destroy;
begin
  Sub_008127D8;
  Sub_008185F0;
  FSectors := nil;
  FCornerHeights := nil;
  FCornerMarks := nil;
  FCacheInfo.Free;
  FMaterial.Destroy;
  FFBOHandle.Destroy;
  inherited Destroy;
end;

{ 0x812AE0 }
procedure TXHeightField.Sub_00812AE0(Value: TFaceQueryEvent);
begin
  FHasFaceQuery := False;
  FOnFaceQuery := Value;
  if Assigned(FOnFaceQuery) then
    FHasFaceQuery := True;
end;

{ 0x812E34: the default face query: the tile layers of the terrain cell under (X, Y). The nested routines 0x812B4C
  / 0x812CCC (with their corner index helpers 0x812B14 / 0x812C94) fill a face description's texture points. }
procedure TXHeightField.Sub_00812E34(var Faces: TFaceDescriptions; var Count: Byte; X, Y: Single);
var
  AlphaOffsetX, AlphaOffsetY: Single;
  Layers: Integer;
  K, L, LayerIndex, Mask: Integer;
  Types: array[0..3] of Byte;
  B, FaceIndex: Byte;
  Found: Boolean;
  Tile: XTerrainData.TTile;
  HCell: XTerrainData.TCell;
  Block: TXTileBlock;
  Variant, CX, CY: Integer;
  S, T: Integer;

  { 0x812B14: corner index of a texture point }
  function Corner0(Index, Rotation: Byte; Mirror: Boolean): Byte;
  begin
    if not Mirror then
      Result := (Index + Rotation) and 3
    else
      Result := 3 - ((Index + Rotation) and 3);
  end;

  { 0x812B4C: the first texture layer }
  procedure SetLayer(Face, Material: Byte; Width, Height, Size: Integer; S0, T0: Single; Rotation: Byte;
    FlipV, Mirror: Boolean; Flag: Byte);
  var
    P: ^TTexPoint;
  begin
    Faces[Face].Material := Material;
    Faces[Face].Flag := Boolean(Flag);
    P := @Faces[Face].TexPoints[Corner0(0, Rotation, Mirror)];
    P^.S := S0 / Width;
    P^.T := T0 / Height;
    if FlipV then P^.T := 1.0 - P^.T;
    P := @Faces[Face].TexPoints[Corner0(1, Rotation, Mirror)];
    P^.S := (Size + S0) / Width;
    P^.T := T0 / Height;
    if FlipV then P^.T := 1.0 - P^.T;
    P := @Faces[Face].TexPoints[Corner0(2, Rotation, Mirror)];
    P^.S := (Size + S0) / Width;
    P^.T := (Size + T0) / Height;
    if FlipV then P^.T := 1.0 - P^.T;
    P := @Faces[Face].TexPoints[Corner0(3, Rotation, Mirror)];
    P^.S := S0 / Width;
    P^.T := (Size + T0) / Height;
    if FlipV then P^.T := 1.0 - P^.T;
  end;

  { 0x812CCC: the second (alpha) texture layer, shifted by the tile block's alpha offsets }
  procedure SetAlphaLayer(Face, Material: Byte; Width, Height, Size: Integer; S0, T0: Single; Rotation: Byte;
    FlipV, Mirror: Boolean; Flag: Byte);
  var
    P: ^TTexPoint;
  begin
    P := @Faces[Face].TexPoints2[Corner0(0, Rotation, Mirror)];
    P^.S := S0 / Width + AlphaOffsetX;
    P^.T := T0 / Height + AlphaOffsetY;
    if FlipV then P^.T := 1.0 - P^.T;
    P := @Faces[Face].TexPoints2[Corner0(1, Rotation, Mirror)];
    P^.S := (Size + S0) / Width - AlphaOffsetX;
    P^.T := T0 / Height + AlphaOffsetY;
    if FlipV then P^.T := 1.0 - P^.T;
    P := @Faces[Face].TexPoints2[Corner0(2, Rotation, Mirror)];
    P^.S := (Size + S0) / Width - AlphaOffsetX;
    P^.T := (Size + T0) / Height - AlphaOffsetY;
    if FlipV then P^.T := 1.0 - P^.T;
    P := @Faces[Face].TexPoints2[Corner0(3, Rotation, Mirror)];
    P^.S := S0 / Width + AlphaOffsetX;
    P^.T := (Size + T0) / Height - AlphaOffsetY;
    if FlipV then P^.T := 1.0 - P^.T;
  end;

begin
  Count := 0;
  if (FData = nil) or (FTerrainSet = nil) then Exit;
  CX := GeomRound(X) + FData.Width div 2;
  CY := FData.Height - (GeomRound(Y) + FData.Height div 2);
  HCell := FData.Sub_0082ED00(CX, CY);
  XTerrainData.Sub_0082E078(HCell);
  if (FData.Sub_0082F1C8(CX, CY) <> nil) and (FData.Sub_0082F1C8(CX, CY).MasterObject <> nil) then
    Exit;
  { native: a 32-byte code constant is copied into an unused local here }
  FData.Sub_0082EC5C(CX, CY, Tile);
  for K := 0 to 1 do
    for L := 0 to 1 do
      FData.Sub_00830754(CX * 2 + K, CY * 2 + L, Tile.Types[K, L]);
  Layers := 0;
  for K := 0 to 3 do
  begin
    B := Tile.Types[K div 2, K mod 2];
    Found := False;
    for L := 0 to Layers - 1 do
      if Types[L] = B then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Types[Layers] := B;
      Inc(Layers);
    end;
  end;
  for K := 0 to Layers - 1 do
    for L := K + 1 to Layers - 1 do
      if Types[K] > Types[L] then
      begin
        B := Types[K];
        Types[K] := Types[L];
        Types[L] := B;
      end;
  FaceIndex := 0;
  for LayerIndex := 0 to Layers - 1 do
  begin
    Mask := 0;
    if Types[LayerIndex] = Tile.Types[0, 0] then Inc(Mask, 8);
    if Types[LayerIndex] = Tile.Types[1, 0] then Inc(Mask, 4);
    if Types[LayerIndex] = Tile.Types[0, 1] then Inc(Mask, 2);
    if Types[LayerIndex] = Tile.Types[1, 1] then Inc(Mask);
    Block := FTerrainSet.Sub_0082E2F4(Types[LayerIndex]);
    case Ord(Block.TileScheme) of
      0:
        begin
          if (Layers = 1) or (LayerIndex = 0) then
            Mask := 15;
          Variant := XMath.Sub_0050DB08(Mask, Tile.Variant, Ord(Block.TileType));
          case Ord(Block.TileType) of
            0:
              begin
                S := Variant div Block.Cols * Block.TileSize;
                T := Variant mod Block.Cols * Block.TileSize;
              end;
            1:
              begin
                S := Variant div Block.Cols * Block.TileSize;
                T := Variant mod Block.Cols * Block.TileSize;
              end;
          end;
          SetLayer(FaceIndex, Block.LibMatIndex, Block.GetTileWidth, Block.GetTileHeight, Block.TileSize,
            S, T, 0, True, False, 0);
          Inc(FaceIndex);
        end;
      1:
        begin
          S := (GeomRound(X) + FData.Width div 2) mod Block.Rows * Block.TileSize;
          T := (GeomRound(Y) + FData.Height div 2) mod Block.Rows * Block.TileSize;
          SetLayer(FaceIndex, Block.LibMatIndex, Block.GetTileWidth, Block.GetTileHeight, Block.TileSize,
            S, T, 0, False, True, 0);
          if LayerIndex = 0 then
          begin
            Mask := 0;
            Variant := XMath.Sub_0050DAEC(Mask, Tile.Variant);
          end
          else
          begin
            if Mask = 15 then
              Mask := 0;
            Variant := XMath.Sub_0050DAEC(Mask, Tile.Variant);
          end;
          S := Variant div Block.AlphaCols * Block.AlphaTileSize;
          T := Variant mod Block.AlphaCols * Block.AlphaTileSize;
          if Mask = 0 then
          begin
            AlphaOffsetX := Block.XOffset;
            AlphaOffsetY := Block.YOffset;
          end
          else
          begin
            AlphaOffsetX := 0;
            AlphaOffsetY := 0;
          end;
          SetAlphaLayer(FaceIndex, Block.AlphaLibMatIndex, Block.AlphaRows * Block.AlphaTileSize,
            Block.AlphaCols * Block.AlphaTileSize, Block.AlphaTileSize, S, T, 2, True, False, 1);
          Inc(FaceIndex);
        end;
    end;
  end;
  Count := FaceIndex;
end;

{ 0x8133C8 }
procedure TXHeightField.Sub_008133C8(Value: TOSWMaterialLibrary);
begin
  FMaterialLibrary := Value;
end;

{ 0x8133D0 }
procedure TXHeightField.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if not (Source is TXHeightField) then Exit;
  with TXHeightField(Source) do
  begin
    Self.FMaterialLibrary := FMaterialLibrary;
    Self.FOnFaceQuery := FOnFaceQuery;
    Self.FHasFaceQuery := FHasFaceQuery;
    Self.FOnGetHeight := FOnGetHeight;
    Self.FOptions := FOptions;
    Self.FColorMode := FColorMode;
    Self.FFlag15C := FFlag15C;
    Self.FOnCellChanged := FOnCellChanged;
    Self.FCacheDirty := FCacheDirty;
  end;
end;

{ 0x81348C: whether the corner (X, Y) of the doubled grid is an occupied step (cached in FCornerMarks) }
function TXHeightField.Sub_0081348C(X, Y: Integer): Boolean;
var
  H: ShortInt;
  I, J, NX, NY: Integer;
  C: XTerrainData.TCell;
begin
  if (X < 0) or (Y < 0) or (FData.Width * 2 <= X) or (FData.Height * 2 <= Y) or (FCornerMarks = nil) then
  begin
    Result := False;
    Exit;
  end;
  H := FCornerMarks[X][Y];
  if H > -1 then
  begin
    Result := Boolean(H);
    Exit;
  end;
  C := FData.Sub_0082ED00(Cardinal(X) shr 1, Cardinal(Y) shr 1);
  H := C.Heights[X and 1, Y and 1];
  for I := -1 to 1 do
    for J := -1 to 1 do
      if (I <> 0) or (J <> 0) then
      begin
        NX := I * 2 + X;
        NY := J * 2 + Y;
        C := FData.Sub_0082ED00(Cardinal(NX) shr 1, Cardinal(NY) shr 1);
        if C.Heights[NX and 1, NY and 1] = H + 1 then
        begin
          C := FData.Sub_0082ED00(Cardinal(NX) shr 1, Cardinal(NY) shr 1);
          if C.Occupied[NX and 1, NY and 1] then
          begin
            C := FData.Sub_0082ED00(Cardinal(X) shr 1, Cardinal(Y) shr 1);
            Result := C.Occupied[X and 1, Y and 1];
            FCornerMarks[X][Y] := ShortInt(Result);
            Exit;
          end;
        end;
      end;
  Result := False;
  FCornerMarks[X][Y] := ShortInt(Result);
end;

{ 0x81364C }
function TXHeightField.Sub_0081364C: Boolean;
begin
  if (FMaterialLibrary <> nil) and Assigned(FOnFaceQuery) then
  begin
    Result := FHasFaceQuery;
    Exit;
  end;
  Result := False;
end;

{ 0x81366C: frame buffer rendering of the colour texture available }
function TXHeightField.Sub_0081366C: Boolean;
begin
  if (not FFBOEnabled) or (not GL_EXT_framebuffer_object) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

{ 0x813688 }
procedure TXHeightField.Sub_00813688;
var
  T: TOSWTexture;
begin
  T := FMaterial.Texture;
  T.OnPrepareImage := Sub_008136E0;
  FMaterial.Texture.Compression := tcNone;
end;

{ 0x8136B4 }
procedure TXHeightField.Sub_008136B4;
begin
  FMaterial.Texture.OnPrepareImage := nil;
  FMaterial.Texture.Compression := tcHighSpeed;
end;

{ 0x8136E0: OnPrepareImage of the colour texture: allocates the texture image and attaches it to the FBO }
procedure TXHeightField.Sub_008136E0(Sender: TObject; Target: Cardinal);
var
  Format: Integer;
  T: TOSWTexture;
begin
  T := TOSWTexture(Sender);
  if not GL_EXT_framebuffer_object then
  begin
    FFBOEnabled := False;
    Sub_008136B4;
    T.Sub_004ED38C(Target); { virtual slot $18 of TOSWTexture (default image preparation) }
  end
  else
  begin
    Format := T.Sub_004ED28C;
    glTexImage2D(Target, 0, Format, T.Image.GetWidth, T.Image.GetHeight, 0, GL_RGBA, GL_UNSIGNED_BYTE, nil);
    if T.Sub_004ED284 then
      glGenerateMipmapEXT(Target);
    FFBOHandle.Sub_004C0710;
    FFBOHandle.Sub_004C18C0(Target, T.Sub_004ED14C, T.Image.GetWidth, T.Image.GetHeight,
      FFBOHandle.DepthBuffer, False);
  end;
end;

{ 0x8137A4: copies the texture settings of the terrain set's default tile material into the colour material }
procedure TXHeightField.Sub_008137A4;
var
  S: TOSWMaterial;
  N: Integer;
begin
  S := nil;
  N := 1;
  if (FTerrainSet <> nil) and (FTerrainSet.GetDefaultTileBlock <> nil) then
    N := FTerrainSet.GetDefaultTileBlock.LibMatIndex;
  if (FMaterialLibrary <> nil) and (N < FMaterialLibrary.Materials.Count) then
    S := TOSWLibMaterial(FMaterialLibrary.Materials.Items[N]).Material;
  if S <> nil then
  begin
    FMaterial.Texture.FilteringQuality := S.Texture.FilteringQuality;
    FMaterial.Texture.TextureFormat := tfRGB;
    FMaterial.FrontProperties.Assign(S.FrontProperties);
    FMaterial.BackProperties.Assign(S.BackProperties);
    FMaterial.FrontProperties.Diffuse.Sub_004E9A90(cColorWhite);
    FMaterial.BackProperties.Diffuse.Sub_004E9A90(cColorWhite);
    FMaterial.Texture.ImageAlpha := S.Texture.ImageAlpha;
    FMaterial.Texture.MinFilter := miLinearMipmapLinear;
    FMaterial.Texture.MagFilter := maLinear;
    FMaterial.Texture.Disabled := S.Texture.Disabled;
    FMaterial.Texture.TextureMode := S.Texture.TextureMode;
  end
  else
  begin
    FMaterial.Texture.Disabled := False;
    FMaterial.Texture.TextureMode := tmModulate;
    FMaterial.FrontProperties.Diffuse.Sub_004E9A90(cColorWhite);
    FMaterial.BackProperties.Diffuse.Sub_004E9A90(cColorWhite);
    FMaterial.Texture.MinFilter := miLinearMipmapLinear;
    FMaterial.Texture.MagFilter := maLinear;
  end;
  if Sub_0081366C then
    Sub_00813688
  else
    Sub_008136B4;
end;

{ 0x8139A0: build list }
procedure TXHeightField.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  Shader: TXLightShader;
begin
  if (FData <> nil) and (FData.Width <> 0) and (FData.Height <> 0) and (FMaterialLibrary <> nil) then
    if not rci.ignoreMaterials then
    begin
      if TOSWStateCache(rci.GLStates).Prop110 = 1 then
      begin
        Shader := FShadowMap.LightShader;
        if Shader.Enabled and Shader.GetGLSLSupport then
        begin
          Shader.SetShaderTarget(2);
          TOSWStateCache(rci.GLStates).Sub_0088F1B8(Shader, rci, Self);
        end;
        Sub_00813AC8(rci);
        if Shader.Enabled and Shader.GetGLSLSupport then
          TOSWStateCache(rci.GLStates).Sub_0088F244(Shader, rci);
      end
      else
        Sub_00814EF8(rci);
    end
    else if FFlag184 then
    begin
      glMatrixMode(GL_MODELVIEW);
      glPushMatrix;
      glTranslatef(0, 0, FSingle188);
      Sub_00813AC8(rci);
      glMatrixMode(GL_MODELVIEW);
      glPopMatrix;
    end;
end;

{ 0x813AC8: renders the visible sectors with the colour material (single pass) }
procedure TXHeightField.Sub_00813AC8(var rci: TRenderContextInfo);
var
  A, B: record X, Y: Integer; end;
  I, J: Integer;
  SavedColorMaterial, SavedCull: Boolean;
  SavedFrontPolygonMode, SavedBackPolygonMode: Cardinal;
  SavedColorFace, SavedColorMode: Integer;
  Sector: TXHeightFieldSector;
  Min, Max: TAffineVector;
  States: TOSWStateCache;
begin
  if (FData = nil) or (FData.Width = 0) or (FData.Height = 0) or (FMaterialLibrary = nil) then Exit;
  if Assigned(FOnGetHeight) then
    FCacheInfo.FOnGetHeight := FOnGetHeight
  else if Assigned(FOnGetHeight2) then
    FCacheInfo.FOnGetHeight := Sub_008185C0
  else
    FCacheInfo.FOnGetHeight := Sub_00818554;
  if Assigned(FOnFaceQuery) then
    FCacheInfo.FOnFaceQuery := FOnFaceQuery
  else
    FCacheInfo.FOnFaceQuery := Sub_00812E34;
  if cfSectors in FCacheFlags then
    Sub_0081805C;
  XViewFrustum.Sub_00828E3C(FViewQuad, Min, Max);
  A.X := Sub_0081827C(Min[0]);
  A.Y := Sub_008182CC(Min[2]);
  B.X := Sub_0081827C(Max[0]);
  B.Y := Sub_008182CC(Max[2]);
  FCacheInfo.Sub_0081ADF8(FStep, FScaleX, FScaleY);
  for I := A.X to B.X do
  begin
    FCacheInfo.Sub_0081AE94(I, I * FStep - FData.Width div 2, (I + 1) * FStep - FData.Width div 2);
    for J := A.Y to B.Y do
    begin
      Sector := FSectors[I][J];
      if Sector.FDirty then
      begin
        FCacheInfo.Sub_0081AEAC(J, -(J + 1) * FStep + FData.Height div 2, -J * FStep + FData.Height div 2);
        Sector.Sub_00818920(FCacheInfo, FLowDetail);
      end
      else if Sector.Sub_0081A85C = 0 then
      begin
        FCacheInfo.Sub_0081AEAC(J, -(J + 1) * FStep + FData.Height div 2, -J * FStep + FData.Height div 2);
        Sector.Sub_00819E58(FCacheInfo);
      end;
      FCacheInfo.FSectorList.Add(Sector);
      Inc(FTriangleCount, Sector.FVertexCount);
    end;
  end;
  States := TOSWStateCache(rci.GLStates);
  if not rci.ignoreMaterials and ((hfoTwoSided in FOptions) or (FColorMode <> hfcmNone)) then
  begin
    if hfoTwoSided in FOptions then
    begin
      SavedCull := stCullFace in States.States;
      SavedFrontPolygonMode := States.PolygonMode;
      SavedBackPolygonMode := States.PolygonBackMode;
      States.Sub_0088EFE8(4);
      States.Sub_0088F35C($408, $1B02);
    end;
    if FColorMode <> hfcmNone then
    begin
      SavedColorMaterial := stColorMaterial in States.States;
      SavedColorFace := States.ColorMaterialFace;
      SavedColorMode := States.ColorMaterialMode;
      States.Sub_0088EF90(3);
      States.Sub_0088FC8C($408, cColorMaterialModes[FColorMode]);
      States.Sub_0088F7BC;
    end;
  end;
  if (FDrawMode <> 2) and (FCacheInfo.FSectorList.Count > 0) then
  begin
    if not rci.ignoreMaterials then
      FMaterial.Sub_004EF810(rci);
    for J := 0 to FCacheInfo.FSectorList.Count - 1 do
    begin
      Sector := TXHeightFieldSector(FCacheInfo.FSectorList.Get(J));
      glCallList(Sector.Sub_0081A85C);
      Inc(XBaseActor.G008F6200);
      Inc(XBaseActor.G008F61FC, Sector.FVertexCount);
    end;
    if not rci.ignoreMaterials then
      FMaterial.Sub_004EFAFC(rci);
  end;
  if not rci.ignoreMaterials and ((hfoTwoSided in FOptions) or (FColorMode <> hfcmNone)) then
  begin
    if hfoTwoSided in FOptions then
    begin
      States.Sub_0088F0E0(4, SavedCull);
      if SavedFrontPolygonMode > 0 then States.Sub_0088F35C($404, SavedFrontPolygonMode);
      if SavedBackPolygonMode > 0 then States.Sub_0088F35C($405, SavedBackPolygonMode);
    end;
    if FColorMode <> hfcmNone then
    begin
      States.Sub_0088F0E0(3, SavedColorMaterial);
      States.Sub_0088FC8C(SavedColorFace, SavedColorMode);
    end;
  end;
end;

{ 0x813FF0: renders the sectors of the outer view quad that are not inside the inner one (or beyond its plane) }
procedure TXHeightField.Sub_00813FF0(var rci: TRenderContextInfo);
var
  A0, A1, A2, A3: record X, Y: Integer; end;
  SavedColorMaterial, SavedCull: Boolean;
  SavedFrontPolygonMode, SavedBackPolygonMode: Cardinal;
  SavedColorFace, SavedColorMode: Integer;
  Radius: Single;
  Min0, Max0, Min1, Max1, Center: TAffineVector;
  I, J, K: Integer;
  Sector: TXHeightFieldSector;
  States: TOSWStateCache;
begin
  if (FData = nil) or (FData.Width = 0) or (FData.Height = 0) or (FMaterialLibrary = nil) then Exit;
  if Assigned(FOnGetHeight) then
    FCacheInfo.FOnGetHeight := FOnGetHeight
  else if Assigned(FOnGetHeight2) then
    FCacheInfo.FOnGetHeight := Sub_008185C0
  else
    FCacheInfo.FOnGetHeight := Sub_00818554;
  if Assigned(FOnFaceQuery) then
    FCacheInfo.FOnFaceQuery := FOnFaceQuery
  else
    FCacheInfo.FOnFaceQuery := Sub_00812E34;
  if cfSectors in FCacheFlags then
    Sub_0081805C;
  XViewFrustum.Sub_00828E3C(FViewQuad2, Min0, Max0);
  A0.X := Sub_0081827C(Min0[0]);
  A0.Y := Sub_008182CC(Min0[2]);
  A1.X := Sub_0081827C(Max0[0]);
  A1.Y := Sub_008182CC(Max0[2]);
  XViewFrustum.Sub_00828E3C(FViewQuad, Min1, Max1);
  A2.X := Sub_0081827C(Min1[0]);
  A2.Y := Sub_008182CC(Min1[2]);
  A3.X := Sub_0081827C(Max1[0]);
  A3.Y := Sub_008182CC(Max1[2]);
  FCacheInfo.Sub_0081ADF8(FStep, FScaleX, FScaleY);
  for I := A0.X to A1.X do
  begin
    FCacheInfo.Sub_0081AE94(I, I * FStep - FData.Width div 2, (I + 1) * FStep - FData.Width div 2);
    for J := A0.Y to A1.Y do
    begin
      Center[0] := Sub_008181F4(I);
      Center[1] := 0;
      Center[2] := Sub_00818238(J);
      Radius := Sqrt(Sqr(FStep) / 2);
      if (I >= A2.X) and (I <= A3.X) and (J >= A2.Y) and (J <= A3.Y) and
        (OSWGeometry.Sub_004A582C(rci.rcci.frustum.pFar, Center) > Radius) then
        Continue;
      Sector := FSectors[I][J];
      if Sector.FDirty then
      begin
        FCacheInfo.Sub_0081AEAC(J, -(J + 1) * FStep + FData.Height div 2, -J * FStep + FData.Height div 2);
        Sector.Sub_00818920(FCacheInfo, FLowDetail);
      end
      else if Sector.Sub_0081A85C = 0 then
      begin
        FCacheInfo.Sub_0081AEAC(J, -(J + 1) * FStep + FData.Height div 2, -J * FStep + FData.Height div 2);
        Sector.Sub_00819E58(FCacheInfo);
      end;
      FCacheInfo.FSectorList.Add(Sector);
      FTriangleCount := FTriangleCount + Sector.FVertexCount;
    end;
  end;
  States := TOSWStateCache(rci.GLStates);
  if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
  begin
    if hfoTwoSided in FOptions then
    begin
      SavedCull := stCullFace in States.States;
      SavedFrontPolygonMode := States.PolygonMode;
      SavedBackPolygonMode := States.PolygonBackMode;
      States.Sub_0088EFE8(4);
      States.Sub_0088F35C($408, $1B02);
    end;
    if FColorMode <> hfcmNone then
    begin
      SavedColorMaterial := stColorMaterial in States.States;
      SavedColorFace := States.ColorMaterialFace;
      SavedColorMode := States.ColorMaterialMode;
      States.Sub_0088EF90(3);
      States.Sub_0088FC8C($408, cColorMaterialModes[FColorMode]);
      States.Sub_0088F7BC;
    end;
  end;
  if (FDrawMode <> 2) and (FCacheInfo.FSectorList.Count > 0) then
  begin
    FMaterial.Sub_004EF810(rci);
    for K := 0 to FCacheInfo.FSectorList.Count - 1 do
    begin
      Sector := TXHeightFieldSector(FCacheInfo.FSectorList.Get(K));
      glCallList(Sector.Sub_0081A85C);
      Inc(XBaseActor.G008F6200);
      Inc(XBaseActor.G008F61FC, Sector.FVertexCount);
    end;
    FMaterial.Sub_004EFAFC(rci);
  end;
  if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
  begin
    if hfoTwoSided in FOptions then
    begin
      States.Sub_0088F0E0(4, SavedCull);
      if SavedFrontPolygonMode > 0 then States.Sub_0088F35C($404, SavedFrontPolygonMode);
      if SavedBackPolygonMode > 0 then States.Sub_0088F35C($405, SavedBackPolygonMode);
    end;
    if FColorMode <> hfcmNone then
    begin
      States.Sub_0088F0E0(3, SavedColorMaterial);
      States.Sub_0088FC8C(SavedColorFace, SavedColorMode);
    end;
  end;
end;

{ 0x814EF8: renders the visible sectors per library material (multi-material pass) and the debug grids }
procedure TXHeightField.Sub_00814EF8(var rci: TRenderContextInfo);
var
  X0, Y0, X1, Y1, I, J, K, K2, K3: Integer;
  SavedDepthFunc: Byte;
  SavedLineWidth: Single;
  SavedColorMaterial, SavedCull, SavedLighting: Boolean;
  SavedFrontPolygonMode, SavedBackPolygonMode: Cardinal;
  SavedColorFace, SavedColorMode: Integer;
  LibMat: TOSWLibMaterial;
  SavedShaderValue: Integer;
  SavedShaderTarget: Byte;
  SavedColor: TVector;
  Sector: TXHeightFieldSector;
  Group: TXHeightFieldFaceGroup;
  List: TPersistentObjectList;
  Applied: TObject;                                  { TXCustomShader }
  States: TOSWStateCache;
  Shader: TXLightShader;
  Season: TXSeasonSet;

  { 0x8145E4: draws the cell grid of every sector of the frame: line strips every A cells along X and every B
    cells along Y, lifted by Lift }
  procedure DrawGrid(A, B: Integer; const Color: TVector; Lift: Single);
  var
    N: Integer;
    S: TXHeightFieldSector;
    StepX, StepY: Single;
    C: TCacheCell;
    LocalColor: TVector;
  begin
    LocalColor := Color;
    glColor3fv(@LocalColor);
    for N := FCacheInfo.FSectorList.Count - 1 downto 0 do
    begin
      S := TXHeightFieldSector(FCacheInfo.FSectorList.Get(N));
      StepX := (S.FMaxX - S.FMinX) / S.FColumns;
      StepY := (S.FMaxY - S.FMinY) / S.FRows;
      C.Position[0] := S.FMinX;
      while C.Position[0] <= S.FMaxX do
      begin
        glBegin(GL_LINE_STRIP);
        C.Position[1] := S.FMinY;
        while C.Position[1] <= S.FMaxY do
        begin
          FCacheInfo.FOnGetHeight(C.Position[0], C.Position[1], C.Position[2], C.Color, C.TexPoint);
          glVertex3f(C.Position[0], C.Position[1], C.Position[2] + Lift);
          C.Position[1] := C.Position[1] + StepY;
        end;
        glEnd;
        C.Position[0] := A * StepX + C.Position[0];
      end;
      C.Position[1] := S.FMinY;
      while C.Position[1] <= S.FMaxY do
      begin
        glBegin(GL_LINE_STRIP);
        C.Position[0] := S.FMinX;
        while C.Position[0] <= S.FMaxX do
        begin
          FCacheInfo.FOnGetHeight(C.Position[0], C.Position[1], C.Position[2], C.Color, C.TexPoint);
          glVertex3f(C.Position[0], C.Position[1], C.Position[2] + Lift);
          C.Position[0] := C.Position[0] + StepX;
        end;
        glEnd;
        C.Position[1] := B * StepY + C.Position[1];
      end;
    end;
  end;

  { 0x814770: the overlay grid (1922 bytes of native code) }
  procedure DrawOverlay(const Color: TVector; Lift: Single);
  var
    N, Sign: Integer;
    S: TXHeightFieldSector;
    M: TXTerrainData;
    StepX, StepY, HL, HR, HD, HU: Single;
    C: TCacheCell;
    LocalColor: TVector;

    { a cliff on the grid cell under (X, Y) }
    function Cliff(X, Y: Single): Boolean;
    var
      P: TOSWProxyObject;
    begin
      P := M.Sub_0082F1C8(GeomRound(X) + M.Width div 2, M.Height div 2 - GeomRound(Y));
      Result := (P <> nil) and (P.MasterObject <> nil);
    end;

  begin
    LocalColor := Color;
    glColor3fv(@LocalColor);
    if not FFlag15C then
      Sign := -1
    else
      Sign := 1;
    for N := FCacheInfo.FSectorList.Count - 1 downto 0 do
    begin
      S := TXHeightFieldSector(FCacheInfo.FSectorList.Get(N));
      StepX := (S.FMaxX - S.FMinX) / S.FColumns;
      StepY := (S.FMaxY - S.FMinY) / S.FRows;
      C.Position[0] := S.FMinX;
      while C.Position[0] <= S.FMaxX do
      begin
        glBegin(GL_LINES);
        C.Position[1] := S.FMinY;
        M := FData;
        while C.Position[1] <= S.FMaxY do
        begin
          FCacheInfo.FOnGetHeight(C.Position[0], C.Position[1], C.Position[2], C.Color, C.TexPoint);
          FCacheInfo.FOnGetHeight(C.Position[0] - StepX, C.Position[1], HL, C.Color, C.TexPoint);
          FCacheInfo.FOnGetHeight(C.Position[0] + StepX, C.Position[1], HR, C.Color, C.TexPoint);
          FCacheInfo.FOnGetHeight(C.Position[0], C.Position[1] - StepY, HD, C.Color, C.TexPoint);
          FCacheInfo.FOnGetHeight(C.Position[0], C.Position[1] + StepY, HU, C.Color, C.TexPoint);
          C.Normal := OverlayNormal(C.Position[2], HL, HR, HD, HU,
            Cliff(C.Position[0] - 1, C.Position[1]) and Cliff(C.Position[0] - 1, C.Position[1] + 1),
            Cliff(C.Position[0], C.Position[1]) and Cliff(C.Position[0], C.Position[1] + 1),
            Cliff(C.Position[0] - 1, C.Position[1]) and Cliff(C.Position[0], C.Position[1]),
            Cliff(C.Position[0] - 1, C.Position[1] + 1) and Cliff(C.Position[0], C.Position[1] + 1), Sign);
          glVertex3f(C.Position[0], C.Position[1], C.Position[2]);
          glVertex3f(C.Normal[0] * Lift + C.Position[0], C.Normal[1] * Lift + C.Position[1],
            C.Normal[2] * Lift + C.Position[2]);
          C.Position[1] := C.Position[1] + StepY;
        end;
        glEnd;
        C.Position[0] := C.Position[0] + StepX;
      end;
    end;
  end;

begin
  if (FData = nil) or (FData.Width = 0) or (FData.Height = 0) or (FMaterialLibrary = nil) then Exit;
  if Assigned(FOnGetHeight) then
    FCacheInfo.FOnGetHeight := FOnGetHeight
  else if Assigned(FOnGetHeight2) then
    FCacheInfo.FOnGetHeight := Sub_008185C0
  else
    FCacheInfo.FOnGetHeight := Sub_00818554;
  if Assigned(FOnFaceQuery) then
    FCacheInfo.FOnFaceQuery := FOnFaceQuery
  else
    FCacheInfo.FOnFaceQuery := Sub_00812E34;
  if cfSectors in FCacheFlags then
    Sub_0081805C;
  XViewFrustum.Sub_00828E3C(FViewQuad, FBoundsMin, FBoundsMax);
  X0 := Sub_0081827C(FBoundsMin[0]);
  Y0 := Sub_008182CC(FBoundsMin[2]);
  X1 := Sub_0081827C(FBoundsMax[0]);
  Y1 := Sub_008182CC(FBoundsMax[2]);
  FCacheInfo.Sub_0081AC98(FStep, FScaleX, FScaleY);
  if FSectors <> nil then
    for I := X0 to X1 do
    begin
      FCacheInfo.Sub_0081AE94(I, FStep * I - FData.Width div 2, (I + 1) * FStep - FData.Width div 2);
      for J := Y0 to Y1 do
      begin
        Sector := FSectors[I][J];
        if Sector.FDirty then
        begin
          FCacheInfo.Sub_0081AEAC(J, -(J + 1) * FStep + FData.Height div 2, -J * FStep + FData.Height div 2);
          Sector.Sub_00818920(FCacheInfo, FLowDetail);
        end;
        for K := Sector.Sub_0081881C - 1 downto 0 do
        begin
          Group := Sector.Sub_00818808(K);
          if (Group.FListHandle = nil) or (Group.FListHandle.Handle = 0) then
          begin
            Sector.FDirty := True;
            Break;
          end;
          if (Group.FMaterial >= 0) and (Group.FMaterial < FCacheInfo.FGroupLists.Count) then
            TPersistentObjectList(FCacheInfo.FGroupLists.Get(Group.FMaterial)).Add(Group);
        end;
        if Sector.FDirty then
        begin
          FCacheInfo.Sub_0081AEAC(J, -(J + 1) * FStep + FData.Height div 2, -J * FStep + FData.Height div 2);
          Sector.Sub_00818920(FCacheInfo, FLowDetail);
          for K := Sector.Sub_0081881C - 1 downto 0 do
          begin
            Group := Sector.Sub_00818808(K);
            if (Group.FMaterial >= 0) and (Group.FMaterial < FCacheInfo.FGroupLists.Count) then
              TPersistentObjectList(FCacheInfo.FGroupLists.Get(Group.FMaterial)).Add(Group);
          end;
        end;
        FCacheInfo.FSectorList.Add(Sector);
        FTriangleCount := FTriangleCount + Sector.FTriangles;
      end;
    end;
  States := TOSWStateCache(rci.GLStates);
  if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
  begin
    if hfoTwoSided in FOptions then
    begin
      SavedCull := stCullFace in States.States;
      SavedFrontPolygonMode := States.PolygonMode;
      SavedBackPolygonMode := States.PolygonBackMode;
      States.Sub_0088EFE8(4);
      States.Sub_0088F35C($408, $1B02);
    end;
    if FColorMode <> hfcmNone then
    begin
      SavedColorMaterial := stColorMaterial in States.States;
      SavedColorFace := States.ColorMaterialFace;
      SavedColorMode := States.ColorMaterialMode;
      States.Sub_0088EF90(3);
      States.Sub_0088FC8C($408, cColorMaterialModes[FColorMode]);
      States.Sub_0088F7BC;
    end;
  end;
  if FDrawMode <> 2 then
  begin
    SavedDepthFunc := Ord(States.DepthFunc);
    States.Sub_0088FB14(3);
    for K2 := 0 to FCacheInfo.FGroupLists.Count - 1 do
    begin
      List := TPersistentObjectList(FCacheInfo.FGroupLists.Get(K2));
      if List.Count > 0 then
      begin
        LibMat := TOSWLibMaterial(FMaterialLibrary.Materials.Items[K2]);
        Season := Sub_0081872C;
        if Season.Member1217 then
          LibMat.Sub_004F00DC(rci)
        else
          LibMat.Sub_004F0304(rci, Season.TextureMatrix);
        if not FCacheInfo.Sub_0081AC70(K2) then
        begin
          glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
          glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        end;
        if FDrawMode = 1 then
          States.Sub_0088F35C($408, $1B01);
        for K3 := List.Count - 1 downto 0 do
        begin
          glCallList(TXHeightFieldFaceGroup(List.Get(K3)).Sub_0081A8E4);
          Inc(XBaseActor.G008F6200);
        end;
        if Season.Member1217 then
          LibMat.Sub_004F025C(rci)
        else
          LibMat.Sub_004F047C(rci);
      end;
    end;
    States.Sub_0088FB14(SavedDepthFunc);
    Inc(XBaseActor.G008F61FC, FTriangleCount);
  end;
  if not (hgNone in FGrids) and (FGrids <> []) then
  begin
    Shader := FShadowMap.LightShader;
    Applied := Shader.GetAppliedShader;
    SavedShaderValue := Shader.ShaderID;
    SavedShaderTarget := Byte(Shader.ShaderTarget);
    if Applied <> nil then
      States.Sub_0088F244(Shader, rci);
    SavedLighting := stLighting in States.States;
    SavedLineWidth := States.LineWidth;
    SavedDepthFunc := Ord(States.DepthFunc);
    glGetFloatv(GL_CURRENT_COLOR, @SavedColor);
    States.Sub_0088EFE8(8);
    States.Sub_0088FBC0(1);
    States.Sub_0088FB14(3);
    if hgCells1 in FGrids then DrawGrid(1, 1, cColorWhite, 0.05);
    if hgCells2 in FGrids then DrawGrid(2, 2, cColorPurple, 0.05);
    if hgCells4 in FGrids then DrawGrid(4, 4, cColorYellow, 0.05);
    if hgStep in FGrids then DrawGrid(FStep, FStep, cColorRed, 0.05);
    if hgOverlay in FGrids then DrawOverlay(cColorBlack, 1.5);
    glColor4fv(@SavedColor);
    States.Sub_0088FB14(SavedDepthFunc);
    States.Sub_0088FBC0(SavedLineWidth);
    States.Sub_0088F0E0(8, SavedLighting);
    if Applied <> nil then
    begin
      Shader.ShaderID := SavedShaderValue;
      Shader.SetShaderTarget(TXShaderTarget(SavedShaderTarget));
      States.Sub_0088F1B8(Shader, rci, Self);
    end;
  end;
  if (hfoTwoSided in FOptions) or (FColorMode <> hfcmNone) then
  begin
    if hfoTwoSided in FOptions then
    begin
      States.Sub_0088F0E0(4, SavedCull);
      if SavedFrontPolygonMode > 0 then States.Sub_0088F35C($404, SavedFrontPolygonMode);
      if SavedBackPolygonMode > 0 then States.Sub_0088F35C($405, SavedBackPolygonMode);
    end;
    if FColorMode <> hfcmNone then
    begin
      States.Sub_0088F0E0(3, SavedColorMaterial);
      States.Sub_0088FC8C(SavedColorFace, SavedColorMode);
    end;
  end;
end;

{ 0x815868: the tile block that covers most corners of the cell under (X, Z) (cached in FCornerHeights) }
function TXHeightField.Sub_00815868(X, Z: Single): TXTileBlock;
var
  K, L, N, Count, BestCount, HalfW, HalfH, IX, IZ: Integer;
  Found: Boolean;
  Unique: array[0..3] of Byte;
  Cell: XTerrainData.TTile;
  CellType: SmallInt;
  B: Byte;
begin
  Result := nil;
  HalfW := FData.Width div 2;
  HalfH := FData.Height div 2;
  IX := GeomFloor(X);
  IZ := GeomFloor(Z);
  if (Abs(IX) >= HalfW) or (Abs(IZ) >= HalfH) then
    Exit;
  if FData.Sub_0082F214(IX + HalfW, IZ + HalfH) <> nil then
    Exit;
  CellType := FCornerHeights[IX + HalfW][IZ + HalfH];
  if CellType > -1 then
  begin
    Result := FTerrainSet.Sub_0082E2F4(CellType);
    Exit;
  end;
  if CellType = -1 then
    Exit;
  FCornerHeights[IX + HalfW][IZ + HalfH] := -1;
  BestCount := 0;
  FData.Sub_0082EC5C(IX + HalfW, IZ + HalfH, Cell);
  Count := 0;
  for K := 0 to 3 do
  begin
    B := Cell.Types[K div 2, K mod 2];
    Found := False;
    for L := 0 to Count - 1 do
      if B = Unique[L] then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Unique[Count] := B;
      Inc(Count);
    end;
  end;
  for K := 0 to Count - 1 do
    for L := K + 1 to Count - 1 do
      if Unique[K] > Unique[L] then
      begin
        B := Unique[K];
        Unique[K] := Unique[L];
        Unique[L] := B;
      end;
  for K := 0 to Count - 1 do
  begin
    N := 0;
    if Unique[K] = Cell.Types[0, 0] then Inc(N);
    if Unique[K] = Cell.Types[1, 0] then Inc(N);
    if Unique[K] = Cell.Types[0, 1] then Inc(N);
    if Unique[K] = Cell.Types[1, 1] then Inc(N);
    if N > BestCount then
    begin
      FCornerHeights[IX + HalfW][IZ + HalfH] := Unique[K];
      Result := FTerrainSet.Sub_0082E2F4(Unique[K]);
      BestCount := N;
    end;
  end;
end;

{ 0x815A78: renders the ground cover in the box Min..Max }
procedure TXHeightField.Sub_00815A78(var rci: TRenderContextInfo; const Min, Max: TAffineVector);
begin
  if (FData <> nil) and (FData.Width <> 0) and (FData.Height <> 0) and (FMaterialLibrary <> nil) then
    if FCoverManager.FAdvanceMode then
      Sub_00816F70(rci, Min, Max)
    else
      Sub_00816258(rci, Min, Max);
end;

{ the terrain height at the integer corner (X, Z) of the grid (nested routines 0x815AC4 / 0x8167C8) }
function CoverCornerHeight(HF: TXHeightField; X, Z: Integer): Single;
var
  M: TXTerrainData;
  IX, IZ: Integer;
  C: XTerrainData.TCell;
  E: Extended;
begin
  M := HF.FData;
  IX := Math.Min(X, M.Width - 1);
  IZ := Math.Min(Z, M.Height - 1);
  if HF.Sub_0081348C(IX * 2, (M.Height - IZ) * 2) then
  begin
    C := M.Sub_0082ED00(IX, M.Height - IZ);
    E := XTerrainData.Sub_0082E10C(C);
    Result := E + M.Sub_0082EDCC(X, Z) + 0.5;
  end
  else
  begin
    C := M.Sub_0082ED00(IX, M.Height - IZ);
    E := C.Heights[0, 0];
    Result := E + M.Sub_0082EDCC(X, Z);
  end;
end;

{ 0x815BA0 (head): the hash of a simple-mode sample position }
function CoverSampleSeed(X, Z: Single): Single;
var
  T: Single;
begin
  T := (X + 100) * (-Z + 100);
  if X + Z = -10 then
    T := T / 10 / 0.12
  else
    T := T / (X + Z + 10) / 0.12;
  Result := T;
end;

{$PUSH}{$Q-}{$R-} { integer products wrap as in the original (imul) }
{ 0x816258: offset of the sample M in the cell (I, J), simple mode. The angle is an Integer loaded straight into
  the FPU (fild), not stored as a Single first: beyond 2^24 a Single would round it. }
procedure CoverSimpleJitter(I, J, M: Integer; out SX, SZ: Single);
var
  Size: Single;
  Angle: Integer;
begin
  Size := Abs(Sin(Sqr(I + 1000) * (M + 1) + Sqr(J + 1000))) * 0.3 + 0.4;
  Angle := (M + 1) * (I + 1000) * (J + 1000);
  if Abs(Sin(Angle)) > 0.1 then
  begin
    SX := Abs(Sin(Angle)) * Size + 0.5;
    SZ := Cos(Angle) * Size + 0.5;
  end
  else
  begin
    SX := Abs(Sin(Angle + 0.21 * Pi)) * Size + 0.5;
    SZ := Cos(Angle + 0.21 * Pi) * Size + 0.5;
  end;
end;
{$POP}

{ 0x815BA0 / 0x8168A4: bilinear height of the cell corners H00 (0, 0), H10 (1, 0), H11 (1, 1), H01 (0, 1) }
function CoverBilinear(H00, H10, H11, H01, FX, FZ: Single): Single;
begin
  Result := (1 - FX) * H00 * (1 - FZ) + H10 * FX * (1 - FZ) + H11 * FX * FZ + (1 - FX) * H01 * FZ;
end;

{ 0x8168A4: the mesh of a sample by the mesh frequencies; R in 0..1. Returns Count when the running sum stays
  below R (the original then reads one item past the mesh index list). }
function CoverPickMesh(Obj: TXCoverObj; R: Single): Integer;
var
  N: Integer;
  Acc: Single;
begin
  Acc := 0;
  N := Obj.F8.F8;
  Result := 0;
  while Result < N do
  begin
    Acc := Obj.F8.Sub_004AA7E0(Result) / Obj.F34 + Acc;
    if Acc >= R then
      Exit;
    Inc(Result);
  end;
end;

{ 0x815BA0 / 0x8168A4: up vector of the terrain triangle under (X, Z). The heights are those of the grid corners
  (AX + 1, AZ), (AX, AZ + 1), (AX + 1, AZ + 1), (AX, AZ) with AX = HX + Floor(X), AZ = HZ + Floor(-Z). }
function CoverTriangleUp(X, Z: Single; H10, H01, H11, H00: Single): TAffineVector;
var
  IX, IZ: Integer;
  P1, P2, P3, D1, D2, C: TAffineVector;
  Tmp: Single;
begin
  IX := GeomFloor(X);
  IZ := GeomFloor(Z);
  P1 := OSWGeometry.Sub_004A2188(IX + 1, H10, IZ + 1);
  P2 := OSWGeometry.Sub_004A2188(IX, H01, IZ);
  if Z - IZ < X - IX then
  begin
    P3 := OSWGeometry.Sub_004A2188(IX + 1, H11, IZ);
    OSWGeometry.Sub_004A2504(P2, P3, D1);
    OSWGeometry.Sub_004A2504(P1, P3, D2);
  end
  else
  begin
    P3 := OSWGeometry.Sub_004A2188(IX, H00, IZ + 1);
    OSWGeometry.Sub_004A2504(P2, P1, D1);
    OSWGeometry.Sub_004A2504(P3, P1, D2);
  end;
  OSWGeometry.Sub_004A2A60(D2, D1, C);
  Result := OSWGeometry.Sub_004A3308(C);
  Result[0] := -Result[0];
  Tmp := Result[2];
  Result[2] := -Result[1];
  Result[1] := Tmp;
end;

{ the up vector of the terrain under a cover sample (the native code reads only the three corners of the
  triangle; the corner heights have no side effects) }
function CoverSampleUp(HF: TXHeightField; X, Z: Single; HX, HZ: Integer): TAffineVector;
var
  AX, AZ: Integer;
begin
  AX := HX + GeomFloor(X);
  AZ := GeomFloor(-Z) + HZ;
  Result := CoverTriangleUp(X, Z, CoverCornerHeight(HF, AX + 1, AZ), CoverCornerHeight(HF, AX, AZ + 1),
    CoverCornerHeight(HF, AX + 1, AZ + 1), CoverCornerHeight(HF, AX, AZ));
end;

{ 0x815BA0 / 0x8168A4: turns the up axis of the cover mesh onto the terrain normal and by Angle around it }
procedure CoverOrientSample(Mesh: TXCoverMesh; const Up: TAffineVector; Angle: Single; out VA, VB: TVector);
var
  T: TVector;
begin
  VA := Mesh.FUp.FCoords;
  OSWGeometry.Sub_004A227C(VB, Up, 0);
  T := OSWGeometry.Sub_004A2A94(VA, VB);
  VA := OSWGeometry.Sub_004A2A94(VB, T);
  OSWGeometry.Sub_004A3A48(VA, Up, Angle);
  OSWGeometry.Sub_004A3418(VA);
  OSWGeometry.Sub_004A3A48(VB, Up, Angle);
  OSWGeometry.Sub_004A3418(VB);
end;

{ 0x815BA0 / 0x8168A4 (tail): draws one cover mesh }
procedure CoverRenderSample(HF: TXHeightField; Mesh: TXCoverMesh; const Pos, VA, VB: TVector; DistSquared: Single);
begin
  if HF.FFlag181 then
  begin
    if Mesh.FFadeScale then
      Mesh.Sub_0057588C(Pos, VB, VA, DistSquared)
    else
      Mesh.Sub_005756B4(Pos, VB, VA);
  end
  else if Mesh.FFadeScale then
    Mesh.Sub_00575478(Pos, VB, VA, DistSquared)
  else
    Mesh.Sub_00575308(Pos, VB, VA);
end;

{ 0x816258: ground cover, simple mode }
procedure TXHeightField.Sub_00816258(var rci: TRenderContextInfo; const Min, Max: TAffineVector);
var
  HX, HZ, K, N, M, I, J: Integer;
  V, TV: TVector;
  Obj: TXCoverObj;
  Block: TXTileBlock;
  Lib: TXCoverObjLibrary;
  SX, SZ, Dist, Density: Single;

  { 0x815BA0 }
  procedure PlaceSample(var X, Z: Single);
  var
    T, A, Fr, D2, H00, H10, H11, H01, FX, FZ: Single;
    IX, IZ, MI, TI: Integer;
    E: Extended;
    TV, VA, VB: TVector;
    Up: TAffineVector;
    Mesh: TXCoverMesh;
  begin
    T := CoverSampleSeed(X, Z);
    A := (K + 1) * T;
    Fr := T - GeomFloor(T / 1);
    X := Sin(A) * (Fr * Obj.F28) + X;
    Z := Z - Cos(A) * (Fr * Obj.F28);
    GeomSetVector(V, X, -Z, 0, 1);
    IX := GeomFloor(X) + HX;
    IZ := GeomFloor(-Z) + HZ;
    FX := HX + X - IX;
    FZ := -Z + HZ - IZ;
    H00 := CoverCornerHeight(Self, IX, IZ);
    H10 := CoverCornerHeight(Self, IX + 1, IZ);
    H11 := CoverCornerHeight(Self, IX + 1, IZ + 1);
    H01 := CoverCornerHeight(Self, IX, IZ + 1);
    if (Abs(H00 - H10) > 1) or (Abs(H00 - H11) > 1) or (Abs(H00 - H01) > 1) then
      Exit;
    V[2] := CoverBilinear(H00, H10, H11, H01, FX, FZ);
    TV := OSWGeometry.Sub_004A4814(V, Sub_004CA134);
    D2 := OSWGeometry.Sub_004A396C(rci.cameraPosition, TV);
    MI := Abs(GeomFloor(T) mod Obj.F4.F8);
    E := Sqr(X + 100);
    TI := GeomFloor(Sqr(-Z + 100) + E) mod Obj.FC.F8;
    Mesh := FCoverManager.Meshes.Sub_00575C38(Obj.F4.FList^[MI]);
    if D2 > Mesh.FDMaxSquared then
      Exit;
    Up := CoverSampleUp(Self, X, Z, HX, HZ);
    FCoverManager.Materials.FMaterials.Sub_004F0BE4(Obj.FC.FList^[TI]);
    A := OSWGeometry.Sub_004A64E4(A);
    CoverOrientSample(Mesh, Up, A, VA, VB);
    Mesh.FMeshIndex := Mesh.Sub_005752B4(D2);
    CoverRenderSample(Self, Mesh, V, VA, VB, D2);
  end;

begin
  if not FFlag181 and FShadowMap.GetShadowed and not FShadowMap.FRenderingShadow then
  begin
    glActiveTextureARB(GL_TEXTURE3_ARB);
    glDisable(GL_TEXTURE_2D);
    glActiveTextureARB(GL_TEXTURE0_ARB);
  end;
  HX := FData.Width div 2;
  HZ := FData.Height div 2;
  FCoverManager.Sub_005762E4(rci);
  for I := GeomFloor(Min[0]) to GeomFloor(Max[0]) do
    for J := GeomFloor(Min[2]) to GeomFloor(Max[2]) do
    begin
      GeomSetVector(V, I, -J, CoverCornerHeight(Self, HX + I, -J + HZ), 0);
      TV := OSWGeometry.Sub_004A4814(V, Sub_004CA154^);
      Dist := GeomVectorDistance(TV, rci.cameraPosition);
      if (Dist < FCoverManager.FDepthMax) and OSWGeometry.Sub_004A7FD0(PAffineVector(@TV)^, rci.rcci.frustum, 1) then
      begin
        Block := Sub_00815868(I, J);
        Lib := nil;
        if (Block <> nil) and (FCoverManager.Covers.Sub_00576250 > Block.LibMatIndex) then
          Lib := FCoverManager.Covers.Sub_00576264(Block.LibMatIndex);
        if (Lib <> nil) and (Lib.Sub_0057611C > 0) then
          for K := 0 to Lib.Sub_0057611C - 1 do
            if Lib.Sub_00576130(K).F2C = Ord(FFlag182) then
            begin
              Obj := Lib.Sub_00576130(K);
              if (Obj.F4.F8 > 0) and (Obj.FC.F8 > 0) then
              begin
                if Dist > Obj.F20 then
                  Density := 0
                else
                  Density := Sqr(1 / (OSWGeometry.Sub_004A6410(Dist / Obj.F20, Obj.F1C) * (Obj.F18 - Obj.F10) + Obj.F10));
                if Density > 0 then
                begin
                  N := GeomTrunc(Density);
                  if (Abs(GeomFrac((I + J) * Density)) < GeomFrac(Density)) and (Density < 1) then
                    Inc(N);
                  for M := 0 to N - 1 do
                  begin
                    CoverSimpleJitter(I, J, M, SX, SZ);
                    SX := SX + I;
                    SZ := SZ + J;
                    PlaceSample(SX, SZ);
                  end;
                end;
              end;
            end;
      end;
    end;
  FCoverManager.Sub_005764F0(rci);
  Inc(XBaseActor.G008F61FC, FCoverManager.Meshes.F10);
  if not FFlag181 and FShadowMap.GetShadowed and not FShadowMap.FRenderingShadow then
  begin
    glActiveTextureARB(GL_TEXTURE3_ARB);
    glEnable(GL_TEXTURE_2D);
    glActiveTextureARB(GL_TEXTURE0_ARB);
  end;
end;

{ 0x816F70: ground cover, advanced mode (stratified sample cells) }
procedure TXHeightField.Sub_00816F70(var rci: TRenderContextInfo; const Min, Max: TAffineVector);
var
  HW, HH, K, I, J, M, Q, R, N, Grid, Best, BestCount, Count: Integer;
  V1, V2: TVector;
  Obj: TXCoverObj;
  Lib: TXCoverObjLibrary;
  Block: TXTileBlock;
  Dist, Density, SX, SZ, Height, Angle, Range, Part: Single;
  Cells: array[0..24] of Integer;

  { 0x8168A4 }
  procedure PlaceSample(var X, Z: Single);
  var
    T, A, D2, H00, H10, H11, H01, FX, FZ: Single;
    IX, IZ, MI, TI, MeshIndex: Integer;
    E: Extended;
    TV, VA, VB: TVector;
    Up: TAffineVector;
    Mesh: TXCoverMesh;
  begin
    T := (X + 100) * (-Z + 100);
    A := (K + 1) * T;
    GeomSetVector(V1, X, -Z, 0, 1);
    IX := GeomFloor(X) + HW;
    IZ := GeomFloor(-Z) + HH;
    FX := HW + X - IX;
    FZ := -Z + HH - IZ;
    H00 := CoverCornerHeight(Self, IX, IZ);
    H10 := CoverCornerHeight(Self, IX + 1, IZ);
    H11 := CoverCornerHeight(Self, IX + 1, IZ + 1);
    H01 := CoverCornerHeight(Self, IX, IZ + 1);
    if (Abs(H00 - H10) > 1) or (Abs(H00 - H11) > 1) or (Abs(H00 - H01) > 1) then
      Exit;
    V1[2] := CoverBilinear(H00, H10, H11, H01, FX, FZ);
    TV := OSWGeometry.Sub_004A4814(V1, Sub_004CA134);
    D2 := OSWGeometry.Sub_004A396C(rci.cameraPosition, TV);
    if Obj.F8.F8 <> Obj.F4.F8 then
      MI := Abs(GeomFloor(T) mod Obj.F4.F8)
    else
      MI := CoverPickMesh(Obj, Abs(Sin(T)));
    E := Sqr(X + 100);
    TI := GeomFloor(Sqr(-Z + 100) + E) mod Obj.FC.F8;
    { PORT: when the frequencies sum below the pick, the original reads the item past the end of the mesh index
      list; that undefined value is taken as 0 }
    if MI < Obj.F4.F8 then
      MeshIndex := Obj.F4.FList^[MI]
    else
      MeshIndex := 0;
    Mesh := FCoverManager.Meshes.Sub_00575C38(MeshIndex);
    if D2 > Mesh.FDMaxSquared then
      Exit;
    Up := CoverSampleUp(Self, X, Z, HW, HH);
    FCoverManager.Materials.FMaterials.Sub_004F0BE4(Obj.FC.FList^[TI]);
    CoverOrientSample(Mesh, Up, A, VA, VB);
    Mesh.FMeshIndex := Mesh.Sub_005752B4(D2);
    Height := Sqrt(D2) + Height - Dist;
    D2 := Sqr(Obj.F20 / Height) * D2;
    CoverRenderSample(Self, Mesh, V1, VA, VB, D2);
  end;

begin
  if not FFlag181 and FShadowMap.GetShadowed and not FShadowMap.FRenderingShadow then
  begin
    glActiveTextureARB(GL_TEXTURE3_ARB);
    glDisable(GL_TEXTURE_2D);
    glActiveTextureARB(GL_TEXTURE0_ARB);
  end;
  HW := FData.Width div 2;
  HH := FData.Height div 2;
  FCoverManager.Sub_005762E4(rci);
  for I := GeomFloor(Min[0]) - 1 to GeomFloor(Max[0]) + 1 do
    for J := GeomFloor(Min[2]) - 1 to GeomFloor(Max[2]) + 1 do
    begin
      GeomSetVector(V1, I, -J, CoverCornerHeight(Self, I + HW, -J + HH), 0);
      V2 := OSWGeometry.Sub_004A4814(V1, Sub_004CA154^);
      Dist := GeomVectorDistance(V2, rci.cameraPosition);
      if (Dist < FCoverManager.FDepthMax) and OSWGeometry.Sub_004A7FD0(PAffineVector(@V2)^, rci.rcci.frustum, 1.0) then
      begin
        Block := Sub_00815868(I, J);
        Lib := nil;
        if (Block <> nil) and (FCoverManager.Covers.Sub_00576250 > Block.LibMatIndex) then
          Lib := FCoverManager.Covers.Sub_00576264(Block.LibMatIndex);
        if (Lib <> nil) and (Lib.Sub_0057611C > 0) then
          for K := 0 to Lib.Sub_0057611C - 1 do
            if Lib.Sub_00576130(K).F2C = Ord(FFlag182) then
            begin
              Obj := Lib.Sub_00576130(K);
              if (Obj.F4.F8 > 0) and (Obj.FC.F8 > 0) then
              begin
                if Dist > Obj.F20 then
                  Density := 0
                else if Dist > Obj.F24 then
                  Density := Sqr(1.0 / (OSWGeometry.Sub_004A6410((Dist - Obj.F24) / (Obj.F20 - Obj.F24), Obj.F1C) *
                    (Obj.F18 - Obj.F14) + Obj.F14))
                else
                  Density := Sqr(1.0 / (OSWGeometry.Sub_004A6410(Dist / Obj.F24, Obj.F1C) * (Obj.F14 - Obj.F10) + Obj.F10));
                if Density > 0.0 then
                begin
                  Count := GeomTrunc(Density);
                  if (Abs(GeomFrac((I + J) * Density)) < GeomFrac(Density)) and (Density < 1.0) then
                    Inc(Count);
                  Grid := Obj.F30;
                  N := Sqr(Grid);
                  if N - 1 > 24 then N := 25;
                  FillChar(Cells, N * SizeOf(Integer), 0);
                  for M := 0 to Count - 1 do
                  begin
                    R := GeomFloor(Abs(Sin(Sqr(M + 1) * (I + 1000) * (J + 1000))) * N);
                    BestCount := MaxInt;
                    Best := -1;
                    for Q := R to R + N - 1 do
                      if Cells[Q mod N] < BestCount then
                      begin
                        Best := Q mod N;
                        BestCount := Cells[Q mod N];
                      end;
                    Inc(Cells[Best]);
                    SX := 1.0 / Grid * (Best div Grid + 0.5);
                    SZ := 1.0 / Grid * (Best mod Grid + 0.5);
                    Angle := Sqr(M + 1) * Sqr(I + 1000) * Sqr(J + 1000);
                    if (Abs(Sin(Angle)) < 0.1) or (Abs(Sin(Angle)) > 0.9) or (Abs(Cos(Angle)) < 0.1) or
                      (Abs(Cos(Angle)) > 0.9) then
                      Angle := Pi / 4 + Angle;
                    SX := Sin(Angle) * (Obj.F28 * 0.5 * 1.0 / Grid) + SX;
                    SZ := Cos(Angle) * (Obj.F28 * 0.5 * 1.0 / Grid) + SZ;
                    SX := I + SX;
                    SZ := J + SZ;
                    if Dist > Obj.F24 then
                    begin
                      if Obj.F18 = Obj.F14 then
                        Height := Obj.F20
                      else
                      begin
                        Range := Obj.F20 - Obj.F24;
                        Part := OSWGeometry.Sub_004A6410((1.0 / Sqrt(M + 1) - Obj.F14) / (Obj.F18 - Obj.F14), 1.0 / Obj.F1C) * Range;
                        Height := Part + Obj.F24;
                      end;
                    end
                    else if Dist < Obj.F24 then
                    begin
                      if Obj.F14 = Obj.F10 then
                        Height := Obj.F20
                      else
                      begin
                        Range := Obj.F24;
                        Height := OSWGeometry.Sub_004A6410((1.0 / Sqrt(M + 1) - Obj.F10) / (Obj.F14 - Obj.F10), 1.0 / Obj.F1C) * Range;
                      end;
                      if Height > Obj.F24 then
                      begin
                        Range := Obj.F20 - Obj.F24;
                        Part := OSWGeometry.Sub_004A6410((1.0 / Sqrt(M + 1) - Obj.F14) / (Obj.F18 - Obj.F14), 1.0 / Obj.F1C) * Range;
                        Height := Part + Obj.F24;
                      end;
                    end;
                    Height := OSWGeometry.Sub_004A6E64(Height, 0, Obj.F20);
                    PlaceSample(SX, SZ);
                  end;
                end;
              end;
            end;
      end;
    end;
  FCoverManager.Sub_005764F0(rci);
  Inc(XBaseActor.G008F61FC, FCoverManager.Meshes.F10);
  if not FFlag181 and FShadowMap.GetShadowed and not FShadowMap.FRenderingShadow then
  begin
    glActiveTextureARB(GL_TEXTURE3_ARB);
    glEnable(GL_TEXTURE_2D);
    glActiveTextureARB(GL_TEXTURE0_ARB);
  end;
end;

{ 0x8177F0: rebuilds the sector (I, J) if it is dirty }
procedure TXHeightField.Sub_008177F0(I, J: Integer);
begin
  if (I >= 0) and (I < FColumns) and (J >= 0) and (J < FRows) then
  begin
    if Assigned(FOnGetHeight) and not (csDesigning in ComponentState) then
      FCacheInfo.FOnGetHeight := FOnGetHeight
    else if Assigned(FOnGetHeight2) and not (csDesigning in ComponentState) then
      FCacheInfo.FOnGetHeight := Sub_008185C0
    else
      FCacheInfo.FOnGetHeight := Sub_00818554;
    if Assigned(FOnFaceQuery) and not (csDesigning in ComponentState) then
      FCacheInfo.FOnFaceQuery := FOnFaceQuery
    else
      FCacheInfo.FOnFaceQuery := Sub_00812E34;
    if cfSectors in FCacheFlags then
      Sub_0081805C;
    FCacheInfo.Sub_0081AC98(FStep, FScaleX, FScaleY);
    if FSectors[I][J].FDirty then
    begin
      FCacheInfo.Sub_0081AE94(I, I * FStep - FData.Width div 2, (I + 1) * FStep - FData.Width div 2);
      FCacheInfo.Sub_0081AEAC(J, -(J + 1) * FStep + FData.Height div 2, -J * FStep + FData.Height div 2);
      FSectors[I][J].Sub_00818920(FCacheInfo, FLowDetail);
    end;
  end;
end;

{ 0x8179C4: render }
procedure TXHeightField.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Lighting: Boolean;
begin
  FTriangleCount := 0;
  Lighting := False;
  if GL_ARB_multitexture then
  begin
    if FFlag183 then
    begin
      Lighting := stLighting in TOSWStateCache(rci.GLStates).States;
      if Lighting then
        TOSWStateCache(rci.GLStates).Sub_0088F088(8);
    end;
    if not Sub_0081364C then
      inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren)
    else if ARenderSelf then
      Sub_004C9A0C(rci);
    if FFlag183 and Lighting then
      TOSWStateCache(rci.GLStates).Sub_0088F040(8);
  end;
end;

{ 0x817A50: progress }
procedure TXHeightField.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  FCoverManager.Meshes.F8 := ProgressTime.newTime;
end;

{ 0x817A64: default OnGetHeight: the terrain data height and colour at (X, Y) }
procedure TXHeightField.Sub_00817A64(const X, Y: Single; var Z: Single; var Color: TVector; var TexPoint: TTexPoint);
var
  CX, CY, IX, IY, A, B, KX, KY: Integer;
  M: TXTerrainData;
  C: XTerrainData.TCell;
  E: Extended;
begin
  M := FData;
  A := GeomFloor(X);
  B := GeomFloor(-Y);
  CX := M.Width div 2 + A;
  CY := M.Height div 2 + B;
  IX := Math.Min(CX, M.Width - 1);
  IY := Math.Min(CY, M.Height - 1);
  if X - A < 0.5 then
    KX := IX * 2
  else
    KX := IX * 2 + 1;
  if -Y - B < 0.5 then
    KY := IY * 2
  else
    KY := IY * 2 + 1;
  if -Y - B < cEpsilon then
    B := -B
  else
    B := -B - 1;
  if Sub_0081348C(KX, KY) then
  begin
    C := FData.Sub_0082ED00(IX, IY);
    E := XTerrainData.Sub_0082E10C(C);
    Z := E + M.Sub_0082EDCC(CX, M.Height div 2 + B) + 0.5;
  end
  else
  begin
    C := M.Sub_0082ED00(IX, IY);
    E := C.Heights[0, 0];
    Z := E + M.Sub_0082EDCC(CX, M.Height div 2 + B);
  end;
  if FColorMode = hfcmNone then
    Color := cXYZHmgVector
  else
    Color := M.Sub_0082EBC0(CX, CY);
end;

{ 0x817C30: the terrain height at (X, Z) }
function TXHeightField.Sub_00817C30(X, Z: Single): Single;
var
  Col, Row, ClampX, ClampY, FloorX, FloorY, MaskX, MaskY: Integer;
  Grid: TXTerrainData;
  C: XTerrainData.TCell;
  E: Extended;
begin
  Grid := FData;
  FloorX := GeomFloor(X);
  FloorY := GeomFloor(-Z);
  Col := Grid.Width div 2 + FloorX;
  Row := Grid.Height div 2 + FloorY;
  ClampX := Math.Min(Col, Grid.Width - 1);
  ClampY := Math.Min(Row, Grid.Height - 1);
  if X - FloorX < 0.5 then MaskX := ClampX * 2 else MaskX := ClampX * 2 + 1;
  if -Z - FloorY < 0.5 then MaskY := ClampY * 2 else MaskY := ClampY * 2 + 1;
  if -Z - FloorY < cEpsilon then FloorY := -FloorY else FloorY := -FloorY - 1;
  if Sub_0081348C(MaskX, MaskY) then
  begin
    C := FData.Sub_0082ED00(ClampX, ClampY);
    E := XTerrainData.Sub_0082E10C(C);
    Result := E + Grid.Sub_0082EDCC(Col, Grid.Height div 2 + FloorY) + 0.5;
  end
  else
  begin
    C := Grid.Sub_0082ED00(ClampX, ClampY);
    E := C.Heights[0, 0];
    Result := E + Grid.Sub_0082EDCC(Col, Grid.Height div 2 + FloorY);
  end;
end;

{ 0x817DBC: TerrainSet setter }
procedure TXHeightField.Sub_00817DBC(Value: TXTerrainSet);
begin
  FTerrainSet := Value;
  if FTerrainSet.Sub_0082E3DC > 0 then
    Sub_008133C8(FTerrainSet.Sub_0082E2F4(0).MaterialLibrary);
  Sub_008185F0;
end;

{ 0x817DF4: Data setter }
procedure TXHeightField.Sub_00817DF4(Value: TXTerrainData);
begin
  if Value <> FData then
  begin
    Sub_008185F0;
    FData := Value;
    if FData <> nil then
    begin
      FData.OnReset := Sub_0081854C;
      FData.OnChange := Sub_008184D8;
    end;
  end;
end;

{ 0x817E2C: marks the cells around (X, Y) changed }
procedure TXHeightField.Sub_00817E2C(X, Y: Integer);
var
  I, J, CX, CY: Integer;
begin
  for I := X - 1 to X + 1 do
    for J := Y - 1 to Y + 1 do
    begin
      CX := I div FStep;
      CY := J div FStep;
      if (CX >= 0) and (CY >= 0) and (CX < FColumns) and (CY < FRows) then
      begin
        if (I >= 0) and (J >= 0) and (I < FData.Width) and (J < FData.Height) then
        begin
          if FCornerHeights <> nil then FCornerHeights[I][J] := -2;
          if FCornerMarks <> nil then
          begin
            FCornerMarks[I * 2][J * 2] := -1;
            FCornerMarks[I * 2][J * 2 + 1] := -1;
            FCornerMarks[I * 2 + 1][J * 2] := -1;
            FCornerMarks[I * 2 + 1][J * 2 + 1] := -1;
          end;
        end;
        FSectors[CX][CY].FDirty := True;
        FCacheDirty := True;
      end;
    end;
end;

{ 0x817F70: invalidates every sector and corner cache }
procedure TXHeightField.Sub_00817F70;
var
  I, J: Integer;
begin
  if FSectors <> nil then
    for I := FColumns - 1 downto 0 do
      for J := FRows - 1 downto 0 do
        FSectors[I][J].FDirty := True;
  if (FCornerHeights <> nil) and (FCornerMarks <> nil) then
    for I := FData.Width - 1 downto 0 do
      for J := FData.Height - 1 downto 0 do
      begin
        FCornerHeights[I][J] := -2;
        FCornerMarks[I * 2][J * 2] := -1;
        FCornerMarks[I * 2][J * 2 + 1] := -1;
        FCornerMarks[I * 2 + 1][J * 2] := -1;
        FCornerMarks[I * 2 + 1][J * 2 + 1] := -1;
      end;
  FCacheDirty := True;
end;

{ 0x81805C: rebuilds the sector grid and the corner caches }
procedure TXHeightField.Sub_0081805C;
var
  I, J: Integer;
begin
  if cfSectors in FCacheFlags then
  begin
    Sub_008185F0;
    FColumns := FData.Width div FStep;
    FRows := FData.Height div FStep;
    SetLength(FSectors, FColumns, FRows);
    for I := FColumns - 1 downto 0 do
      for J := FRows - 1 downto 0 do
        FSectors[I][J] := TXHeightFieldSector.Create;
    FCacheFlags := FCacheFlags - [cfSectors];
    SetLength(FCornerHeights, FData.Width, FData.Height);
    SetLength(FCornerMarks, FData.Width * 2, FData.Height * 2);
    for I := FData.Width - 1 downto 0 do
      for J := FData.Height - 1 downto 0 do
      begin
        FCornerHeights[I][J] := -2;
        FCornerMarks[I * 2][J * 2] := -1;
        FCornerMarks[I * 2][J * 2 + 1] := -1;
        FCornerMarks[I * 2 + 1][J * 2] := -1;
        FCornerMarks[I * 2 + 1][J * 2 + 1] := -1;
      end;
  end;
end;

{ 0x8181F4 }
function TXHeightField.Sub_008181F4(Index: Integer): Single;
begin
  Result := Index * FStep - FData.Width * 0.5 + FStep * 0.5;
end;

{ 0x818238 }
function TXHeightField.Sub_00818238(Index: Integer): Single;
begin
  Result := Index * FStep - FData.Height * 0.5 + FStep * 0.5;
end;

{ 0x81827C: sector column of X }
function TXHeightField.Sub_0081827C(X: Single): Integer;
begin
  Result := GeomTrunc(FData.Width div 2 + X) div FStep;
  if Result >= FColumns then
    Result := FColumns - 1
  else if Result < 0 then
    Result := 0;
end;

{ 0x8182CC: sector row of Y }
function TXHeightField.Sub_008182CC(Y: Single): Integer;
begin
  Result := GeomTrunc(FData.Height div 2 + Y) div FStep;
  if Result >= FRows then
    Result := FRows - 1
  else if Result < 0 then
    Result := 0;
end;

{ 0x81831C: emits one vertex of the low-detail mesh }
procedure TXHeightField.Sub_0081831C(const Color: TVector; const TexPoint: TTexPoint; X, Y, Z: Single;
  const Normal: TAffineVector);
var
  I, J: Integer;
  L: TXTerrainData;
begin
  I := GeomTrunc(X) + FData.Width div 2;
  J := GeomTrunc(-Y) + FData.Height div 2;
  L := FData;
  if (L.Sub_0082F1C8(I, J) <> nil) or (L.Sub_0082F1C8(I - 1, J) <> nil) or
     (L.Sub_0082F1C8(I, J - 1) <> nil) or (L.Sub_0082F1C8(I - 1, J - 1) <> nil) then
    glNormal3fv(@cZHmgVector)
  else
    glNormal3fv(@Normal);
  if FColorMode <> hfcmNone then
    glColor4fv(@Color);
  if hfoTwoSided in FOptions then
    xglTexCoord2fv(@TexPoint);
  glVertex4f(X, Y, Z, 1.0);
end;

{ 0x818428: emits one multi-textured vertex (the native code also truncates X and -Y, results unused) }
procedure TXHeightField.Sub_00818428(const Color: TVector; const TexPoint: TTexPoint; X, Y, Z: Single;
  const TexPoint2: TTexPoint; const Normal: TAffineVector);
begin
  glNormal3fv(@Normal);
  if FColorMode <> hfcmNone then
    glColor4fv(@Color);
  if hfoTextureCoordinates in FOptions then
  begin
    glMultiTexCoord2fARB(GL_TEXTURE0_ARB, TexPoint.S, TexPoint.T);
    glMultiTexCoord2fARB(GL_TEXTURE1_ARB, TexPoint2.S, TexPoint2.T);
  end;
  glVertex4f(X, Y, Z, 1);
end;

{ 0x8184D8: OnChange of the terrain data }
procedure TXHeightField.Sub_008184D8(Sender: TObject; X, Y: Integer);
begin
  Sub_00817E2C(X, Y);
  if Assigned(FOnCellChanged) then
    FOnCellChanged(X - FData.Width / 2, Y - FData.Height / 2);
end;

{ 0x81854C: OnReset of the terrain data }
procedure TXHeightField.Sub_0081854C(Sender: TObject);
begin
  Sub_008185F0;
end;

{ 0x818554: OnGetHeight without terrain: a ripple }
procedure TXHeightField.Sub_00818554(const X, Y: Single; var Z: Single; var Color: TVector; var TexPoint: TTexPoint);
const
  c628: Extended = 6.28;                         { Extended constant at 0x8185AC }
begin
  Z := GeomNorm2(X, Y);
  Z := Cos(Z * 12) / ((c628 * Z + 1) * 2);
  Color := cColorGray80;
end;

{ 0x8185C0: OnGetHeight forwarding to OnGetHeight2 }
procedure TXHeightField.Sub_008185C0(const X, Y: Single; var Z: Single; var Color: TVector; var TexPoint: TTexPoint);
begin
  FOnGetHeight2(Self, X, Y, Z, Color, TexPoint);
end;

{ 0x8185E8 }
procedure TXHeightField.Sub_008185E8;
begin
  Sub_008185F0;
end;

{ 0x8185F0: releases the sector grid and the corner caches }
procedure TXHeightField.Sub_008185F0;
var
  I, J: Integer;
begin
  for I := FColumns - 1 downto 0 do
    for J := FRows - 1 downto 0 do
    begin
      FSectors[I][J].Free;
      FSectors[I][J] := nil;
    end;
  FColumns := 0;
  FRows := 0;
  FCornerHeights := nil;
  FCornerMarks := nil;
  FCacheFlags := FCacheFlags + [cfSectors];
  FCacheDirty := True;
end;

{ 0x81868C }
function TXHeightField.Sub_004C99EC: Boolean;
begin
  Result := False;
end;

{ 0x818690: ColorMode setter }
procedure TXHeightField.Sub_00818690(Value: THeightFieldColorMode);
var
  O: TObject;
begin
  if Value <> FColorMode then
  begin
    FColorMode := Value;
    O := Parent;
    if (O <> nil) and (O is TXTerrain) and (TXTerrain(O).Borders <> nil) then
      TXTerrain(O).Borders.Sub_00789650;
    Sub_00817F70;
    Sub_004CB85C;
  end;
end;

{ 0x8186E4: OnGetHeight setter }
procedure TXHeightField.Sub_008186E4(Value: TGetHeightEvent);
begin
  FOnGetHeight := Value;
  Sub_004CB85C;
end;

{ 0x818708 }
function TXHeightField.Sub_00818708: Boolean;
begin
  if (not FFlag180) or Sub_0081872C.Member0075 then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

{ 0x81872C: the season set of the map at +$A8 (native: [[Self+$A8]+$18], TXMap.FSeasonSet) }
function TXHeightField.Sub_0081872C: TXSeasonSet;
begin
  Result := TXMap(FLinkA8).SeasonSet;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXHeightFieldSector                                                                                               }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x818738 }
constructor TXHeightFieldSector.Create;
begin
  inherited Create;
  FGroups := TPersistentObjectList.Create;
  FGroups.OwnsItems := False;
  FListHandle := nil;
  FDirty := True;
  FMinX := 0;
  FMinY := 0;
  FMaxX := 0;
  FMaxY := 0;
  FColumns := 0;
  FRows := 0;
  FTriangles := 0;
  FVertexCount := 0;
end;

{ 0x8187AC }
destructor TXHeightFieldSector.Destroy;
begin
  FGroups.CleanAndDestroy;
  FListHandle.Free;
  inherited Destroy;
end;

{ 0x8187E4 }
function TXHeightFieldSector.Sub_008187E4: TXHeightFieldFaceGroup;
begin
  Result := TXHeightFieldFaceGroup.Create;
  Result.FSector := Self;
  FGroups.Add(Result);
end;

{ 0x818808 }
function TXHeightFieldSector.Sub_00818808(Index: Integer): TXHeightFieldFaceGroup;
begin
  Result := TXHeightFieldFaceGroup(FGroups.Get(Index));
end;

{ 0x81881C }
function TXHeightFieldSector.Sub_0081881C: Integer;
begin
  Result := FGroups.Count;
end;

{ 0x818824: appends the quads between two cached rows }
procedure TXHeightFieldSector.Sub_00818824(Count: Integer; const Current, Previous: TCacheCellsLine;
  Info: TXHeightFieldCacheInfo);
var
  I, J: Integer;
  N: Byte;
  Quad: TMultMaterialQuadData;
begin
  Info.Sub_0081AB9C(Previous[1]);
  Info.Sub_0081AB9C(Current[1]);
  for I := 2 to Count do
  begin
    Info.Sub_0081AC54(N, Previous[I - 1].Position[0], Previous[I].Position[1]);
    Info.Sub_0081AB9C(Previous[I]);
    Info.Sub_0081AB9C(Current[I]);
    for J := 0 to N - 1 do
    begin
      Quad.Indices[0] := Info.FVertexCount - 4;
      Quad.Indices[1] := Info.FVertexCount - 2;
      Quad.Indices[2] := Info.FVertexCount - 1;
      Quad.Indices[3] := Info.FVertexCount - 3;
      Quad.TexPoints := Info.FFaces[J].TexPoints;
      Quad.TexPoints2 := Info.FFaces[J].TexPoints2;
      Info.Sub_0081AA3C(Quad, Info.FFaces[J].Material, Info.FFaces[J].Flag);
    end;
  end;
end;

{ the cell under (X, Y) of a cached point is open (no terrain object: the native code tests
  TXTerrainData.Sub_0082F1C8(...) = nil or its MasterObject (+$A4) = nil) }
function CellOpen(M: TXTerrainData; const C: TCacheCell): Boolean;
var
  O: TOSWProxyObject;
begin
  O := M.Sub_0082F1C8(GeomRound(C.Position[0]) + M.Width div 2, M.Height div 2 - GeomRound(C.Position[1]));
  Result := (O = nil) or (O.MasterObject = nil);
end;

{ the normals of the cached row Current from its neighbours (shared by 0x818920 and 0x819E58) }
procedure SectorRowNormals(Info: TXHeightFieldCacheInfo; Count: Integer; const Previous, Current,
  Next: TCacheCellsLine; Sign: Single);
var
  J, N1, N2: Integer;
  S1, S2: Single;
  M: TXTerrainData;
begin
  M := Info.FOwner.FData;
  for J := 1 to Count do
  begin
    N1 := 0;
    N2 := 0;
    S1 := 0;
    S2 := 0;
    if CellOpen(M, Current[J - 1]) or CellOpen(M, Next[J - 1]) then
    begin
      S1 := (Current[J - 1].Position[2] - Current[J].Position[2]) * Info.FInvStepX;
      Inc(N1);
    end;
    if CellOpen(M, Current[J]) or CellOpen(M, Next[J]) then
    begin
      S1 := S1 + (Current[J].Position[2] - Current[J + 1].Position[2]) * Info.FInvStepX;
      Inc(N1);
    end;
    if CellOpen(M, Current[J - 1]) or CellOpen(M, Current[J]) then
    begin
      S2 := (Previous[J].Position[2] - Current[J].Position[2]) * Info.FInvStepY;
      Inc(N2);
    end;
    if CellOpen(M, Next[J - 1]) or CellOpen(M, Next[J]) then
    begin
      S2 := S2 + (Current[J].Position[2] - Next[J].Position[2]) * Info.FInvStepY;
      Inc(N2);
    end;
    if (N1 > 0) and (N2 > 0) then
      Current[J].Normal := OSWGeometry.Sub_004A3308(GeomAffineVectorMake(S1 / N1, S2 / N2, Sign))
    else
      Current[J].Normal := cZVector;
  end;
end;

{ 0x818920: builds the display lists of the sector (one per material bucket) and, if DrawLowDetail, the
  low-detail strip list }
procedure TXHeightFieldSector.Sub_00818920(Info: TXHeightFieldCacheInfo; DrawLowDetail: Boolean);
var
  Group: TXHeightFieldFaceGroup;
  W, H, R1, R2, I, J, K: Integer;
  C, A, B: TCacheCellsLine;
  S1, CX, CY, Sign: Single;
  V: TTexPoint;
  Q: ^TMultMaterialQuadData;
  Verts: TMultMaterialVertexDataArray;
  HF: TXHeightField;
begin
  if FDirty and GL_ARB_multitexture then
  begin
    FTriangles := 0;
    FVertexCount := 0;
    FGroups.Sub_0089E1A0;
    FListHandle.Free;
    FListHandle := nil;
    FMinX := Info.FMinX;
    FMinY := Info.FMinY;
    FMaxX := Info.FMaxX;
    FMaxY := Info.FMaxY;
    FColumns := GeomRound((Info.FMaxX - Info.FMinX) / Info.FStepX);
    FRows := GeomRound((Info.FMaxY - Info.FMinY) / Info.FStepY);
    HF := Info.FOwner;
    R1 := HF.Sub_0081827C((FMinX + FMaxX) / 2);
    R2 := HF.Sub_0081827C((FMinY + FMaxY) / 2);
    if (R1 = 0) and (R2 = 0) then
      H := FRows + 2;
    H := FRows + 2;
    W := FColumns + 2;
    if not HF.FFlag15C then
      Sign := -1
    else
      Sign := 1;
    CY := Info.FMinY - Info.FStepY;
    for I := 0 to H do
    begin
      A := Info.Sub_0081AF84(I);
      CX := Info.FMinX - Info.FStepX;
      for J := 0 to W do
      begin
        A[J].Position[0] := CX;
        A[J].Position[1] := CY;
        A[J].TexPoint.S := CX;
        A[J].TexPoint.T := CY;
        if -HF.FData.Width * 0.5 > CX then
          Info.FOnGetHeight(A[J].Position[0] + Info.FStepX, A[J].Position[1], A[J].Position[2], A[J].Color,
            A[J].TexPoint)
        else if HF.FData.Width * 0.5 < CX then
          Info.FOnGetHeight(A[J].Position[0] - Info.FStepX, A[J].Position[1], A[J].Position[2], A[J].Color,
            A[J].TexPoint)
        else if -HF.FData.Height * 0.5 > CY then
          Info.FOnGetHeight(A[J].Position[0], A[J].Position[1] + Info.FStepY, A[J].Position[2], A[J].Color,
            A[J].TexPoint)
        else if HF.FData.Height * 0.5 < CY then
          Info.FOnGetHeight(A[J].Position[0], A[J].Position[1] - Info.FStepY, A[J].Position[2], A[J].Color,
            A[J].TexPoint)
        else
          Info.FOnGetHeight(A[J].Position[0], A[J].Position[1], A[J].Position[2], A[J].Color, A[J].TexPoint);
        CX := CX + Info.FStepX;
      end;
      CY := CY + Info.FStepY;
    end;
    Dec(W);
    Dec(H);
    for I := 1 to H do
    begin
      C := Info.Sub_0081AF84(I - 1);
      A := Info.Sub_0081AF84(I);
      B := Info.Sub_0081AF84(I + 1);
      SectorRowNormals(Info, W, C, A, B, Sign);
      if I > 1 then
        Sub_00818824(W, C, A, Info);
    end;
    Verts := Info.FVertices;
    for K := Info.FGroupCount - 1 downto 0 do
    begin
      if Info.FGroups[K].Count <= 0 then Continue;
      if Info.FGroups[K].Flag then Continue;
      Group := Sub_008187E4;
      Group.FMaterial := Info.FGroups[K].Material;
      glNewList(Group.Sub_0081A8E4, GL_COMPILE);
      try
        if not Info.Sub_0081AC70(Group.FMaterial) then
          for J := 0 to Info.FGroups[K].Count - 1 do
          begin
            Q := @Info.FGroups[K].Quads[J];
            glBegin(GL_TRIANGLE_STRIP);
            HF.Sub_0081831C(Verts[Q^.Indices[1]].Color, Q^.TexPoints[1], Verts[Q^.Indices[1]].Position[0],
              Verts[Q^.Indices[1]].Position[1], Verts[Q^.Indices[1]].Position[2], Verts[Q^.Indices[1]].Normal);
            HF.Sub_0081831C(Verts[Q^.Indices[0]].Color, Q^.TexPoints[0], Verts[Q^.Indices[0]].Position[0],
              Verts[Q^.Indices[0]].Position[1], Verts[Q^.Indices[0]].Position[2], Verts[Q^.Indices[0]].Normal);
            HF.Sub_0081831C(Verts[Q^.Indices[2]].Color, Q^.TexPoints[2], Verts[Q^.Indices[2]].Position[0],
              Verts[Q^.Indices[2]].Position[1], Verts[Q^.Indices[2]].Position[2], Verts[Q^.Indices[2]].Normal);
            HF.Sub_0081831C(Verts[Q^.Indices[3]].Color, Q^.TexPoints[3], Verts[Q^.Indices[3]].Position[0],
              Verts[Q^.Indices[3]].Position[1], Verts[Q^.Indices[3]].Position[2], Verts[Q^.Indices[3]].Normal);
            glEnd;
            Inc(FTriangles, 2);
          end
        else
          for J := 0 to Info.FGroups[K].Count - 1 do
          begin
            Q := @Info.FGroups[K].Quads[J];
            glBegin(GL_TRIANGLE_STRIP);
            HF.Sub_00818428(Verts[Q^.Indices[1]].Color, Q^.TexPoints[1], Verts[Q^.Indices[1]].Position[0],
              Verts[Q^.Indices[1]].Position[1], Verts[Q^.Indices[1]].Position[2], Q^.TexPoints2[1],
              Verts[Q^.Indices[1]].Normal);
            HF.Sub_00818428(Verts[Q^.Indices[0]].Color, Q^.TexPoints[0], Verts[Q^.Indices[0]].Position[0],
              Verts[Q^.Indices[0]].Position[1], Verts[Q^.Indices[0]].Position[2], Q^.TexPoints2[0],
              Verts[Q^.Indices[0]].Normal);
            HF.Sub_00818428(Verts[Q^.Indices[2]].Color, Q^.TexPoints[2], Verts[Q^.Indices[2]].Position[0],
              Verts[Q^.Indices[2]].Position[1], Verts[Q^.Indices[2]].Position[2], Q^.TexPoints2[2],
              Verts[Q^.Indices[2]].Normal);
            HF.Sub_00818428(Verts[Q^.Indices[3]].Color, Q^.TexPoints[3], Verts[Q^.Indices[3]].Position[0],
              Verts[Q^.Indices[3]].Position[1], Verts[Q^.Indices[3]].Position[2], Q^.TexPoints2[3],
              Verts[Q^.Indices[3]].Normal);
            glEnd;
            Inc(FTriangles, 2);
          end;
      finally
        glEndList;
      end;
    end;
    if DrawLowDetail then
    begin
      S1 := Math.Max(HF.FData.Width, HF.FData.Height);
      FListHandle := TOSWListHandle.Create;
      FListHandle.Sub_004C06C0;
      glNewList(Sub_0081A85C, GL_COMPILE);
      glBegin(GL_TRIANGLE_STRIP);
      for I := 1 to H - 1 do
        if I mod 2 <> 0 then
        begin
          A := Info.Sub_0081AF84(I);
          B := Info.Sub_0081AF84(I + 2);
          for J := 1 to W do
            if J mod 2 <> 0 then
            begin
              if HF.FColorMode <> hfcmNone then
                glColor4fv(@B[J].Color);
              glNormal3fv(@B[J].Normal);
              V.S := (S1 / 2 + B[J].Position[0]) / S1;
              V.T := (S1 / 2 + B[J].Position[1]) / S1;
              xglTexCoord2fv(@V);
              glVertex4f(B[J].Position[0], B[J].Position[1], B[J].Position[2], 1);
              if HF.FColorMode <> hfcmNone then
                glColor4fv(@A[J].Color);
              glNormal3fv(@A[J].Normal);
              V.S := (S1 / 2 + A[J].Position[0]) / S1;
              V.T := (S1 / 2 + A[J].Position[1]) / S1;
              xglTexCoord2fv(@V);
              glVertex4f(A[J].Position[0], A[J].Position[1], A[J].Position[2], 1);
            end;
          if H - 2 > I then
          begin
            glVertex4f(A[W].Position[0], A[W].Position[1], A[W].Position[2], 1);
            B := Info.Sub_0081AF84(I + 4);
            glVertex4f(B[1].Position[0], B[1].Position[1], B[1].Position[2], 1);
          end;
          Inc(FVertexCount, W * 2);
        end;
      glEnd;
      glEndList;
    end;
    FDirty := False;
  end;
end;

{ 0x819E58: builds only the low-detail strip list of the sector }
procedure TXHeightFieldSector.Sub_00819E58(Info: TXHeightFieldCacheInfo);
var
  W, H, I, J: Integer;
  C, A, B: TCacheCellsLine;
  S1, CX, CY, Sign: Single;
  V: TTexPoint;
  HF: TXHeightField;
begin
  FListHandle.Free;
  FListHandle := nil;
  FVertexCount := 0;
  FMinX := Info.FMinX;
  FMinY := Info.FMinY;
  FMaxX := Info.FMaxX;
  FMaxY := Info.FMaxY;
  FColumns := GeomRound((Info.FMaxX - Info.FMinX) / Info.FStepX);
  J := GeomRound((Info.FMaxY - Info.FMinY) / Info.FStepY);
  FRows := J;
  H := J + 2;
  W := FColumns + 2;
  HF := Info.FOwner;
  if not HF.FFlag15C then
    Sign := -1
  else
    Sign := 1;
  CY := Info.FMinY - Info.FStepY;
  for I := 0 to H do
  begin
    A := Info.Sub_0081AF84(I);
    CX := Info.FMinX - Info.FStepX;
    for J := 0 to W do
    begin
      A[J].Position[0] := CX;
      A[J].Position[1] := CY;
      A[J].TexPoint.S := CX;
      A[J].TexPoint.T := CY;
      Info.FOnGetHeight(A[J].Position[0], A[J].Position[1], A[J].Position[2], A[J].Color, A[J].TexPoint);
      CX := CX + Info.FStepX;
    end;
    CY := CY + Info.FStepY;
  end;
  Dec(W);
  Dec(H);
  for I := 1 to H do
  begin
    C := Info.Sub_0081AF84(I - 1);
    A := Info.Sub_0081AF84(I);
    B := Info.Sub_0081AF84(I + 1);
    SectorRowNormals(Info, W, C, A, B, Sign);
    if I > 1 then
      Sub_00818824(W, C, A, Info);
  end;
  FListHandle := TOSWListHandle.Create;
  FListHandle.Sub_004C06C0;
  glNewList(Sub_0081A85C, GL_COMPILE);
  glBegin(GL_TRIANGLE_STRIP);
  S1 := Math.Max(HF.FData.Width, HF.FData.Height);
  for I := 1 to H - 1 do
    if I mod 2 <> 0 then
    begin
      A := Info.Sub_0081AF84(I);
      B := Info.Sub_0081AF84(I + 2);
      for J := 1 to W do
        if J mod 2 <> 0 then
        begin
          glNormal3fv(@B[J].Normal);
          V.S := (S1 / 2 + B[J].Position[0]) / S1;
          V.T := (S1 / 2 + B[J].Position[1]) / S1;
          xglTexCoord2fv(@V);
          glVertex4f(B[J].Position[0], B[J].Position[1], B[J].Position[2], 1);
          glNormal3fv(@A[J].Normal);
          V.S := (S1 / 2 + A[J].Position[0]) / S1;
          V.T := (S1 / 2 + A[J].Position[1]) / S1;
          xglTexCoord2fv(@V);
          glVertex4f(A[J].Position[0], A[J].Position[1], A[J].Position[2], 1);
        end;
      if H - 2 > I then
      begin
        glVertex4f(A[W].Position[0], A[W].Position[1], A[W].Position[2], 1);
        B := Info.Sub_0081AF84(I + 4);
        glVertex4f(B[1].Position[0], B[1].Position[1], B[1].Position[2], 1);
      end;
      Inc(FVertexCount, W * 2);
    end;
  glEnd;
  glEndList;
end;

{ 0x81A85C: the low-detail display list }
function TXHeightFieldSector.Sub_0081A85C: Cardinal;
begin
  if FListHandle = nil then
    FListHandle := TOSWListHandle.Create;
  Result := FListHandle.Handle;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXHeightFieldFaceGroup                                                                                            }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x81A87C }
constructor TXHeightFieldFaceGroup.Create;
begin
  inherited Create;
  FMaterial := -1;
  FListHandle := nil;
  FSector := nil;
end;

{ 0x81A8B0 }
destructor TXHeightFieldFaceGroup.Destroy;
begin
  FListHandle.Free;
  inherited Destroy;
end;

{ 0x81A8E4: the display list of the group (allocated on first use) }
function TXHeightFieldFaceGroup.Sub_0081A8E4: Cardinal;
begin
  if FListHandle = nil then
    FListHandle := TOSWListHandle.Create;
  Result := FListHandle.Handle;
  if Result = 0 then
  begin
    FListHandle.Sub_004C06C0;
    Result := FListHandle.Handle;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXHeightFieldCacheInfo                                                                                            }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x81A918 }
constructor TXHeightFieldCacheInfo.Create(AOwner: TXHeightField);
begin
  inherited Create;
  FOwner := AOwner;
  FGroupLists := TPersistentObjectList.Create;
  FGroupLists.OwnsItems := False;
  FSectorList := TPersistentObjectList.Create;
  FSectorList.OwnsItems := False;
end;

{ 0x81A978 }
destructor TXHeightFieldCacheInfo.Destroy;
var
  I: Integer;
begin
  FGroupLists.CleanAndDestroy;
  FSectorList.Free;
  for I := 0 to Length(FCells) - 1 do
    FCells[I] := nil;
  FCells := nil;
  FVertices := nil;
  for I := 0 to Length(FGroups) - 1 do
    FGroups[I].Quads := nil;
  FGroups := nil;
  inherited Destroy;
end;

{ 0x81AA3C: appends a quad to the bucket of its material }
procedure TXHeightFieldCacheInfo.Sub_0081AA3C(const Value: TMultMaterialQuadData; Material: Integer; Flag: Boolean);
var
  I: Integer;
begin
  if Material < FOwner.FMaterialLibrary.Materials.Count then
  begin
    Inc(FGroups[Material].Count);
    if Length(FGroups[Material].Quads) < FGroups[Material].Count then
      SetLength(FGroups[Material].Quads, FGroups[Material].Count);
    FGroups[Material].Flag := Flag;
    for I := 0 to 3 do
    begin
      FGroups[Material].Quads[FGroups[Material].Count - 1].Indices[I] := Value.Indices[I];
      FGroups[Material].Quads[FGroups[Material].Count - 1].TexPoints[I] := Value.TexPoints[I];
      FGroups[Material].Quads[FGroups[Material].Count - 1].TexPoints2[I] := Value.TexPoints2[I];
    end;
  end;
end;

{ 0x81AB9C: appends a vertex }
procedure TXHeightFieldCacheInfo.Sub_0081AB9C(const Value: TCacheCell);
var
  C: TCacheCell;
begin
  C := Value;
  Inc(FVertexCount);
  if Length(FVertices) < FVertexCount then
    SetLength(FVertices, FVertexCount + 100);
  GeomSetVector(FVertices[FVertexCount - 1].Position, C.Position[0], C.Position[1], C.Position[2], 1);
  FVertices[FVertexCount - 1].Color := C.Color;
  FVertices[FVertexCount - 1].Normal := C.Normal;
end;

{ 0x81AC54: the faces of the cell under (X, Y) }
procedure TXHeightFieldCacheInfo.Sub_0081AC54(var Count: Byte; X, Y: Single);
begin
  FOnFaceQuery(FFaces, Count, X, Y);
end;

{ 0x81AC70: the library material Index has a second texture }
function TXHeightFieldCacheInfo.Sub_0081AC70(Index: Integer): Boolean;
begin
  Result := TOSWLibMaterial(FOwner.FMaterialLibrary.Materials.Items[Index]).Texture2Name <> '';
end;

{ 0x81AC98: prepares the cache for a frame of the multi-material pass }
procedure TXHeightFieldCacheInfo.Sub_0081AC98(Size: Integer; StepX, StepY: Single);
var
  I, N: Integer;
  L: TPersistentObjectList;
begin
  FStepX := StepX;
  FStepY := StepY;
  FInvStepX := 1 / StepX;
  FInvStepY := 1 / StepY;
  FLineLength := Size;
  FLineLength := Size + 3;
  if Length(FCells) < FLineLength then
  begin
    for I := 0 to Length(FCells) - 1 do
      FCells[I] := nil;
    SetLength(FCells, FLineLength, FLineLength);
  end;
  N := FOwner.FMaterialLibrary.Materials.Count;
  if FGroupLists.Count < N then
  begin
    FGroupLists.Clean;
    FGroupLists.SetCount(N);
    for I := 0 to FGroupLists.Count - 1 do
      FGroupLists.Put(I, nil);
  end;
  for I := FOwner.FMaterialLibrary.Materials.Count - 1 downto 0 do
  begin
    if FGroupLists.Get(I) = nil then
    begin
      L := TPersistentObjectList.Create;
      FGroupLists.Put(I, L);
      TPersistentObjectList(FGroupLists.Get(I)).OwnsItems := False;
    end
    else
      TPersistentObjectList(FGroupLists.Get(I)).Clear;
  end;
  FSectorList.Clear;
end;

{ 0x81ADF8: prepares the cache for a frame of the single-material pass }
procedure TXHeightFieldCacheInfo.Sub_0081ADF8(Size: Integer; StepX, StepY: Single);
var
  I: Integer;
begin
  FStepX := StepX;
  FStepY := StepY;
  FInvStepX := 1 / StepX;
  FInvStepY := 1 / StepY;
  FLineLength := Size;
  FLineLength := Size + 3;
  if Length(FCells) < FLineLength then
  begin
    for I := 0 to Length(FCells) - 1 do
      FCells[I] := nil;
    SetLength(FCells, FLineLength, FLineLength);
  end;
  FSectorList.Clear;
end;

{ 0x81AE94: the column range of the sector being built }
procedure TXHeightFieldCacheInfo.Sub_0081AE94(Column: Integer; MinX, MaxX: Single);
begin
  FColumn := Column;
  FMinX := MinX;
  FMaxX := MaxX;
end;

{ 0x81AEAC: the row range of the sector being built; resets the vertex and material buckets }
procedure TXHeightFieldCacheInfo.Sub_0081AEAC(Row: Integer; MinY, MaxY: Single);
var
  I: Integer;
begin
  FRow := Row;
  FMinY := MinY;
  FMaxY := MaxY;
  FVertexCount := 0;
  FGroupCount := 0;
  FGroupCount := FOwner.FMaterialLibrary.Materials.Count;
  if Length(FGroups) < FOwner.FMaterialLibrary.Materials.Count then
    SetLength(FGroups, FOwner.FMaterialLibrary.Materials.Count);
  for I := 0 to FOwner.FMaterialLibrary.Materials.Count - 1 do
  begin
    FGroups[I].Material := I;
    FGroups[I].Count := 0;
  end;
end;

{ 0x81AF84 }
function TXHeightFieldCacheInfo.Sub_0081AF84(Index: Integer): TCacheCellsLine;
begin
  Result := FCells[Index];
end;

end.
