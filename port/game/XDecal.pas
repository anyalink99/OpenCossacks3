unit XDecal;
{$I oc3.inc}

{ The terrain decals of the native unit XDecal (RTTI/IDR unit name): TXDecal (VMT 0x809788, parent
  OSWScene.TOSWCustomSceneObject, size 0x158), TXDecalItem (0x809BC0, parent TCollectionItem, size 0x14),
  TXDecalCollection (0x809CB0, parent TCollection, size 0x28) and TXDecalManager (0x809DF0, parent TObject, size
  0x24). Ported from this repository's decomp/ recovery (the XDecal source revision of BuildList and the carrier
  bodies of the bundle) and the disassembly of decomp/game-g/cossacks.exe (image base 0x400000).

  Virtual slots of TXDecal (VMT offset: own body / introducing body; an override keeps the name of the slot's
  introducing method, see port/game/OSWScene.pas):
    $08 Assign 0x80A0A8            $2C Create 0x809EF8
    $48 Blended 0x80A2E4 / 0x4C99EC         $54 AxisAlignedDimensionsUnscaled 0x80B074 / 0x4CA690
    $90 BuildList 0x80A66C / 0x4C9A0C       $98 DoRender 0x80A2E8 / 0x4CBF58
    $A0 StructureChanged 0x80B200 / 0x4CB85C  $A8 TransformationChanged 0x80B1E8 / 0x4CB8DC

  The decal manager's SaveToStream/LoadFromStream (0x80CA70 / 0x80CA1C) and the decal's stream routines
  (0x80B5C0 / 0x80B358) are part of the map/save format: they keep the native field order, sizes and read/write
  order byte for byte. Routines without a native name are Sub_<VA8>. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWScene, OSWTexture, OSWSerializer,
  OSWGraph, XHeightField, XMaterialLibraryInterface, XShaderLOD;

type
  TXDecalManager = class;
  TXDecalCollection = class;

  TXDecal = class(TOSWCustomSceneObject)
  public { f5: private in the native class; read and written by XBehaviours }
    FName: AnsiString;                            { A8 }
    FHeightField: TXHeightField;                  { AC }
    FWidth: Single;                               { B0 }
    FHeight: Single;                              { B4 }
    FTexOffset: TAffineVector;                    { B8 }
    FScale: TAffineVector;                        { C4 }
    FTexScale: TAffineVector;                     { D0 }
    FCenter: TAffineVector;                       { DC }
    FTexRollAngle: Single;                        { E8 }
    FTexRollSin: Extended;                        { F0 }
    FTexRollCos: Extended;                        { 100 }
    FEpsilon: Single;                             { 10C }
    FTexRotateEnable: Boolean;                    { 110 }
    FTexScaleEnable: Boolean;                     { 111 }
    FTexOffsetEnable: Boolean;                    { 112 }
    FTexOffsetByRotate: Boolean;                  { 113 }
    FTexFlipVertical: Boolean;                    { 114 }
    FSelectionOffset: Single;                     { 118 }
    FSelected: Boolean;                           { 11C }
    FSelectionColor: TVector;                     { 120 }
    FSamplingScaleX: TOSWSamplingScale;           { 130 }
    FSamplingScaleY: TOSWSamplingScale;           { 134 }
    FManager: TXDecalManager;                     { 138 }
    FSummerLibMaterialName: AnsiString;           { 13C }
    FAutumnLibMaterialName: AnsiString;           { 140 }
    FWinterLibMaterialName: AnsiString;           { 144 }
    FSpringLibMaterialName: AnsiString;           { 148 }
    FTriangleCount: Integer;                      { 14C }
    FReserved150: Double;                         { 150 layout-only (no instruction addresses it) }
  public
    constructor Create(AOwner: TComponent); override;                            { 0x809EF8 }
    destructor Destroy; override;                                                { 0x80A05C }
    procedure Assign(Source: TPersistent); override;                             { 0x80A0A8 }
    function Sub_004C99EC: Boolean; override;                                    { 0x80A2E4 Blended }
    function Sub_004CA690: TVector; override;                                    { 0x80B074 AxisAlignedDimensionsUnscaled }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;               { 0x80A66C BuildList }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x80A2E8 DoRender }
    procedure Sub_004CB85C; override;                                            { 0x80B200 StructureChanged }
    procedure Sub_004CB8DC; override;                                            { 0x80B1E8 TransformationChanged }

    procedure SetTexRollAngle(Value: Single);                                    { 0x80A294 }
    function GetTexRollAngle: Single;                                            { 0x80A2D4 }
    procedure Sub_0080B0CC;                                                      { rebuild: season material + shader LOD }
    procedure Sub_0080B208(const V: TAffineVector);                              { set the size scale }
    procedure SetWidth(Value: Single);                                           { 0x80B234 }
    procedure SetHeight(Value: Single);                                          { 0x80B24C }
    procedure SetEpsilon(Value: Single);                                         { 0x80B264 }
    function GetSeasonLibMaterialName: AnsiString;                               { 0x80B27C }
    procedure Sub_0080B358(Stream: TStream);                                     { load from stream }
    procedure Sub_0080B5C0(Stream: TStream);                                     { save to stream }
    function GetFieldA0: TOSWMaterial; inline;

    { aliases by native offset (used by XPattern) }
    property FFieldA0: TOSWMaterial read GetFieldA0;
    property FFieldA8: AnsiString read FName write FName;
    property FFieldB8: Single read FTexOffset[0] write FTexOffset[0];
    property FFieldBC: Single read FTexOffset[1] write FTexOffset[1];
    property FFieldC0: Single read FTexOffset[2] write FTexOffset[2];
    property FFieldD0: Single read FTexScale[0] write FTexScale[0];
    property FFieldD4: Single read FTexScale[1] write FTexScale[1];
    property FFieldD8: Single read FTexScale[2] write FTexScale[2];
    property FField110: Boolean read FTexRotateEnable write FTexRotateEnable;
    property FField111: Boolean read FTexScaleEnable write FTexScaleEnable;
    property FField112: Boolean read FTexOffsetEnable write FTexOffsetEnable;
    property FField113: Boolean read FTexOffsetByRotate write FTexOffsetByRotate;
    property FField13C: AnsiString read FSummerLibMaterialName write FSummerLibMaterialName;
    property FField140: AnsiString read FAutumnLibMaterialName write FAutumnLibMaterialName;
    property FField144: AnsiString read FWinterLibMaterialName write FWinterLibMaterialName;
    property FField148: AnsiString read FSpringLibMaterialName write FSpringLibMaterialName;

    property TexOffset: TAffineVector read FTexOffset write FTexOffset;
    property ScaleFactor: TAffineVector read FScale;
    property TexScale: TAffineVector read FTexScale write FTexScale;
    property Center: TAffineVector read FCenter;
    property SelectionColor: TVector read FSelectionColor write FSelectionColor;
    property SamplingScaleX: TOSWSamplingScale read FSamplingScaleX;
    property SamplingScaleY: TOSWSamplingScale read FSamplingScaleY;
    property Manager: TXDecalManager read FManager write FManager;
    property TriangleCount: Integer read FTriangleCount;
  published
    property Name: AnsiString read FName write FName;
    property HeightField: TXHeightField read FHeightField write FHeightField;
    property Width: Single read FWidth write SetWidth;
    property Height: Single read FHeight write SetHeight;
    property TexRollAngle: Single read GetTexRollAngle write SetTexRollAngle;
    property Epsilon: Single read FEpsilon write SetEpsilon;
    property TexRotateEnable: Boolean read FTexRotateEnable write FTexRotateEnable;
    property TexScaleEnable: Boolean read FTexScaleEnable write FTexScaleEnable;
    property TexOffsetEnable: Boolean read FTexOffsetEnable write FTexOffsetEnable;
    property TexOffsetByRotate: Boolean read FTexOffsetByRotate write FTexOffsetByRotate;
    property TexFlipVertical: Boolean read FTexFlipVertical write FTexFlipVertical;
    property SelectionOffset: Single read FSelectionOffset write FSelectionOffset;
    property Selected: Boolean read FSelected write FSelected;
    property SummerLibMaterialName: AnsiString read FSummerLibMaterialName write FSummerLibMaterialName;
    property AutumnLibMaterialName: AnsiString read FAutumnLibMaterialName write FAutumnLibMaterialName;
    property WinterLibMaterialName: AnsiString read FWinterLibMaterialName write FWinterLibMaterialName;
    property SpringLibMaterialName: AnsiString read FSpringLibMaterialName write FSpringLibMaterialName;
    property SeasonLibMaterialName: AnsiString read GetSeasonLibMaterialName;
  end;

  TXDecalItem = class(TCollectionItem)
  private
    FName: AnsiString;                            { 0C }
    FDecal: TXDecal;                              { 10 }
  public
    constructor Create(Collection: TCollection); override;                       { 0x80B794 }
    destructor Destroy; override;                                                { 0x80B814 }
    procedure Assign(Source: TPersistent); override;                             { 0x80B844 }
    function Sub_0080B878(Struct: TOSWParserStruct): Boolean;                    { load from a parser struct }
  published
    property Name: AnsiString read FName write FName;
    property Decal: TXDecal read FDecal write FDecal;
  end;

  TXDecalCollection = class(TCollection)
  public { read by XResource }
    FFileName: AnsiString;                                    { 18 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface;    { 1C }
    FHeightField: TXHeightField;                              { 20 }
    FManager: TXDecalManager;                                 { 24 }
  public
    constructor Create;                                                          { 0x80BDD8 }
    destructor Destroy; override;                                                { 0x80BE2C }
    procedure Sub_0080BE5C(Source: TPersistent);                                 { static Assign }
    function Sub_0080BE9C: TXDecalItem;                                          { Add }
    function Sub_0080BF3C(const AName: AnsiString): TXDecal;                     { decal of an item by name }
    function Sub_0080BFCC(AParent: TOSWBaseSceneObject; const AName: AnsiString): TXDecal; { new decal from an item }
    procedure Sub_0080C09C(const AFileName: AnsiString);                         { load from a file }
    procedure Sub_0080C0FC(Stream: TStream);                                     { load from a stream }
    property Manager: TXDecalManager read FManager write FManager;
  published
    property FileName: AnsiString read FFileName write FFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property HeightField: TXHeightField read FHeightField write FHeightField;
  end;

  TXDecalManager = class(TObject)
  public { f5: private in the native class; set up by XMap }
    FDecals: TPersistentObjectList;               { 04 }
    Collection: TXDecalCollection;                { 08 }
    Scene: TOSWBaseSceneObject;                   { 0C }
    FMap: TObject;                                { 10 TXMap }
    FShaderLOD0: TXShaderLODList;                 { 14 shader LOD list (shader id -5) }
    FShaderLOD1: TXShaderLODList;                 { 18 shader LOD list (shader id -6) }
    FDecalCounter: Integer;                       { 1C }
    FShaderLODLists: TPersistentObjectList;       { 20 TXShaderLODList per shader id }
  public
    constructor Create;                                                          { 0x80C46C }
    destructor Destroy; override;                                                { 0x80C564 }
    procedure Sub_0080C164;                                                      { create the shader LOD lists }
    procedure Sub_0080C188;                                                      { free the shader LOD lists }
    procedure Sub_0080C1A4;                                                      { clean the shader LOD lists }
    function Sub_0080C1B8(ShaderID: Integer): TXShaderLODList;                   { LOD list of a shader id }
    function GetSeasonType: Byte;                                                { 0x80C260 }
    procedure Sub_0080C274;                                                      { far distances from the materials }
    function Sub_0080C370: Single;                                               { largest far distance }
    procedure Sub_0080C3FC(Value: Single);                                       { set the far distances }
    procedure Sub_0080C5C4;                                                      { clean the decal list }
    function Sub_0080C5D0: TXDecal;                                              { AddNewDecal }
    function Sub_0080C680(const AName: AnsiString): TXDecal;                     { add a decal from a collection item }
    function Sub_0080C728(AParent: TOSWBaseSceneObject; const AName: AnsiString): TXDecal;
    procedure Sub_0080C7D0(ADecal: TObject);                                     { free a decal }
    procedure Sub_0080C7EC(Index: Integer);                                      { free a decal by index }
    procedure Sub_0080C824(ADecal: TObject);                                     { remove a decal }
    procedure Sub_0080C840(Index: Integer);                                      { remove a decal by index }
    function Sub_0080C858(Index: Integer): TXDecal;                              { decal by index }
    function Sub_0080C874(const AName: AnsiString): TXDecal;                     { decal by name }
    function Sub_0080C904(const AName, AMaterialName: AnsiString): TXDecal;      { decal by name and material }
    function Sub_0080C9CC(ADecal: TObject): Integer;                             { index of a decal }
    procedure SetDecalCollection(Value: TXDecalCollection);                      { 0x80C9D8 }
    procedure SetParent(Value: TOSWBaseSceneObject);                             { 0x80C9E4 }
    procedure Sub_0080C9E8;                                                      { rebuild every decal }
    function GetCount: Integer;                                                  { 0x80CA14 }
    procedure Sub_0080CA1C(Stream: TStream);                                     { load from stream }
    procedure Sub_0080CA70(Stream: TStream);                                     { save to stream }
    property Decals: TPersistentObjectList read FDecals;
    property DecalCollection: TXDecalCollection read Collection write SetDecalCollection;
    property Parent: TOSWBaseSceneObject read Scene write SetParent;
    property Map: TObject read FMap write FMap;
    property Count: Integer read GetCount;
    property Items[Index: Integer]: TXDecal read Sub_0080C858; default;
  end;

implementation

uses
  D7Math, OSWOpenGL, OSWGeometry, OSWState, OSWApplicationFileIO, ValueReader, XBaseActor, XLightShader,
  XSpacePartition, XRenderPool, XMap, XSeason;

const
  cNullVector: TAffineVector = (0, 0, 0);              { 0x008F4A98 (OSWGeometry), read through 0x008FC308 }
  cXYZVector: TAffineVector = (1, 1, 1);               { 0x008F4A8C (OSWGeometry), read through 0x008FBA84 }
  cYVector: TAffineVector = (0, 1, 0);                 { 0x008F4A74 (OSWGeometry), read through 0x008FC6BC }
  cNullHmgVector: TVector = (0, 0, 0, 0);              { 0x008F4B04 (OSWGeometry), read through 0x008FBD00 }
  cDecalSelectionColor: TVector = (1, 0, 0, 1);        { 0x008F595C (OSWTexture), read through 0x008FC7BC }

{ ------------------------------------------------------------------------------------------------ TXDecal }

{ 0x809EF8 }
constructor TXDecal.Create(AOwner: TComponent);
begin
  FTexRotateEnable := False;
  FTexScaleEnable := False;
  FTexOffsetEnable := False;
  FTexOffsetByRotate := False;
  FTexFlipVertical := False;
  inherited Create(AOwner);
  FSamplingScaleX := TOSWSamplingScale.Create(nil);
  FSamplingScaleY := TOSWSamplingScale.Create(nil);
  FEpsilon := 0.1;
  FWidth := 4;
  FHeight := 4;
  Position.Sub_00890D00(cNullVector);
  FTexOffset[0] := 0;
  FTexOffset[1] := 0;
  FScale[0] := 1;
  FScale[1] := 1;
  FTexScale[0] := 1;
  FTexScale[1] := 1;
  FTexRollAngle := 0;
  FSelectionOffset := 0.1;
  FSelectionColor := cDecalSelectionColor;
  ObjectStyle := ObjectStyle + [osDirectDraw];
  FSelected := False;
  FName := '';
  FSummerLibMaterialName := '';
  FAutumnLibMaterialName := '';
  FWinterLibMaterialName := '';
  FSpringLibMaterialName := '';
  FTriangleCount := 0;
end;

{ 0x80A05C }
destructor TXDecal.Destroy;
begin
  if FManager <> nil then
    FManager.Sub_0080C824(Self);
  FSamplingScaleX.Free;
  FSamplingScaleY.Free;
  inherited Destroy;
end;

{ 0x80A0A8: no inherited call when Source is a decal }
procedure TXDecal.Assign(Source: TPersistent);
var
  S: TXDecal;
begin
  if Source is TXDecal then
  begin
    S := TXDecal(Source);
    FScale := S.FScale;
    FTexScale := S.FTexScale;
    FTexOffset := S.FTexOffset;
    FCenter := S.FCenter;
    Material.SetMaterialLibrary(S.Material.FMaterialLibrary);
    Material.SetLibMaterialName(S.Material.FLibMaterialName);
    FHeightField := S.FHeightField;
    FTexRotateEnable := S.FTexRotateEnable;
    FTexScaleEnable := S.FTexScaleEnable;
    FTexOffsetEnable := S.FTexOffsetEnable;
    FTexOffsetByRotate := S.FTexOffsetByRotate;
    FTexFlipVertical := S.FTexFlipVertical;
    FSelected := S.FSelected;
    FEpsilon := S.FEpsilon;
    FWidth := S.FWidth;
    FHeight := S.FHeight;
    FTexRollAngle := S.GetTexRollAngle;
    FName := S.FName;
    FSelectionColor := S.FSelectionColor;
    Position.Assign(S.Position);
    FManager := S.FManager;
    FSummerLibMaterialName := S.FSummerLibMaterialName;
    FAutumnLibMaterialName := S.FAutumnLibMaterialName;
    FWinterLibMaterialName := S.FWinterLibMaterialName;
    FSpringLibMaterialName := S.FSpringLibMaterialName;
  end
  else
    inherited Assign(Source);
end;

{ 0x80A294: the sine and cosine of the roll angle are kept as Extended (F0 / 100) }
procedure TXDecal.SetTexRollAngle(Value: Single);
begin
  FTexRollAngle := Value;
  OSWGeometry.Sub_004A6624(OSWGeometry.Sub_004A64E4(Value), FTexRollSin, FTexRollCos);
  Sub_004CB85C;
end;

function TXDecal.GetFieldA0: TOSWMaterial;
begin
  Result := Material;
end;

{ 0x80A2D4 }
function TXDecal.GetTexRollAngle: Single;
begin
  Result := FTexRollAngle;
end;

{ 0x80A2E4 }
function TXDecal.Sub_004C99EC: Boolean;
begin
  Result := False;
end;

{ 0x80A2E8: draws the display list; when selected, a line loop around the decal area }
procedure TXDecal.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Cache: TOSWStateCache;
  X1, Z1, X2, Z2: Single;
  BDepthTest, BBlend, BTexture2D, BAlphaTest, BLighting: Boolean;
  Color: TVector;
begin
  if rci.ignoreMaterials then
    Exit;
  Cache := TOSWStateCache(rci.GLStates);
  if (3 in Cache.SpecialTags) and (Cache.Sub_0088F1A0 <> nil) and
    (TXLightShader(TOSWStateCache(rci.GLStates).Sub_0088F1A0).F90 <> nil) then
    XLightShader.Sub_0085A714(TXLightShader(TOSWStateCache(rci.GLStates).Sub_0088F1A0).F90, rci, Self);
  glCallList(Sub_004C9928(rci));
  Inc(XBaseActor.G008F61FC, FTriangleCount);
  Inc(XBaseActor.G008F6200);
  if not FSelected then
    Exit;
  X1 := -FWidth * FScale[0] * 0.5;
  Z1 := -FHeight * FScale[1] * 0.5;
  X2 := FWidth * FScale[0] * 0.5;
  Z2 := FHeight * FScale[1] * 0.5;
  BDepthTest := stDepthTest in TOSWStateCache(rci.GLStates).States;
  BBlend := stBlend in TOSWStateCache(rci.GLStates).States;
  BTexture2D := stTexture2D in TOSWStateCache(rci.GLStates).States;
  BAlphaTest := stAlphaTest in TOSWStateCache(rci.GLStates).States;
  BLighting := stLighting in TOSWStateCache(rci.GLStates).States;
  glGetFloatv(GL_CURRENT_COLOR, @Color);
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(stDepthTest);
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(stBlend);
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(stTexture2D);
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(stAlphaTest);
  TOSWStateCache(rci.GLStates).Sub_0088EFE8(stLighting);
  glColor4fv(@FSelectionColor);
  glBegin(GL_LINE_LOOP);
  glVertex3f(X1 - FSelectionOffset, FCenter[1] + FEpsilon, Z1 - FSelectionOffset);
  glVertex3f(X1 - FSelectionOffset, FCenter[1] + FEpsilon, Z2 + FSelectionOffset);
  glVertex3f(X2 + FSelectionOffset, FCenter[1] + FEpsilon, Z2 + FSelectionOffset);
  glVertex3f(X2 + FSelectionOffset, FCenter[1] + FEpsilon, Z1 - FSelectionOffset);
  glEnd;
  glColor4fv(@Color);
  TOSWStateCache(rci.GLStates).Sub_0088F0E0(stLighting, BLighting);
  TOSWStateCache(rci.GLStates).Sub_0088F0E0(stAlphaTest, BAlphaTest);
  TOSWStateCache(rci.GLStates).Sub_0088F0E0(stTexture2D, BTexture2D);
  TOSWStateCache(rci.GLStates).Sub_0088F0E0(stBlend, BBlend);
  TOSWStateCache(rci.GLStates).Sub_0088F0E0(stDepthTest, BDepthTest);
end;

{ 0x80A66C BuildList: for every grid point of the decal's area asks the height field for the height, builds the
  normal from four neighbour heights, computes the texture coordinates (flipped by TexFlipVertical), sets the
  texture matrix (rotation by the roll angle, offset, scale) and draws the area as one GL_TRIANGLE_STRIP with the
  front face inverted. Translated from the byte-exact source revision of this repository's decomp/ recovery. }
procedure TXDecal.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  Angle: Single;
  Ht: Single;
  MinX, MinY: Integer;
  W, H: Single;
  TexP: XHeightField.TTexPoint;
  Pos: array of array of TAffineVector;
  Nrm: array of array of TAffineVector;
  Tex: array of array of OSWVectorTypes.TTexPoint;
  Color: TVector;
  MaxX, MaxY: Integer;
  I, J: Integer;
begin
  FTriangleCount := 0;
  if (FHeightField = nil) or rci.ignoreMaterials then
    Exit;
  if FScale[0] <> 0 then
    W := FWidth * FScale[0]
  else
    W := FWidth;
  if FScale[1] <> 0 then
    H := FHeight * FScale[1]
  else
    H := FHeight;
  MinX := OSWGeometry.Sub_004A6AA0(Position.X - W * 0.5);
  MinY := OSWGeometry.Sub_004A6AA0(Position.Z - H * 0.5);
  MaxX := OSWGeometry.Sub_004A6AA0(W * 0.5 + Position.X + 1);
  MaxY := OSWGeometry.Sub_004A6AA0(H * 0.5 + Position.Z + 1);
  SetLength(Pos, MaxY - MinY + 1, MaxX - MinX + 1);
  SetLength(Nrm, MaxY - MinY + 1, MaxX - MinX + 1);
  SetLength(Tex, MaxY - MinY + 1, MaxX - MinX + 1);
  for I := 0 to Length(Pos) - 1 do
    for J := 0 to Length(Pos[I]) - 1 do
    begin
      Pos[I][J] := OSWGeometry.Sub_004A2144(MinX + J, 0, MinY + I);
      FHeightField.OnGetHeight(Pos[I][J][0], -Pos[I][J][2], Pos[I][J][1], Color, TexP);
      Pos[I][J][1] := Pos[I][J][1] + FEpsilon;
      Nrm[I][J] := cYVector;
      FHeightField.OnGetHeight(Pos[I][J][0], -(Pos[I][J][2] + 1), Ht, Color, TexP);
      Nrm[I][J][2] := Pos[I][J][1] - Ht + Nrm[I][J][2];
      FHeightField.OnGetHeight(Pos[I][J][0], -(Pos[I][J][2] - 1), Ht, Color, TexP);
      Nrm[I][J][2] := Ht - Pos[I][J][1] + Nrm[I][J][2];
      FHeightField.OnGetHeight(Pos[I][J][0] + 1, -Pos[I][J][2], Ht, Color, TexP);
      Nrm[I][J][0] := Pos[I][J][1] - Ht + Nrm[I][J][0];
      FHeightField.OnGetHeight(Pos[I][J][0] - 1, -Pos[I][J][2], Ht, Color, TexP);
      Nrm[I][J][0] := Ht - Pos[I][J][1] + Nrm[I][J][0];
      OSWGeometry.Sub_004A328C(Nrm[I][J]);
      if FTexFlipVertical then
      begin
        Tex[I][J].T := (KeepExt(OSWGeometry.Sub_004A2144(MinX + J, 0, MinY + I)[0]) - (Position.X - W * 0.5)) / W;
        Tex[I][J].S := (KeepExt(OSWGeometry.Sub_004A2144(MinX + J, 0, MinY + I)[2]) - (Position.Z - H * 0.5)) / H;
      end
      else
      begin
        Tex[I][J].S := (KeepExt(OSWGeometry.Sub_004A2144(MinX + J, 0, MinY + I)[0]) - (Position.X - W * 0.5)) / W;
        Tex[I][J].T := (KeepExt(OSWGeometry.Sub_004A2144(MinX + J, 0, MinY + I)[2]) - (Position.Z - H * 0.5)) / H;
      end;
    end;
  if FTexRotateEnable then
    Angle := GetTexRollAngle
  else
    Angle := 0;
  if FTexFlipVertical then
    Angle := Angle - 90;
  FCenter := OSWGeometry.Sub_004A2144(Position.X, Pos[Length(Pos) div 2][Length(Pos[0]) div 2][1], Position.Z);
  glMatrixMode(GL_TEXTURE);
  glPushMatrix;
  glLoadIdentity;
  if FTexOffsetByRotate then
  begin
    if FTexRotateEnable or FTexFlipVertical then
    begin
      glTranslated(0.5, 0.5, 0);
      glRotated(Angle, 0, 0, 1);
      glTranslated(-0.5, -0.5, 0);
    end;
    if FTexOffsetEnable then
      glTranslated(FTexOffset[0], FTexOffset[1], 0);
  end
  else
  begin
    if FTexOffsetEnable then
      glTranslated(FTexOffset[0], FTexOffset[1], 0);
    if FTexRotateEnable or FTexFlipVertical then
    begin
      glTranslated(0.5, 0.5, 0);
      glRotated(Angle, 0, 0, 1);
      glTranslated(-0.5, -0.5, 0);
    end;
  end;
  if FTexScaleEnable then
    glScalef(FTexScale[0], FTexScale[1], 0);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glTranslatef(-Position.X, -Position.Y, -Position.Z);
  TOSWStateCache(rci.GLStates).Sub_0088F970;
  glBegin(GL_TRIANGLE_STRIP);
  for I := 0 to Length(Pos) - 2 do
  begin
    for J := 0 to Length(Pos[I]) - 1 do
    begin
      glNormal3fv(@Nrm[I + 1][J]);
      glTexCoord2fv(@Tex[I + 1][J]);
      glVertex3fv(@Pos[I + 1][J]);
      glNormal3fv(@Nrm[I][J]);
      glTexCoord2fv(@Tex[I][J]);
      glVertex3fv(@Pos[I][J]);
    end;
    if I < Length(Pos) - 2 then
    begin
      glVertex3fv(@Pos[I][Length(Pos[I]) - 1]);
      glVertex3fv(@Pos[I + 2][0]);
    end;
  end;
  glEnd;
  TOSWStateCache(rci.GLStates).Sub_0088F99C;
  glPopMatrix;
  glMatrixMode(GL_TEXTURE);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  FTriangleCount := (Length(Pos) - 1) * (Length(Pos[0]) - 1) * 2;
end;

{ 0x80B074: with a height field the decal's half extents and centre height (the fourth component is not
  written, as in the game) }
function TXDecal.Sub_004CA690: TVector;
begin
  if FHeightField <> nil then
  begin
    Result[0] := FWidth * FScale[0] * 0.5;
    Result[1] := FCenter[1];
    Result[2] := FHeight * FScale[1] * 0.5;
  end
  else
    Result := inherited Sub_004CA690;
end;

{ 0x80B0CC: applies the season material and registers the decal's shader LOD list with the space partition }
procedure TXDecal.Sub_0080B0CC;
var
  S: AnsiString;
  L: TXShaderLODList;
  E: TXSpacePartition;
begin
  S := GetSeasonLibMaterialName;
  Material.SetLibMaterialName(S);
  if (Parent is TXSpacePartition) and (Material.FLibMaterial <> nil) then
  begin
    if Material.FLibMaterial.FTag < 0 then
      L := FManager.Sub_0080C1B8(Abs(Material.FLibMaterial.FTag))
    else if (Material.FLibMaterial.GetLibMaterial2 <> nil) or
      (Material.FLibMaterial.FShaderTexEx.Sub_004EEC64 > 0) then
      L := FManager.FShaderLOD1
    else
      L := FManager.FShaderLOD0;
    if L = nil then
      L := FManager.FShaderLOD0;
    E := TXSpacePartition(Parent);
    TXSpaceChild(TagObject).ShaderLODList := TXRenderShaderLODPoolCollection(E.SortedShaderPool).Sub_00546174(L,
      Material.FLibMaterial, E.PoolRenderClampedObjects, 0, 0, 1);
  end;
end;

{ 0x80B1E8 }
procedure TXDecal.Sub_004CB8DC;
begin
  inherited Sub_004CB8DC;
  Sub_004CB85C;
end;

{ 0x80B200 }
procedure TXDecal.Sub_004CB85C;
begin
  inherited Sub_004CB85C;
end;

{ 0x80B208 }
procedure TXDecal.Sub_0080B208(const V: TAffineVector);
begin
  FScale[0] := V[0];
  FScale[1] := V[1];
  FScale[2] := V[2];
  Sub_004CB85C;
end;

{ 0x80B234 }
procedure TXDecal.SetWidth(Value: Single);
begin
  FWidth := Value;
  Sub_004CB85C;
end;

{ 0x80B24C }
procedure TXDecal.SetHeight(Value: Single);
begin
  FHeight := Value;
  Sub_004CB85C;
end;

{ 0x80B264 }
procedure TXDecal.SetEpsilon(Value: Single);
begin
  FEpsilon := Value;
  Sub_004CB85C;
end;

{ 0x80B27C }
function TXDecal.GetSeasonLibMaterialName: AnsiString;
begin
  Result := Material.FLibMaterialName;
  if FManager <> nil then
    if (FManager.GetSeasonType = 0) and (Length(FSummerLibMaterialName) > 0) then
      Result := FSummerLibMaterialName
    else if (FManager.GetSeasonType = 1) and (Length(FAutumnLibMaterialName) > 0) then
      Result := FAutumnLibMaterialName
    else if (FManager.GetSeasonType = 2) and (Length(FWinterLibMaterialName) > 0) then
      Result := FWinterLibMaterialName
    else if (FManager.GetSeasonType = 3) and (Length(FSpringLibMaterialName) > 0) then
      Result := FSpringLibMaterialName;
end;

{ 0x80B358: native stream layout (see Sub_0080B5C0); the roll angle is read raw (its sine/cosine stay) }
procedure TXDecal.Sub_0080B358(Stream: TStream);
var
  V: Single;
begin
  if Stream = nil then
    Exit;
  Stream.Read(FWidth, 4);
  Stream.Read(FHeight, 4);
  Stream.Read(V, 4);
  Position.X := V;
  Stream.Read(V, 4);
  Position.Z := V;
  Stream.Read(V, 4);
  FTexOffset[0] := V;
  Stream.Read(V, 4);
  FTexOffset[1] := V;
  Stream.Read(V, 4);
  FScale[0] := V;
  Stream.Read(V, 4);
  FScale[1] := V;
  Stream.Read(V, 4);
  FTexScale[0] := V;
  Stream.Read(V, 4);
  FTexScale[1] := V;
  Stream.Read(FTexRollAngle, 4);
  Stream.Read(FEpsilon, 4);
  Stream.Read(FTexRotateEnable, 1);
  Stream.Read(FTexScaleEnable, 1);
  Stream.Read(FTexOffsetEnable, 1);
  Stream.Read(FTexOffsetByRotate, 1);
  Stream.Read(FTexFlipVertical, 1);
  Stream.Read(FSelectionColor, 16);
  Material.SetLibMaterialName(ValueReader.Sub_00846A44(Stream));
  FName := ValueReader.Sub_00846A44(Stream);
  FSummerLibMaterialName := ValueReader.Sub_00846A44(Stream);
  FAutumnLibMaterialName := ValueReader.Sub_00846A44(Stream);
  FWinterLibMaterialName := ValueReader.Sub_00846A44(Stream);
  FSpringLibMaterialName := ValueReader.Sub_00846A44(Stream);
  Sub_0080B0CC;
end;

{ 0x80B5C0: Width, Height, Position.X, Position.Z, TexOffset[0..1], Scale[0..1], TexScale[0..1], TexRollAngle,
  Epsilon (Singles), the five texture Booleans (1 byte each), SelectionColor (16 bytes), then the length-prefixed
  strings LibMaterialName, Name, Summer/Autumn/Winter/Spring material names }
procedure TXDecal.Sub_0080B5C0(Stream: TStream);
var
  V: Single;
begin
  if Stream = nil then
    Exit;
  Stream.Write(FWidth, 4);
  Stream.Write(FHeight, 4);
  V := Position.X;
  Stream.Write(V, 4);
  V := Position.Z;
  Stream.Write(V, 4);
  V := FTexOffset[0];
  Stream.Write(V, 4);
  V := FTexOffset[1];
  Stream.Write(V, 4);
  V := FScale[0];
  Stream.Write(V, 4);
  V := FScale[1];
  Stream.Write(V, 4);
  V := FTexScale[0];
  Stream.Write(V, 4);
  V := FTexScale[1];
  Stream.Write(V, 4);
  Stream.Write(FTexRollAngle, 4);
  Stream.Write(FEpsilon, 4);
  Stream.Write(FTexRotateEnable, 1);
  Stream.Write(FTexScaleEnable, 1);
  Stream.Write(FTexOffsetEnable, 1);
  Stream.Write(FTexOffsetByRotate, 1);
  Stream.Write(FTexFlipVertical, 1);
  Stream.Write(FSelectionColor, 16);
  ValueReader.Sub_00846A88(Stream, Material.FLibMaterialName);
  ValueReader.Sub_00846A88(Stream, FName);
  ValueReader.Sub_00846A88(Stream, FSummerLibMaterialName);
  ValueReader.Sub_00846A88(Stream, FAutumnLibMaterialName);
  ValueReader.Sub_00846A88(Stream, FWinterLibMaterialName);
  ValueReader.Sub_00846A88(Stream, FSpringLibMaterialName);
end;

{ -------------------------------------------------------------------------------------------- TXDecalItem }

{ 0x80B794: the decal is created before the inherited constructor adds the item to the collection }
constructor TXDecalItem.Create(Collection: TCollection);
begin
  FDecal := TXDecal.Create(nil);
  FDecal.FManager := TXDecalCollection(Collection).FManager;
  FName := 'DefName';
  inherited Create(Collection);
end;

{ 0x80B814: the decal is destroyed without a nil check }
destructor TXDecalItem.Destroy;
begin
  FDecal.Destroy;
  inherited Destroy;
end;

{ 0x80B844: no inherited call }
procedure TXDecalItem.Assign(Source: TPersistent);
begin
  if Source is TXDecalItem then
  begin
    FName := TXDecalItem(Source).FName;
    FDecal.Assign(TXDecalItem(Source).FDecal);
  end;
end;

{ 0x80B878 }
function TXDecalItem.Sub_0080B878(Struct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  D, M: TOSWParserStruct;
  F: Single;
  B: Boolean;
  V: TVector;
  A: TAffineVector;
  Decal: TXDecal;
begin
  Result := False;
  if Struct = nil then
    Exit;
  S := '';
  Struct.Sub_00895F6C(S, 'name');
  FName := S;
  FDecal.FName := S;
  D := Struct.Sub_008959F8('decal');
  if D <> nil then
  begin
    S := '';
    M := D.Sub_008959F8('material');
    if M <> nil then
      M.Sub_00895F6C(S, 'libmaterialname');
    FDecal.Material.SetLibMaterialName(S);
    FDecal.FSummerLibMaterialName := D.Sub_00896BAC('SummerLibMaterialName', '');
    FDecal.FAutumnLibMaterialName := D.Sub_00896BAC('AutumnLibMaterialName', '');
    FDecal.FWinterLibMaterialName := D.Sub_00896BAC('WinterLibMaterialName', '');
    FDecal.FSpringLibMaterialName := D.Sub_00896BAC('SpringLibMaterialName', '');
    F := 4;
    D.Sub_00895F10(F, 'width');
    FDecal.SetWidth(F);
    F := 4;
    D.Sub_00895F10(F, 'height');
    FDecal.SetHeight(F);
    B := False;
    D.Sub_00895DFC(B, 'selected');
    FDecal.FSelected := B;
    V := cNullHmgVector;
    D.Sub_00896550(V, 'position', 2);
    FDecal.Position.Sub_00890CD0(V);
    A := D.Sub_008974F4('texoffset', cNullVector, 2);
    Decal := FDecal;
    Decal.FTexOffset[0] := A[0];
    Decal.FTexOffset[1] := A[1];
    Decal.FTexOffset[2] := A[2];
    A := D.Sub_008974F4('scalefactor', cXYZVector, 2);
    Decal.Sub_0080B208(A);
    A := D.Sub_008974F4('texscale', cXYZVector, 2);
    FDecal.FTexScale[0] := A[0];
    FDecal.FTexScale[1] := A[1];
    FDecal.FTexScale[2] := A[2];
    F := 0;
    D.Sub_00895F10(F, 'texrollangle');
    FDecal.SetTexRollAngle(F);
    F := 0.01;
    D.Sub_00895F10(F, 'epsilon');
    FDecal.SetEpsilon(F);
    B := True;
    D.Sub_00895DFC(B, 'texrotateenable');
    FDecal.FTexRotateEnable := B;
    B := True;
    D.Sub_00895DFC(B, 'texscaleenable');
    FDecal.FTexScaleEnable := B;
    B := True;
    D.Sub_00895DFC(B, 'texoffsetenable');
    FDecal.FTexOffsetEnable := B;
    B := True;
    D.Sub_00895DFC(B, 'texoffsetbyrotate');
    FDecal.FTexOffsetByRotate := B;
    B := False;
    D.Sub_00895DFC(B, 'texflipvertical');
    FDecal.FTexFlipVertical := B;
  end;
  Result := True;
end;

{ -------------------------------------------------------------------------------------- TXDecalCollection }

{ 0x80BDD8 }
constructor TXDecalCollection.Create;
begin
  FFileName := '';
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  inherited Create(TXDecalItem);
end;

{ 0x80BE2C: the material library interface is destroyed without a nil check }
destructor TXDecalCollection.Destroy;
begin
  FMaterialLibraryInterface.Destroy;
  inherited Destroy;
end;

{ 0x80BE5C: static (the VMT keeps TCollection.Assign) }
procedure TXDecalCollection.Sub_0080BE5C(Source: TPersistent);
begin
  if Source is TXDecalCollection then
  begin
    FMaterialLibraryInterface := TXDecalCollection(Source).FMaterialLibraryInterface;
    FHeightField := TXDecalCollection(Source).FHeightField;
    FFileName := TXDecalCollection(Source).FFileName;
    inherited Assign(Source);
  end;
end;

{ 0x80BE9C }
function TXDecalCollection.Sub_0080BE9C: TXDecalItem;
begin
  Result := TXDecalItem(inherited Add);
  Result.FName := 'DefaultName' + IntToStr(Count - 1);
  if FMaterialLibraryInterface <> nil then
    Result.FDecal.Material.SetMaterialLibrary(FMaterialLibraryInterface.FMaterialLibrary);
  if FHeightField <> nil then
    Result.FDecal.FHeightField := FHeightField;
end;

{ 0x80BF3C }
function TXDecalCollection.Sub_0080BF3C(const AName: AnsiString): TXDecal;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(TXDecalItem(Items[I]).FName, AName) then
    begin
      Result := TXDecalItem(Items[I]).FDecal;
      Break;
    end;
end;

{ 0x80BFCC: the item loop runs on a Byte counter (Byte(Count - 1) + 1 passes, 256 for an empty collection), as
  the game's code does }
function TXDecalCollection.Sub_0080BFCC(AParent: TOSWBaseSceneObject; const AName: AnsiString): TXDecal;
var
  I, N: Byte;
begin
  Result := nil;
  if AParent = nil then
    Exit;
  Result := TXDecal(AParent.Sub_004C9EE4(TXDecal));
  if Result = nil then
    Exit;
  Result.Material.SetMaterialLibrary(FMaterialLibraryInterface.FMaterialLibrary);
  Result.FHeightField := FHeightField;
  {$PUSH}{$R-}{$Q-}
  N := Byte(Count - 1);
  N := Byte(N + 1);
  I := 0;
  repeat
    if CompareStr(TXDecalItem(Items[I]).FName, AName) = 0 then
    begin
      Result.Assign(TXDecalItem(Items[I]).FDecal);
      Result.Sub_0080B0CC;
      Break;
    end;
    I := Byte(I + 1);
    N := Byte(N - 1);
  until N = 0;
  {$POP}
end;

{ 0x80C09C }
procedure TXDecalCollection.Sub_0080C09C(const AFileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_0080C0FC(Stream);
    FFileName := AFileName;
  finally
    Stream.Free;
  end;
end;

{ 0x80C0FC: the parser is not protected by try/finally, as in the game }
procedure TXDecalCollection.Sub_0080C0FC(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Clear;
  for I := 0 to Parser.Sub_0089909C - 1 do
  begin
    Struct := Parser.Sub_008990A4(I);
    Sub_0080BE9C.Sub_0080B878(Struct);
  end;
  Parser.Free;
  FManager.Sub_0080C274;
end;

{ ----------------------------------------------------------------------------------------- TXDecalManager }

{ 0x80C46C }
constructor TXDecalManager.Create;
var
  LOD: TXShaderLOD;
begin
  inherited Create;
  FDecals := TPersistentObjectList.Create;
  FDecals.OwnsItems := False;
  FDecalCounter := 0;
  FMap := nil;
  FShaderLOD0 := TXShaderLODList.Create;
  LOD := FShaderLOD0.Sub_00546B28;
  LOD.ShaderID := -5;
  LOD.ShaderIDIM := -2;
  LOD.MatDisableInIMMode := True;
  LOD.NoRenderInIMMode := True;
  LOD.Sub_00546540(0);
  LOD.Sub_00546568(50);
  FShaderLOD0.Sub_00546C34;
  FShaderLOD1 := TXShaderLODList.Create;
  LOD := FShaderLOD1.Sub_00546B28;
  LOD.ShaderID := -6;
  LOD.ShaderIDIM := -2;
  LOD.MatDisableInIMMode := True;
  LOD.NoRenderInIMMode := True;
  LOD.Sub_00546540(0);
  LOD.Sub_00546568(50);
  FShaderLOD1.Sub_00546C34;
  Sub_0080C164;
end;

{ 0x80C564 }
destructor TXDecalManager.Destroy;
begin
  if Collection <> nil then
  begin
    Collection.Clear;
    Collection.FManager := nil;
  end;
  Sub_0080C5C4;
  FDecals.Free;
  FShaderLOD0.Free;
  FShaderLOD1.Free;
  Sub_0080C188;
  inherited Destroy;
end;

{ 0x80C164 }
procedure TXDecalManager.Sub_0080C164;
begin
  if FShaderLODLists = nil then
  begin
    FShaderLODLists := TPersistentObjectList.Create;
    FShaderLODLists.OwnsItems := False;
  end;
end;

{ 0x80C188 }
procedure TXDecalManager.Sub_0080C188;
begin
  if FShaderLODLists <> nil then
  begin
    Sub_0080C1A4;
    FreeAndNil(FShaderLODLists);
  end;
end;

{ 0x80C1A4 }
procedure TXDecalManager.Sub_0080C1A4;
begin
  if FShaderLODLists <> nil then
    FShaderLODLists.Sub_0089E1A0;
end;

{ 0x80C1B8: a newly made list is returned without being stored in FShaderLODLists (as in the game) }
function TXDecalManager.Sub_0080C1B8(ShaderID: Integer): TXShaderLODList;
var
  I: Integer;
  LOD: TXShaderLOD;
begin
  Result := nil;
  if FShaderLODLists = nil then
    Sub_0080C164;
  for I := 0 to FShaderLODLists.Count - 1 do
    if TXShaderLODList(FShaderLODLists.List^[I]).Sub_00546B54(ShaderID) <> -1 then
    begin
      Result := TXShaderLODList(FShaderLODLists.List^[I]);
      Break;
    end;
  if Result = nil then
  begin
    Result := TXShaderLODList.Create;
    LOD := Result.Sub_00546B28;
    LOD.ShaderID := ShaderID;
    LOD.ShaderIDIM := -2;
    LOD.MatDisableInIMMode := True;
    LOD.NoRenderInIMMode := True;
    LOD.Sub_00546540(0);
    LOD.Sub_00546568(Sub_0080C370);
    Result.Sub_00546C34;
  end;
end;

{ 0x80C260 }
function TXDecalManager.GetSeasonType: Byte;
begin
  if FMap <> nil then
    Result := TXMap(FMap).FSeasonSet.FSeasonIndex
  else
    Result := 0;
end;

{ 0x80C274: the largest material tag of the collection's material library raises the far distances }
procedure TXDecalManager.Sub_0080C274;
var
  I, MaxTag: Integer;
begin
  if Collection = nil then
    Exit;
  MaxTag := 0;
  for I := Collection.FMaterialLibraryInterface.GetCountMaterials - 1 downto 0 do
    if MaxTag < Collection.FMaterialLibraryInterface.Sub_00870B2C(I).FTag then
      MaxTag := Collection.FMaterialLibraryInterface.Sub_00870B2C(I).FTag;
  for I := 0 to FShaderLOD0.Sub_00546B4C - 1 do
    if MaxTag > FShaderLOD0.Sub_00546B1C(I).MaxDist then
      FShaderLOD0.Sub_00546B1C(I).Sub_00546568(MaxTag);
  FShaderLOD0.Sub_00546C34;
  for I := 0 to FShaderLOD1.Sub_00546B4C - 1 do
    if MaxTag > FShaderLOD1.Sub_00546B1C(I).MaxDist then
      FShaderLOD1.Sub_00546B1C(I).Sub_00546568(MaxTag);
  FShaderLOD1.Sub_00546C34;
end;

{ 0x80C370 }
function TXDecalManager.Sub_0080C370: Single;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FShaderLOD0.Sub_00546B4C - 1 do
    if FShaderLOD0.Sub_00546B1C(I).MaxDist > Result then
      Result := FShaderLOD0.Sub_00546B1C(I).MaxDist;
  for I := 0 to FShaderLOD1.Sub_00546B4C - 1 do
    if FShaderLOD1.Sub_00546B1C(I).MaxDist > Result then
      Result := FShaderLOD1.Sub_00546B1C(I).MaxDist;
end;

{ 0x80C3FC }
procedure TXDecalManager.Sub_0080C3FC(Value: Single);
var
  I: Integer;
begin
  for I := 0 to FShaderLOD0.Sub_00546B4C - 1 do
    FShaderLOD0.Sub_00546B1C(I).Sub_00546568(Value);
  FShaderLOD0.Sub_00546C34;
  for I := 0 to FShaderLOD1.Sub_00546B4C - 1 do
    FShaderLOD1.Sub_00546B1C(I).Sub_00546568(Value);
  FShaderLOD1.Sub_00546C34;
end;

{ 0x80C5C4 }
procedure TXDecalManager.Sub_0080C5C4;
begin
  FDecals.Sub_0089E1A0;
end;

{ 0x80C5D0 AddNewDecal }
function TXDecalManager.Sub_0080C5D0: TXDecal;
begin
  Result := nil;
  if Scene = nil then
    Exit;
  Result := TXDecal(Scene.Sub_004C9EE4(TXDecal));
  if Result = nil then
    Exit;
  Result.FManager := Self;
  Result.FName := IntToStr(FDecalCounter);
  Inc(FDecalCounter);
  FDecals.Sub_0089DD90(Result);
  if Collection <> nil then
  begin
    Result.Material.SetMaterialLibrary(Collection.FMaterialLibraryInterface.FMaterialLibrary);
    Result.FHeightField := Collection.FHeightField;
    Result.Sub_0080B0CC;
  end;
end;

{ 0x80C680 }
function TXDecalManager.Sub_0080C680(const AName: AnsiString): TXDecal;
begin
  Result := nil;
  if (Scene = nil) or (Collection = nil) then
    Exit;
  Result := Collection.Sub_0080BFCC(Scene, AName);
  if Result = nil then
    Exit;
  Result.FManager := Self;
  Result.FName := IntToStr(FDecalCounter);
  Inc(FDecalCounter);
  FDecals.Sub_0089DD90(Result);
  Result.Sub_0080B0CC;
end;

{ 0x80C728 }
function TXDecalManager.Sub_0080C728(AParent: TOSWBaseSceneObject; const AName: AnsiString): TXDecal;
begin
  Result := nil;
  if (AParent = nil) or (Collection = nil) then
    Exit;
  Result := Collection.Sub_0080BFCC(AParent, AName);
  if Result = nil then
    Exit;
  Result.FManager := Self;
  Result.FName := IntToStr(FDecalCounter);
  Inc(FDecalCounter);
  FDecals.Sub_0089DD90(Result);
  Result.Sub_0080B0CC;
end;

{ 0x80C7D0 }
procedure TXDecalManager.Sub_0080C7D0(ADecal: TObject);
begin
  Sub_0080C7EC(FDecals.Sub_0089DF38(ADecal));
end;

{ 0x80C7EC }
procedure TXDecalManager.Sub_0080C7EC(Index: Integer);
var
  D: TXDecal;
begin
  if (Index >= 0) and (Index < FDecals.Count) then
  begin
    D := TXDecal(FDecals.List^[Index]);
    D.FManager := nil;
    D.Free;
    FDecals.Sub_0089DE54(Index);
  end;
end;

{ 0x80C824 }
procedure TXDecalManager.Sub_0080C824(ADecal: TObject);
begin
  Sub_0080C840(FDecals.Sub_0089DF38(ADecal));
end;

{ 0x80C840 }
procedure TXDecalManager.Sub_0080C840(Index: Integer);
begin
  if (Index >= 0) and (Index < FDecals.Count) then
    FDecals.Sub_0089DE54(Index);
end;

{ 0x80C858 }
function TXDecalManager.Sub_0080C858(Index: Integer): TXDecal;
begin
  if (Index >= 0) and (Index < FDecals.Count) then
    Result := TXDecal(FDecals.List^[Index])
  else
    Result := nil;
end;

{ 0x80C874 }
function TXDecalManager.Sub_0080C874(const AName: AnsiString): TXDecal;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetCount - 1 do
    if SameText(TXDecal(FDecals.List^[I]).FName, AName) then
    begin
      Result := TXDecal(FDecals.List^[I]);
      Break;
    end;
end;

{ 0x80C904: an empty name or material name matches every decal }
function TXDecalManager.Sub_0080C904(const AName, AMaterialName: AnsiString): TXDecal;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetCount - 1 do
  begin
    if (AName <> '') and not SameText(TXDecal(FDecals.List^[I]).FName, AName) then
      Continue;
    if (AMaterialName <> '') and
      not SameText(TXDecal(FDecals.List^[I]).Material.FLibMaterialName, AMaterialName) then
      Continue;
    Result := TXDecal(FDecals.List^[I]);
    Break;
  end;
end;

{ 0x80C9CC }
function TXDecalManager.Sub_0080C9CC(ADecal: TObject): Integer;
begin
  Result := FDecals.Sub_0089DF38(ADecal);
end;

{ 0x80C9D8: no nil check }
procedure TXDecalManager.SetDecalCollection(Value: TXDecalCollection);
begin
  Collection := Value;
  Value.FManager := Self;
end;

{ 0x80C9E4 }
procedure TXDecalManager.SetParent(Value: TOSWBaseSceneObject);
begin
  Scene := Value;
end;

{ 0x80C9E8 }
procedure TXDecalManager.Sub_0080C9E8;
var
  I: Integer;
begin
  for I := 0 to GetCount - 1 do
    TXDecal(FDecals.List^[I]).Sub_0080B0CC;
end;

{ 0x80CA14 }
function TXDecalManager.GetCount: Integer;
begin
  Result := FDecals.Count;
end;

{ 0x80CA1C: count (4 bytes), the decals (TXDecal.Sub_0080B358), the name counter (4 bytes) }
procedure TXDecalManager.Sub_0080CA1C(Stream: TStream);
var
  N, I: LongInt;
begin
  Sub_0080C5C4;
  Stream.Read(N, 4);
  for I := N - 1 downto 0 do
    Sub_0080C5D0.Sub_0080B358(Stream);
  Stream.Read(FDecalCounter, 4);
end;

{ 0x80CA70: only the decals with Tag = 0 (not owned by a game object) are written }
procedure TXDecalManager.Sub_0080CA70(Stream: TStream);
var
  N, I: LongInt;
begin
  N := 0;
  for I := 0 to GetCount - 1 do
    if Sub_0080C858(I).Tag = 0 then
      Inc(N);
  Stream.Write(N, 4);
  for I := 0 to GetCount - 1 do
    if Sub_0080C858(I).Tag = 0 then
      Sub_0080C858(I).Sub_0080B5C0(Stream);
  Stream.Write(FDecalCounter, 4);
end;

{ 0x80CB38 / 0x80CB08: the unit's initialization and finalization only count the unit's init counter
  (0x0090521C); nothing to port. }

end.
