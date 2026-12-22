unit XCliff;
{$I oc3.inc}

{ Cliff blocks of the terrain (native unit XCliff, code 0x84EC9C..0x8519EC), translated from the decomp/ recovery
  and the disassembly of decomp/game-g/cossacks.exe: the pattern names of a terrain cell (81 level patterns
  'AAAA'..'CCCC' and 32 special H/L patterns), a cliff block (a scene object holding the mesh of one pattern,
  bent to the corner heights of its cell), a block set (the blocks of every pattern plus the client blocks bent
  to other heights), the set library, and the proxies the terrain data renders cliffs and water cells with. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture, OSWVectorFileObjects, XMaterialLibraryInterface,
  XWater;

const
  cXCliffPatternCount = 113;

type
  { a cell's cliff pattern (12 bytes, reset by 0x84F1C0, decoded by 0x84F218) }
  TXCliffPattern = packed record
    Corners: array[0..3] of Byte;                { 00 corner levels 0..2 }
    Flags: array[0..3] of Byte;                  { 04 }
    F08: Byte;                                   { 08 }
    F09: Byte;                                   { 09 }
    BlockIndex: ShortInt;                        { 0A }
    Mode: Byte;                                  { 0B }
  end;

  { the levels of the four cell corners, read column-major by 0x84ECE0 }
  TXCliffLevels = array[0..1, 0..1] of Byte;

  TXCliffBlockSetLibrary = class;

  { one cliff block (VMT 0x84E308, size 0x10C) }
  TXCliffBlock = class(TOSWBaseSceneObject)
  public
    FLoaded: Boolean;                             { A0 }
    FMesh: TOSWBaseMesh;                          { A4 }
    FMeshScale: TVector;                          { A8 }
    FMeshOffset: TVector;                         { B8 }
    FCornerHeights: TVector;                      { C8 }
    FHeightDelta: TVector;                        { D8 }
    FLibMatName: String;                          { E8 }
    FMaterialLibrary: TOSWMaterialLibrary;        { EC }
    FIDString: String;                            { F0 }
    FSceneOwner: TComponent;                      { F4 }
    FPath: String;                                { F8 }
    FCountOfClients: Integer;                     { FC }
    FMarginX: Single;                             { 100 }
    FMarginY: Single;                             { 104 }
    FMarginZ: Single;                             { 108 }
    procedure dep_0084F628(const Value: String);                    { SetPath }
    procedure dep_0084F710(const Value: String);                    { SetLibMatName }
    procedure dep_0084F740(Value: TOSWMaterialLibrary);              { SetMaterialLibrary }
    function dep_0084F774: Single;                                   { GetHeight }
    constructor Create(AOwner: TComponent); override;                { 0x84F2C4 }
    destructor Destroy; override;                                    { 0x84F3B8 }
    procedure Assign(Source: TPersistent); override;                 { 0x84F3F0 }
    procedure Sub_0084F4F8;                                          { load the mesh }
    procedure Sub_0084F5F8;                                          { unload: clear the mesh objects }
    procedure Sub_0084F640(const Value: TVector);                    { SetCornerHeights }
    procedure Sub_0084F690(const Value: TVector);                    { SetScale (no zero component) }
    procedure Sub_0084F6E8(const Value: TVector);                    { SetOffset }
    procedure Sub_0084F83C;                                          { widen the mesh by the margins }
    procedure Sub_0084FA40;                                          { bend the mesh by the height delta }
  published
    property Mesh: TOSWBaseMesh read FMesh;
    property LibMatName: String read FLibMatName write dep_0084F710;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_0084F740;
    property IDString: String read FIDString write FIDString;
    property Loaded: Boolean read FLoaded write FLoaded;
    property Path: String read FPath write dep_0084F628;
    property Height: Single read dep_0084F774;
    property CountOfClients: Integer read FCountOfClients write FCountOfClients;
  end;

  { the blocks of every pattern (VMT 0x84E5DC, size 0x440) }
  TXCliffBlockSet = class(TObject)
  public
    FFileName: String;                                              { 04 }
    FBlocks: array[0..cXCliffPatternCount - 1] of array of TXCliffBlock; { 08 }
    FClients: array[0..cXCliffPatternCount - 1] of array of TList;  { 1CC client blocks (other corner heights) }
    FName: String;                                                  { 390 CliffBlockSetName }
    FSummerLibMatName: String;                                      { 394 }
    FAutumnLibMatName: String;                                      { 398 }
    FWinterLibMatName: String;                                      { 39C }
    FSpringLibMatName: String;                                      { 3A0 }
    FCliffBlockSetLibrary: TXCliffBlockSetLibrary;                  { 3A4 }
    FMaterialLibrary: TOSWMaterialLibrary;                          { 3A8 }
    FModified: Boolean;                                             { 3AC }
    FOwnerObject: TOSWBaseSceneObject;                              { 3B0 }
    FLoaded: Boolean;                                               { 3B4 }
    FBScale: Single;                                                { 3B8 }
    FCScale: Single;                                                { 3BC }
    FMarginX: Single;                                               { 3C0 }
    FMarginY: Single;                                               { 3C4 }
    FMarginZ: Single;                                               { 3C8 }
    FBlockCounts: array[0..cXCliffPatternCount - 1] of Byte;        { 3CC }
    constructor Create(AOwner: TOSWBaseSceneObject);                 { 0x84FC68 }
    destructor Destroy; override;                                    { 0x84FE4C }
    procedure Sub_0084FCE4;                                          { create the blocks }
    function GetCurrentLibMatName: String;                           { 0x84FDE4 by the season }
    procedure Sub_0084FE78(Source: TXCliffBlockSet);                 { assign }
    procedure Sub_00850060;                                          { clear }
    procedure Sub_0085014C;                                          { load the blocks }
    procedure Sub_008501F0;                                          { unload }
    procedure SetMarginX(Value: Single);                             { 0x8502D4 }
    procedure SetMarginY(Value: Single);                             { 0x8502F8 }
    procedure SetMarginZ(Value: Single);                             { 0x85031C }
    function Sub_00850340(const Name: String; Variant: Byte; const Heights: TVector): TXCliffBlock; { find }
    function Sub_00850420(const Name: String; Variant: Byte; const Heights: TVector): TXCliffBlock; { add a client }
    function Sub_008505D0(const Name: String; Variant: Byte; const Heights: TVector): TXCliffBlock; { get }
    procedure SetCliffBlockSetName(const Value: String);             { 0x85066C }
    procedure SetCurrentLibMatName(const Value: String);             { 0x850684 }
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary);        { 0x85070C }
    property Loaded: Boolean read FLoaded write FLoaded;
  end;

  { the block sets of the resource (VMT 0x84E8D4, size 0x28) }
  TXCliffBlockSetLibrary = class(TList)
  public
    FVersion: Integer;                           { 10 }
    FFileName: String;                           { 14 }
    FOwnerObject: TOSWBaseSceneObject;           { 18 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { 1C }
    FSeasonSetLibrary: TObject;                  { 20 TXSeasonSetLibrary }
    FNULLCliffBlockSet: TObject;                 { 24 TXCliffBlockSet }
    constructor Create(AOwner: TObject);                             { 0x8507A8 }
    destructor Destroy; override;                                    { 0x850804 }
    procedure Sub_0085086C(Source: TXCliffBlockSetLibrary);          { assign }
    function Sub_008508EC(const Name: AnsiString): Integer;          { index by name (=) }
    function Sub_00850934(ASet: TXCliffBlockSet): Integer;           { IndexOf }
    function Sub_0085093C(ASet: TXCliffBlockSet): Boolean;           { add a new set }
    procedure Sub_00850984;                                          { create the NULL set }
    procedure Sub_008509C4;                                          { unload every set }
    procedure Sub_008509EC(Stream: TStream);                         { load a stream }
    procedure Sub_00851184(const FileName: AnsiString);              { load a file }
    procedure Sub_008511D4;                                          { clear the materials }
    procedure Sub_008511E0;                                          { free every set }
    procedure Sub_0085121C(const FileName: AnsiString);              { load the materials }
    function Sub_00851228(const Name: AnsiString): Integer;          { index by name (CompareStr) }
    function Sub_0085127C(const Name: AnsiString): TObject;          { set by name (nil) }
    property NULLCliffBlockSet: TObject read FNULLCliffBlockSet;
  end;

  { the proxy of a cliff block in a terrain cell (VMT 0x84E9E4, size 0xB0) }
  TXCliffProxy = class(TOSWProxyObject)
  public
    constructor Create(AOwner: TComponent); override;                { 0x8512A4 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override; { 0x851340 (nothing) }
    function Sub_004C99EC: Boolean; override;                        { 0x851344 Blended: False }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x8512F0 }
  end;

  { native VMT 0x84EB18 (parent TOSWBaseSceneObject, InstanceSize $B8): the water cell proxy of the terrain data }
  TXWaterProxy = class(TOSWBaseSceneObject)
  public
    FTerrain: TObject;                           { A0 TXTerrain }
    FFlagA4: Boolean;                            { A4 the terrain heights are cached }
    FValueA8: Single;                            { A8 terrain height at the four corners }
    FValueAC: Single;                            { AC }
    FValueB0: Single;                            { B0 }
    FValueB4: Single;                            { B4 }
    constructor Create(AOwner: TComponent); override;                { 0x851378 }
    function GetWaterManager: TXWaterManager;                        { 0x851348 terrain +E0 }
    function GetWaterOffset: Single;                                 { 0x85135C }
    function Sub_004C99EC: Boolean; override;                        { 0x85199C Blended: False }
    function Sub_004CA690: TVector; override;                        { 0x8519A0 (0.5, 0.5, 0.5, 0) }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x8513E8 }
  published
    property Terrain: TObject read FTerrain write FTerrain;
    property WaterManager: TXWaterManager read GetWaterManager;
    property RayCastIntersected: Boolean read FFlagA4 write FFlagA4;
    property WaterOffset: Single read GetWaterOffset;
  end;

const
  { 0x8FA850: the default block count of every pattern }
  cXCliffBlockCounts: array[0..cXCliffPatternCount - 1] of Byte = (
    0, 2, 1, 2, 3, 1, 2, 1, 2, 2, 2, 1, 3, 2, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1,
    2, 2, 1, 2, 0, 0, 1, 0, 0, 1, 1, 1, 1, 0, 0, 1, 0, 0, 2, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1, 0, 0, 1, 0, 0,
    2, 1, 2, 1, 0, 0, 2, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1);

  { 0x8FA8C4: the pattern names (string[5]) }
  cXCliffPatternNames: array[0..cXCliffPatternCount - 1] of string[5] = (
    'AAAA', 'AAAB', 'AAAC', 'AABA', 'AABB', 'AABC', 'AACA', 'AACB', 'AACC',
    'ABAA', 'ABAB', 'ABAC', 'ABBA', 'ABBB', 'ABBC', 'ABCA', 'ABCB', 'ABCC',
    'ACAA', 'ACAB', 'ACAC', 'ACBA', 'ACBB', 'ACBC', 'ACCA', 'ACCB', 'ACCC',
    'BAAA', 'BAAB', 'BAAC', 'BABA', 'BABB', 'BABC', 'BACA', 'BACB', 'BACC',
    'BBAA', 'BBAB', 'BBAC', 'BBBA', 'BBBB', 'BBBC', 'BBCA', 'BBCB', 'BBCC',
    'BCAA', 'BCAB', 'BCAC', 'BCBA', 'BCBB', 'BCBC', 'BCCA', 'BCCB', 'BCCC',
    'CAAA', 'CAAB', 'CAAC', 'CABA', 'CABB', 'CABC', 'CACA', 'CACB', 'CACC',
    'CBAA', 'CBAB', 'CBAC', 'CBBA', 'CBBB', 'CBBC', 'CBCA', 'CBCB', 'CBCC',
    'CCAA', 'CCAB', 'CCAC', 'CCBA', 'CCBB', 'CCBC', 'CCCA', 'CCCB', 'CCCC',
    'HLAA0', 'HLAA1', 'LHAA0', 'LHAA1', 'HLBA0', 'HLBA1', 'LHAB0', 'LHAB1',
    'AAHL0', 'AAHL1', 'AALH0', 'AALH1', 'BAHL0', 'BAHL1', 'ABLH0', 'ABLH1',
    'HALA0', 'HALA1', 'LAHA0', 'LAHA1', 'HBLA0', 'HBLA1', 'LAHB0', 'LAHB1',
    'AHAL0', 'AHAL1', 'ALAH0', 'ALAH1', 'BHAL0', 'BHAL1', 'ALBH0', 'ALBH1');

function Sub_0084EC9C(const Value: AnsiString): Boolean;                    { has 'H' or 'L' }
function Sub_0084ECE0(const Levels: TXCliffLevels): AnsiString;            { 'A'/'B'/'C' per corner }
function Sub_0084ED70(Value: AnsiString): Integer;                          { index of a special pattern }
function Sub_0084F074(A, B, C: Integer): Boolean;
function Sub_0084F088(Value: AnsiString): ShortInt;                         { pattern index of a name }
procedure Sub_0084F1C0(var Pattern: TXCliffPattern);                       { reset }
function Sub_0084F1F0(var Value: Byte): Byte;                               { next base-3 digit }
procedure Sub_0084F218(Code: Byte; var Pattern: TXCliffPattern);           { decode a pattern index }
function Sub_0084F270(const A, B: TVector; Eps: Single): Boolean;          { equal within Eps }

implementation

uses
  D7Compare, D7StrFloat,
  OSWGeometry, OSWVectorLists, OSWApplicationFileIO, OSWSerializer, OSWOpenGL, XMath, XSeason,
  XTerrain, XWaterShader, XBaseActor, XSpacePartition;

{ 0x84EC9C }
function Sub_0084EC9C(const Value: AnsiString): Boolean;
begin
  Result := (Pos('H', Value) > 0) or (Pos('L', Value) > 0);
end;

{ 0x84ECE0 }
function Sub_0084ECE0(const Levels: TXCliffLevels): AnsiString;
var
  I, J: Byte;
begin
  Result := '';
  for I := 0 to 1 do
    for J := 0 to 1 do
      case Levels[J, I] of
        0: Result := Result + 'A';
        1: Result := Result + 'B';
        2: Result := Result + 'C';
      end;
end;

{ 0x84ED70: the four-letter special name and the variant digit }
function Sub_0084ED70(Value: AnsiString): Integer;
var
  C: AnsiChar;
begin
  Result := -1;
  if Length(Value) = 5 then
  begin
    C := Value[5];
    Delete(Value, 5, 1);
    if (C = '0') or (C = '1') then
    begin
      if Value = 'HLAA' then Result := 0
      else if Value = 'LHAA' then Result := 1
      else if Value = 'HLBA' then Result := 2
      else if Value = 'LHAB' then Result := 3
      else if Value = 'AAHL' then Result := 4
      else if Value = 'AALH' then Result := 5
      else if Value = 'BAHL' then Result := 6
      else if Value = 'ABLH' then Result := 7
      else if Value = 'HALA' then Result := 8
      else if Value = 'LAHA' then Result := 9
      else if Value = 'HBLA' then Result := 10
      else if Value = 'LAHB' then Result := 11
      else if Value = 'AHAL' then Result := 12
      else if Value = 'ALAH' then Result := 13
      else if Value = 'BHAL' then Result := 14
      else if Value = 'ALBH' then Result := 15;
      if Result > -1 then
      begin
        Result := Result + Result;
        if C = '1' then Inc(Result);
      end;
    end;
  end;
end;

{ 0x84F074: the native compares C >= B, A >= B and C >= A (0x84F218 passes 0, 80, Code) }
function Sub_0084F074(A, B, C: Integer): Boolean;
begin
  Result := not ((C < B) or (A < B) or (C < A));
end;

{ 0x84F088: 0..80 for the level patterns (first letter most significant), 81.. for the special ones }
function Sub_0084F088(Value: AnsiString): ShortInt;
var
  I, N: Byte;
  Mult: Word;
begin
  Result := -1;
  if (Length(Value) = 4) or (Length(Value) = 5) then
  begin
    Value := UpperCase(Value);
    N := Length(Value);
    for I := 1 to N do
      if not (Value[I] in ['0', '1', 'A', 'B', 'C', 'H', 'L']) then Exit;
    if (Pos('H', Value) < 1) and (Pos('L', Value) < 1) then
    begin
      Result := 0;
      Mult := 1;
      for I := 4 downto 1 do
      begin
        Result := ShortInt(Byte(Result) + Byte((Ord(Value[I]) - Ord('A')) * Mult));
        Mult := Mult * 3;
      end;
    end
    else
    begin
      Result := ShortInt(Sub_0084ED70(Value));
      if Result > -1 then
        Result := ShortInt(Byte(Result) + 81);
    end;
  end;
end;

{ 0x84F1C0 }
procedure Sub_0084F1C0(var Pattern: TXCliffPattern);
begin
  Pattern.Corners[0] := 0;
  Pattern.Corners[1] := 0;
  Pattern.Corners[2] := 0;
  Pattern.Corners[3] := 0;
  Pattern.Flags[0] := 0;
  Pattern.Flags[1] := 0;
  Pattern.Flags[2] := 0;
  Pattern.Flags[3] := 0;
  Pattern.F09 := 0;
  Pattern.F08 := 0;
  Pattern.BlockIndex := -1;
  Pattern.Mode := 0;
end;

{ 0x84F1F0 }
function Sub_0084F1F0(var Value: Byte): Byte;
begin
  Result := Value mod 3;
  Value := Value div 3;
end;

{ 0x84F218 }
procedure Sub_0084F218(Code: Byte; var Pattern: TXCliffPattern);
begin
  if Sub_0084F074(0, 80, Code) then
  begin
    Pattern.Corners[3] := Sub_0084F1F0(Code);
    Pattern.Corners[2] := Sub_0084F1F0(Code);
    Pattern.Corners[1] := Sub_0084F1F0(Code);
    Pattern.Corners[0] := Sub_0084F1F0(Code);
    Pattern.F09 := 0;
    Pattern.F08 := 0;
  end
  else
    Sub_0084F1C0(Pattern);
end;

{ 0x84F270 }
function Sub_0084F270(const A, B: TVector; Eps: Single): Boolean;
var
  I: Byte;
begin
  Result := True;
  for I := 0 to 3 do
    if Result then
      Result := Abs(A[I] - B[I]) < Eps;
end;

{ TXCliffBlock }

{ 0x84F2C4 }
constructor TXCliffBlock.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSceneOwner := AOwner;
  FPath := '';
  FLoaded := False;
  FCountOfClients := 0;
  FIDString := '';
  Sub_004A227C(FCornerHeights, NullVector, 0);
  Sub_004A225C(FMeshScale, 1, 1, 1, 0);
  Sub_004A225C(FMeshOffset, 0, 0, 0, 0);
  Sub_004A227C(FHeightDelta, NullVector, 0);
  FDirection.Sub_00890C10(0, 0, 1);
  FObjectStyle := [osDirectDraw, osNoVisibilityCulling];   { byte 0x84F3B4 = 9 }
  SetVisibilityCulling(vcNone);
  FLibMatName := '';
  FMesh := nil;
end;

{ 0x84F3B8 }
destructor TXCliffBlock.Destroy;
begin
  Sub_0084F5F8;
  FMesh.Free;
  inherited Destroy;
end;

{ 0x84F3F0: the mesh is assigned into the existing one }
procedure TXCliffBlock.Assign(Source: TPersistent);
var
  S: TXCliffBlock;
begin
  inherited Assign(Source);
  if Source is TXCliffBlock then
  begin
    S := TXCliffBlock(Source);
    FLoaded := S.FLoaded;
    FMesh.Assign(S.FMesh);
    Sub_004A229C(FMeshScale, S.FMeshScale);
    Sub_004A229C(FMeshOffset, S.FMeshOffset);
    Sub_004A229C(FCornerHeights, S.FCornerHeights);
    Sub_004A229C(FHeightDelta, S.FHeightDelta);
    FLibMatName := S.FLibMatName;
    FMaterialLibrary := S.FMaterialLibrary;
    FIDString := S.FIDString;
    FSceneOwner := S.FSceneOwner;
    FPath := S.FPath;
    FCountOfClients := S.FCountOfClients;
    FMarginX := S.FMarginX;
    FMarginY := S.FMarginY;
    FMarginZ := S.FMarginZ;
  end;
end;

{ 0x84F4F8: the mesh is created once (a child of the block, rolled by 90 degrees), then bound to the material
  and loaded from the path if the file exists }
procedure TXCliffBlock.Sub_0084F4F8;
begin
  if FLoaded then Exit;
  FLoaded := True;
  if FMesh = nil then
  begin
    FMesh := TOSWBaseMesh.Create(FSceneOwner);
    FMesh.SetVisibilityCulling(vcNone);
    FMesh.ObjectStyle := [];
    FMesh.Sub_004CB27C(90);
    Sub_004C9E8C(FMesh);
  end;
  FMesh.UseMeshMaterials := False;
  FMesh.Material.MaterialLibrary := FMaterialLibrary;
  FMesh.Material.LibMaterialName := FLibMatName;
  FMesh.Scale.Sub_00890CD0(FMeshScale);
  FMesh.Position.Sub_00890CD0(FMeshOffset);
  if Sub_004C3618(FPath) then
    FMesh.Sub_00509408(FPath);
  Sub_0084F83C;
end;

{ 0x84F5F8 }
procedure TXCliffBlock.Sub_0084F5F8;
begin
  if not FLoaded then Exit;
  FLoaded := False;
  if FMesh = nil then Exit;
  FMesh.Sub_00509C98.Clear;
end;

{ 0x84F628 }
procedure TXCliffBlock.dep_0084F628(const Value: String);
begin
  FPath := Value;
end;

{ 0x84F640: the change of the corner heights bends the mesh }
procedure TXCliffBlock.Sub_0084F640(const Value: TVector);
var
  D: TVector;
begin
  if not Sub_004A3830(FCornerHeights, Value) then
  begin
    Sub_004A257C(Value, FCornerHeights, D);
    Sub_004A229C(FHeightDelta, D);
    Sub_004A229C(FCornerHeights, Value);
    Sub_0084FA40;
  end;
end;

{ 0x84F690 }
procedure TXCliffBlock.Sub_0084F690(const Value: TVector);
begin
  if (Value[0] <> 0) and (Value[1] <> 0) and (Value[2] <> 0) then
  begin
    Sub_004A229C(FMeshScale, Value);
    if FMesh <> nil then
      FMesh.Scale.Sub_00890CD0(FMeshScale);
  end;
end;

{ 0x84F6E8 }
procedure TXCliffBlock.Sub_0084F6E8(const Value: TVector);
begin
  Sub_004A229C(FMeshOffset, Value);
  if FMesh <> nil then
    FMesh.Position.Sub_00890CD0(FMeshOffset);
end;

{ 0x84F710 }
procedure TXCliffBlock.dep_0084F710(const Value: String);
begin
  FLibMatName := Value;
  if FMesh <> nil then
    FMesh.Material.LibMaterialName := Value;
end;

{ 0x84F740 }
procedure TXCliffBlock.dep_0084F740(Value: TOSWMaterialLibrary);
begin
  FMaterialLibrary := Value;
  if FMesh <> nil then
  begin
    FMesh.Material.MaterialLibrary := Value;
    FMesh.MaterialLibrary := Value;
  end;
end;

{ 0x84F774: the height of the mesh extents in the block's frame, by the block's Y scale, plus the Z offset;
  1 when not positive }
function TXCliffBlock.dep_0084F774: Single;
var
  Min, Max: TAffineVector;
begin
  Result := 0;
  if FMesh <> nil then
  begin
    FMesh.Sub_00509758(Min, Max);
    Min := Sub_004A4910(Min, Sub_004CC268);
    Max := Sub_004A4910(Max, Sub_004CC268);
    Result := (Max[2] - Min[2]) * FScaling.FCoords[1] + FMeshOffset[2];
  end;
  if NotTrue(Result > 0) then
    Result := 1;
end;

{ 0x84F83C: every vertex scaled by (1 + 2 margin%) and moved by the margin share of the extents }
procedure TXCliffBlock.Sub_0084F83C;
var
  I, J: Integer;
  Min, Max, Size, V: TAffineVector;
  Verts: TAffineVectorList;
begin
  FMesh.Sub_00509758(Min, Max);
  Sub_004A21B4(Size, Sub_004A2504(Max, Min));
  for I := 0 to FMesh.Sub_00509C98.Count - 1 do
    for J := 0 to FMesh.Sub_00509C98.Sub_004FB2F0(I).Vertices.Count - 1 do
    begin
      V := FMesh.Sub_00509C98.Sub_004FB2F0(I).Vertices.Sub_004A9D98(J);
      V[0] := (2 * FMarginZ / 100 + 1) * V[0];
      V[1] := (2 * FMarginX / 100 + 1) * V[1];
      V[2] := (2 * FMarginY / 100 + 1) * V[2];
      V[0] := Size[0] * FMarginZ / 100 + V[0];
      V[1] := V[1] - Size[1] * FMarginX / 100;
      V[2] := V[2] - Size[2] * FMarginY / 100;
      Verts := FMesh.Sub_00509C98.Sub_004FB2F0(I).Vertices;
      Verts.Sub_004A9E64(J, V);
    end;
end;

{ 0x84FA40: the corner height deltas (X..W at the corners (0,0), (1,0), (0,1), (1,1)) span two planes; every
  vertex moves along X by the plane height at its (Y, Z), divided by the mesh's Y scale }
procedure TXCliffBlock.Sub_0084FA40;
var
  PlaneA, PlaneB: TVector;
  P0, P1, P2, P3, Min, Max, Size, Offset, V: TAffineVector;
  HeightScale: Single;
  I, J: Integer;

  { 0x84F9D0 }
  function H(X, Y: Single): Single;
  begin
    if X + Y > 1 then
      Result := -(PlaneB[0] * X + PlaneB[1] * Y + PlaneB[3]) / PlaneB[2]
    else
      Result := -(PlaneA[0] * X + PlaneA[1] * Y + PlaneA[3]) / PlaneA[2];
  end;

begin
  P0 := Sub_004A2188(0, 0, FHeightDelta[0]);
  P1 := Sub_004A2188(1, 0, FHeightDelta[1]);
  P2 := Sub_004A2188(0, 1, FHeightDelta[2]);
  P3 := Sub_004A2188(1, 1, FHeightDelta[3]);
  Sub_004A229C(PlaneA, TVector(Sub_004A5784(P0, P1, P2)));
  Sub_004A229C(PlaneB, TVector(Sub_004A5784(P1, P2, P3)));
  FMesh.Sub_00509758(Min, Max);
  Sub_004A21B4(Size, Sub_004A2504(Max, Min));
  HeightScale := 1 / FMesh.Scale.FCoords[1];
  for I := 0 to FMesh.Sub_00509C98.Count - 1 do
    for J := 0 to FMesh.Sub_00509C98.Sub_004FB2F0(I).Vertices.Count - 1 do
    begin
      Sub_004A21B4(Offset, Sub_004A2504(FMesh.Sub_00509C98.Sub_004FB2F0(I).Vertices.Sub_004A9D98(J), Min));
      V := FMesh.Sub_00509C98.Sub_004FB2F0(I).Vertices.Sub_004A9D98(J);
      FMesh.Sub_00509C98.Sub_004FB2F0(I).Vertices.Sub_004A9F04(J,
        Sub_004A2144(H(V[1], V[2]) * HeightScale, 0, 0), -1);
    end;
  FMesh.Sub_004CB85C;
end;

{ TXCliffBlockSet }

{ 0x84FC68 }
constructor TXCliffBlockSet.Create(AOwner: TOSWBaseSceneObject);
begin
  inherited Create;
  Move(cXCliffBlockCounts, FBlockCounts, SizeOf(FBlockCounts));
  FOwnerObject := AOwner;
  FLoaded := False;
  FMarginX := 0;
  FMarginY := 0;
  FMarginZ := 0;
  Sub_0084FCE4;
end;

{ 0x84FCE4: one block per count (a child of the owner, named by the pattern) with an empty client list }
procedure TXCliffBlockSet.Sub_0084FCE4;
var
  I, J: Integer;
begin
  for I := 0 to cXCliffPatternCount - 1 do
  begin
    SetLength(FBlocks[I], FBlockCounts[I]);
    SetLength(FClients[I], FBlockCounts[I]);
    for J := 0 to FBlockCounts[I] - 1 do
    begin
      FBlocks[I][J] := TXCliffBlock.Create(FOwnerObject);
      FOwnerObject.Sub_004C9E8C(FBlocks[I][J]);
      FBlocks[I][J].FIDString := cXCliffPatternNames[I];
      FClients[I][J] := TList.Create;
    end;
  end;
  FBScale := 0;
  FCScale := 0;
  FName := '';
  FModified := False;
  FFileName := '';
end;

{ 0x84FDE4: by the season of the default season set; '' for another index }
function TXCliffBlockSet.GetCurrentLibMatName: String;
begin
  case TXSeasonSetLibrary(FCliffBlockSetLibrary.FSeasonSetLibrary).GetDefaultSet.FSeasonIndex of
    0: Result := FSummerLibMatName;
    1: Result := FAutumnLibMatName;
    2: Result := FWinterLibMatName;
    3: Result := FSpringLibMatName;
  else
    Result := '';
  end;
end;

{ 0x84FE4C }
destructor TXCliffBlockSet.Destroy;
begin
  Sub_00850060;
  inherited Destroy;
end;

{ 0x84FE78: after the clear the native reads the freed blocks of this set again in Sub_00850420, and takes the
  height delta of the copies from offset $D8 of the source set (FBlocks[52..55]); both kept }
procedure TXCliffBlockSet.Sub_0084FE78(Source: TXCliffBlockSet);
var
  I, J: Integer;
  B, N: TXCliffBlock;
begin
  if Source = nil then Exit;
  Sub_00850060;
  FFileName := Source.FFileName;
  FName := Source.FName;
  FMaterialLibrary := Source.FMaterialLibrary;
  FModified := Source.FModified;
  FOwnerObject := Source.FOwnerObject;
  FLoaded := Source.FLoaded;
  FBScale := Source.FBScale;
  FCScale := Source.FCScale;
  FMarginX := Source.FMarginX;
  FMarginY := Source.FMarginY;
  FMarginZ := Source.FMarginZ;
  for I := 0 to cXCliffPatternCount - 1 do
    for J := 0 to Source.FBlockCounts[I] - 1 do
    begin
      B := Source.FBlocks[I][J];
      N := Sub_00850420(B.FIDString, 1, B.FCornerHeights);
      N.FLoaded := B.FLoaded;
      if (N.FMesh <> nil) and (B.FMesh <> nil) then
        N.FMesh.Assign(B.FMesh);
      Sub_004A229C(N.FMeshScale, B.FMeshScale);
      Sub_004A229C(N.FMeshOffset, B.FMeshOffset);
      Sub_004A229C(N.FCornerHeights, B.FCornerHeights);
      Sub_004A229C(N.FHeightDelta, PVector(PAnsiChar(Source) + $D8)^);
      N.FLibMatName := B.FLibMatName;
      N.FMaterialLibrary := FMaterialLibrary;
      N.FIDString := B.FIDString;
      N.FPath := B.FPath;
      N.FMarginX := B.FMarginX;
      N.FMarginY := B.FMarginY;
      N.FMarginZ := B.FMarginZ;
    end;
end;

{ 0x850060: the blocks and the client blocks leave the owner and are freed (the arrays keep their entries) }
procedure TXCliffBlockSet.Sub_00850060;
var
  I, J, K: Integer;
  C: TXCliffBlock;
begin
  for I := 0 to cXCliffPatternCount - 1 do
    for J := 0 to FBlockCounts[I] - 1 do
    begin
      FOwnerObject.Sub_004CBC20(FBlocks[I][J], False);
      FBlocks[I][J].Free;
      for K := FClients[I][J].Count - 1 downto 0 do
      begin
        C := TXCliffBlock(FClients[I][J][K]);
        FClients[I][J].Delete(K);
        FOwnerObject.Sub_004CBC20(C, False);
        C.Free;
      end;
      FClients[I][J].Free;
    end;
end;

{ 0x85014C }
procedure TXCliffBlockSet.Sub_0085014C;
var
  I, J: Integer;
begin
  FLoaded := True;
  for I := 0 to cXCliffPatternCount - 1 do
    for J := 0 to FBlockCounts[I] - 1 do
    begin
      FBlocks[I][J].Sub_0084F4F8;
      FBlocks[I][J].dep_0084F740(FMaterialLibrary);
      FBlocks[I][J].dep_0084F710(GetCurrentLibMatName);
    end;
end;

{ 0x8501F0: the blocks unload, the client blocks are freed }
procedure TXCliffBlockSet.Sub_008501F0;
var
  I, J, K: Integer;
  C: TXCliffBlock;
begin
  if not FLoaded then Exit;
  FLoaded := False;
  for I := 0 to cXCliffPatternCount - 1 do
    for J := 0 to FBlockCounts[I] - 1 do
    begin
      FBlocks[I][J].Sub_0084F5F8;
      for K := FClients[I][J].Count - 1 downto 0 do
      begin
        C := TXCliffBlock(FClients[I][J][K]);
        FClients[I][J].Delete(K);
        FOwnerObject.Sub_004CBC20(C, False);
        C.Free;
      end;
    end;
end;

{ 0x8502D4 }
procedure TXCliffBlockSet.SetMarginX(Value: Single);
begin
  if Value >= 0 then FMarginX := Value;
end;

{ 0x8502F8 }
procedure TXCliffBlockSet.SetMarginY(Value: Single);
begin
  if Value >= 0 then FMarginY := Value;
end;

{ 0x85031C }
procedure TXCliffBlockSet.SetMarginZ(Value: Single);
begin
  if Value >= 0 then FMarginZ := Value;
end;

{ 0x850340: the block itself for null heights, else the client block with these heights }
function TXCliffBlockSet.Sub_00850340(const Name: String; Variant: Byte; const Heights: TVector): TXCliffBlock;
var
  K, M, J: Integer;
  C: Byte;
begin
  Result := nil;
  K := Sub_0084F088(Name);
  if K < 0 then Exit;
  C := FBlockCounts[K];
  if C = 0 then Exit;
  M := Variant mod C;
  if Sub_0084F270(Heights, NullHmgVector, 0.001) then
    Result := FBlocks[K][M]
  else
    for J := 0 to FClients[K][M].Count - 1 do
      if Sub_0084F270(TXCliffBlock(FClients[K][M][J]).FCornerHeights, Heights, 0.001) then
      begin
        Result := TXCliffBlock(FClients[K][M][J]);
        Break;
      end;
end;

{ 0x850420: a new block (a child of the owner) copying the pattern block and bent to the heights }
function TXCliffBlockSet.Sub_00850420(const Name: String; Variant: Byte; const Heights: TVector): TXCliffBlock;
var
  K: Integer;
  C: Byte;
  B: TXCliffBlock;
begin
  Result := nil;
  if Sub_004A3830(Heights, NullHmgVector) then Exit;
  K := Sub_0084F088(Name);
  if K < 0 then Exit;
  C := FBlockCounts[K];
  if C = 0 then Exit;
  Variant := Variant mod C;
  if C <= Variant then Exit;
  Result := TXCliffBlock.Create(FOwnerObject);
  FOwnerObject.Sub_004C9E8C(Result);
  if (Length(FBlocks[K]) > Variant) and (FBlocks[K][Variant] <> nil) and (FBlocks[K][Variant].FMesh <> nil) then
  begin
    Result.Sub_0084F4F8;
    Result.FMesh.Assign(FBlocks[K][Variant].FMesh);
    Result.dep_0084F740(FBlocks[K][Variant].FMaterialLibrary);
    Result.dep_0084F710(FBlocks[K][Variant].FLibMatName);
  end;
  B := FBlocks[K][Variant];
  Result.FLoaded := B.FLoaded;
  Result.dep_0084F628(B.FPath);
  Result.FIDString := Name;
  Result.Sub_0084F640(Heights);
  Result.FMesh.Material.MaterialLibrary := Result.FMaterialLibrary;
  Result.FMesh.Material.LibMaterialName := Result.FLibMatName;
  FClients[K][Variant].Add(Result);
end;

{ 0x8505D0: find or add; a client block counts its users }
function TXCliffBlockSet.Sub_008505D0(const Name: String; Variant: Byte; const Heights: TVector): TXCliffBlock;
var
  K: Integer;
  C: Byte;
begin
  Result := nil;
  K := Sub_0084F088(Name);
  if K < 0 then Exit;
  C := FBlockCounts[K];
  if C = 0 then Exit;
  Variant := Variant mod C;
  Result := Sub_00850340(Name, Variant, Heights);
  if Result = nil then
    Result := Sub_00850420(Name, Variant, Heights);
  if (Result <> nil) and not Sub_004A3830(Result.FCornerHeights, NullHmgVector) then
    Inc(Result.FCountOfClients);
end;

{ 0x85066C }
procedure TXCliffBlockSet.SetCliffBlockSetName(const Value: String);
begin
  FName := Value;
end;

{ 0x850684 }
procedure TXCliffBlockSet.SetCurrentLibMatName(const Value: String);
var
  I, J, K: Integer;
begin
  for I := 0 to cXCliffPatternCount - 1 do
    for J := 0 to FBlockCounts[I] - 1 do
    begin
      FBlocks[I][J].dep_0084F710(Value);
      for K := 0 to FClients[I][J].Count - 1 do
        TXCliffBlock(FClients[I][J][K]).dep_0084F710(Value);
    end;
end;

{ 0x85070C }
procedure TXCliffBlockSet.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I, J, K: Integer;
begin
  FMaterialLibrary := Value;
  for I := 0 to cXCliffPatternCount - 1 do
    for J := 0 to FBlockCounts[I] - 1 do
    begin
      if FBlocks[I][J] <> nil then
        FBlocks[I][J].dep_0084F740(Value);
      for K := 0 to FClients[I][J].Count - 1 do
        TXCliffBlock(FClients[I][J][K]).dep_0084F740(Value);
    end;
end;

{ TXCliffBlockSetLibrary }

{ 0x8507A8 }
constructor TXCliffBlockSetLibrary.Create(AOwner: TObject);
begin
  inherited Create;
  FOwnerObject := TOSWBaseSceneObject(AOwner);
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  FSeasonSetLibrary := nil;
  Sub_00850984;
end;

{ 0x850804 }
destructor TXCliffBlockSetLibrary.Destroy;
var
  I: Integer;
  S: TObject;
begin
  for I := Count - 1 downto 0 do
  begin
    S := TObject(Items[I]);
    Delete(I);
    S.Free;
  end;
  FNULLCliffBlockSet.Destroy;
  FMaterialLibraryInterface.Destroy;
  inherited Destroy;
end;

{ 0x85086C: each set is added (still unnamed) before it is assigned }
procedure TXCliffBlockSetLibrary.Sub_0085086C(Source: TXCliffBlockSetLibrary);
var
  I: Integer;
  S: TXCliffBlockSet;
begin
  if Source = nil then Exit;
  Sub_008511E0;
  FVersion := Source.FVersion;
  FFileName := Source.FFileName;
  FOwnerObject := Source.FOwnerObject;
  FMaterialLibraryInterface.Sub_008708D4(Source.FMaterialLibraryInterface);
  TXCliffBlockSet(FNULLCliffBlockSet).Sub_0084FE78(TXCliffBlockSet(Source.FNULLCliffBlockSet));
  for I := 0 to Source.Count - 1 do
  begin
    S := TXCliffBlockSet.Create(FOwnerObject);
    Sub_0085093C(S);
    S.Sub_0084FE78(TXCliffBlockSet(Source.Items[I]));
  end;
end;

{ 0x8508EC }
function TXCliffBlockSetLibrary.Sub_008508EC(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if TXCliffBlockSet(Items[I]).FName = Name then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x850934 }
function TXCliffBlockSetLibrary.Sub_00850934(ASet: TXCliffBlockSet): Integer;
begin
  Result := IndexOf(ASet);
end;

{ 0x85093C: a set not in the list under a new name gets the library's materials }
function TXCliffBlockSetLibrary.Sub_0085093C(ASet: TXCliffBlockSet): Boolean;
begin
  Result := False;
  if Sub_00850934(ASet) >= 0 then Exit;
  if Sub_008508EC(ASet.FName) >= 0 then Exit;
  Add(ASet);
  ASet.SetMaterialLibrary(FMaterialLibraryInterface.MaterialLibrary);
  Result := True;
end;

{ 0x850984 }
procedure TXCliffBlockSetLibrary.Sub_00850984;
var
  S: TXCliffBlockSet;
begin
  S := TXCliffBlockSet.Create(FOwnerObject);
  FNULLCliffBlockSet := S;
  S.FCliffBlockSetLibrary := Self;
  S.SetCliffBlockSetName('NULL');
end;

{ 0x8509C4 }
procedure TXCliffBlockSetLibrary.Sub_008509C4;
var
  I: Integer;
begin
  if Self = nil then
    Exit;
  for I := Count - 1 downto 0 do
    TXCliffBlockSet(Items[I]).Sub_008501F0;
end;

{ 0x8509EC: every root is a set: SetName, the '<pattern>Count' overrides (1..255) of the patterns with blocks,
  scales, margins and season materials; its children name a pattern, their children a block index with Path,
  Scale, Offset, direction and up (defaults from the first block met of the pattern); the material name of every
  listed block is cleared }
procedure TXCliffBlockSetLibrary.Sub_008509EC(Stream: TStream);
var
  Doc: TOSWParserEx;
  Root, N2, N3: TOSWParserStruct;
  S: TXCliffBlockSet;
  B: TXCliffBlock;
  Pattern: TXCliffPattern;
  I, J, R, K, M, Last, V: Integer;
  SetName, EmptyName: AnsiString;
  DefScale, DefOffset, DefDirection, DefUp, Vec: TVector;
  Key: string[10];
begin
  Doc := TOSWParserEx.Create;
  if Doc.Sub_0089917C(Stream) then
  begin
    Sub_008511E0;
    for R := 0 to Doc.Sub_0089909C - 1 do
    begin
      Root := Doc.Sub_008990A4(R);
      SetName := Root.Sub_00896BAC('SetName', '');
      S := TXCliffBlockSet.Create(FOwnerObject);
      S.FCliffBlockSetLibrary := Self;
      S.Sub_00850060;
      for I := 0 to cXCliffPatternCount - 1 do
        if cXCliffBlockCounts[I] > 0 then
        begin
          Key := cXCliffPatternNames[I] + 'Count';
          V := Root.Sub_00896A8C(Key, 0);
          if Sub_0050FBA0(V, 1, 255) then
            S.FBlockCounts[I] := V;
        end;
      S.Sub_0084FCE4;
      S.SetCliffBlockSetName(SetName);
      Sub_0085093C(S);
      S.FBScale := Root.Sub_00896B1C('BScale', S.FBScale);
      S.FCScale := Root.Sub_00896B1C('CScale', S.FCScale);
      S.SetMarginX(Root.Sub_00896B1C('MarginX', S.FMarginX));
      S.SetMarginY(Root.Sub_00896B1C('MarginY', S.FMarginY));
      S.SetMarginZ(Root.Sub_00896B1C('MarginZ', S.FMarginZ));
      EmptyName := '';
      S.FSummerLibMatName := Root.Sub_00896BAC('SummerLibMatName', S.FSummerLibMatName);
      EmptyName := '';
      S.FAutumnLibMatName := Root.Sub_00896BAC('AutumnLibMatName', S.FAutumnLibMatName);
      EmptyName := '';
      S.FWinterLibMatName := Root.Sub_00896BAC('WinterLibMatName', S.FWinterLibMatName);
      EmptyName := '';
      S.FSpringLibMatName := Root.Sub_00896BAC('SpringLibMatName', S.FSpringLibMatName);
      if S = nil then Continue;
      S.SetMaterialLibrary(FMaterialLibraryInterface.MaterialLibrary);
      for I := 0 to cXCliffPatternCount - 1 do
        for J := 0 to S.FBlockCounts[I] - 1 do
        begin
          Sub_0084F218(I, Pattern);
          S.FBlocks[I][J].Sub_0084F690(Sub_004A2224(1, 1, 1));
          S.FBlocks[I][J].Sub_0084F6E8(Sub_004A2224(0, 0, 0));
          S.FBlocks[I][J].FMarginX := S.FMarginX;
          S.FBlocks[I][J].FMarginY := S.FMarginY;
          S.FBlocks[I][J].FMarginZ := S.FMarginZ;
          S.SetMaterialLibrary(FMaterialLibraryInterface.MaterialLibrary);
        end;
      Last := -2;
      for I := 0 to Root.Sub_008959B0 - 1 do
      begin
        N2 := Root.Sub_00895D5C(I);
        if N2.Sub_008959B0 <= 0 then Continue;
        K := Sub_0084F088(N2.FName);
        if K <= -1 then Continue;
        for J := 0 to N2.Sub_008959B0 - 1 do
        begin
          N3 := N2.Sub_00895D5C(J);
          M := D7StrToIntDef(N3.FName, -1);
          if not Sub_0050FBA0(M, 0, S.FBlockCounts[K] - 1) then Continue;
          B := S.FBlocks[K][M];
          if K <> Last then
          begin
            B.FIDString := N2.FName;
            Sub_004A229C(DefScale, B.FMeshScale);
            Sub_004A229C(DefOffset, B.FMeshOffset);
            Sub_004A229C(DefDirection, B.Direction.AsVector);
            Sub_004A229C(DefUp, B.Up.AsVector);
            Last := K;
          end;
          B.dep_0084F710(EmptyName);
          B.dep_0084F628(N3.Sub_00896BAC('Path', B.FPath));
          Vec := N3.Sub_00896CD4('Scale', DefScale, 4);
          B.Sub_0084F690(Vec);
          Vec := N3.Sub_00896CD4('Offset', DefOffset, 4);
          B.Sub_0084F6E8(Vec);
          Vec := N3.Sub_00896CD4('direction', DefDirection, 4);
          B.Direction.Sub_00890CD0(Vec);
          Vec := N3.Sub_00896CD4('up', DefUp, 4);
          B.Up.Sub_00890CD0(Vec);
        end;
      end;
    end;
  end;
  Doc.Free;
end;

{ 0x851184 }
procedure TXCliffBlockSetLibrary.Sub_00851184(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(FileName, 0, False);
  try
    Sub_008509EC(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x8511D4 }
procedure TXCliffBlockSetLibrary.Sub_008511D4;
begin
  FMaterialLibraryInterface.Sub_00870AF4;
end;

{ 0x8511E0 }
procedure TXCliffBlockSetLibrary.Sub_008511E0;
var
  I: Integer;
  S: TObject;
begin
  for I := Count - 1 downto 0 do
  begin
    S := TObject(Items[I]);
    Delete(I);
    S.Free;
  end;
  Clear;
end;

{ 0x85121C }
procedure TXCliffBlockSetLibrary.Sub_0085121C(const FileName: AnsiString);
begin
  FMaterialLibraryInterface.Sub_00870B7C(FileName);
end;

{ 0x851228 }
function TXCliffBlockSetLibrary.Sub_00851228(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if (Items[I] <> nil) and (CompareStr(TXCliffBlockSet(Items[I]).FName, Name) = 0) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x85127C }
function TXCliffBlockSetLibrary.Sub_0085127C(const Name: AnsiString): TObject;
var
  I: Integer;
begin
  Result := nil;
  I := Sub_00851228(Name);
  if I > -1 then
    Result := TObject(Items[I]);
end;

{ TXCliffProxy }

{ 0x8512A4 }
constructor TXCliffProxy.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
  FObjectStyle := [osNoVisibilityCulling];   { byte 0x8512EC = 8 }
end;

{ 0x851340 }
procedure TXCliffProxy.Sub_00890850(const ProgressTime: TProgressTimes);
begin
end;

{ 0x851344 }
function TXCliffProxy.Sub_004C99EC: Boolean;
begin
  Result := False;
end;

{ 0x8512F0: the triangle statistics count the master block's mesh }
procedure TXCliffProxy.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  M: TOSWBaseSceneObject;
begin
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  M := MasterObject;
  if (M <> nil) and (TXCliffBlock(M).FMesh <> nil) then
  begin
    Inc(G008F61FC, TXCliffBlock(M).FMesh.Sub_00509C98.Sub_004FB530);
    Inc(G008F6200);
  end;
end;

{ TXWaterProxy }

{ 0x851378 }
constructor TXWaterProxy.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := [osDirectDraw];   { byte 0x8513E4 = 1 }
  FTerrain := nil;
  FFlagA4 := False;
  FValueA8 := 0;
  FValueAC := 0;
  FValueB0 := 0;
  FValueB4 := 0;
end;

{ 0x851348 }
function TXWaterProxy.GetWaterManager: TXWaterManager;
begin
  if FTerrain <> nil then
    Result := TXTerrain(FTerrain).FE0
  else
    Result := nil;
end;

{ 0x85135C }
function TXWaterProxy.GetWaterOffset: Single;
begin
  Result := TXWaterManager(GetWaterManager).Sub_00851CB8;
end;

{ 0x85199C }
function TXWaterProxy.Sub_004C99EC: Boolean;
begin
  Result := False;
end;

{ 0x8519A0 }
function TXWaterProxy.Sub_004CA690: TVector;
begin
  Result[0] := 0.5;
  Result[1] := 0.5;
  Result[2] := 0.5;
  Result[3] := 0;
end;

{ 0x8513E8: the two triangles of the cell at the water level (inside the caller's glBegin): with the depth
  shader an alpha per corner from the water depth over the terrain heights (cached on the first draw), else the
  multitexture coordinates of units 0..2 }
procedure TXWaterProxy.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
type
  { the native passes the 2-float texture point to glMultiTexCoord3fvARB as well (as in XWaterField); the
    third float it reads is the next stack slot }
  TTexPoint3 = packed record
    P: TTexPoint;
    R: Single;
  end;
var
  Water: TXWaterManager;
  Shader: TXWaterShader;
  X, Z, Level, A0, A1, A2, A3: Single;
  T: TTexPoint3;
  V: TAffineVector;

  procedure MultiVertex(VX, VZ: Single; First: Boolean);
  begin
    V := Sub_004A2188(VX, Level, VZ);
    T.P := Sub_004A2130(VX, VZ);
    if First then
    begin
      glMultiTexCoord2fvARB(GL_TEXTURE0_ARB, @T);
      glMultiTexCoord2fvARB(GL_TEXTURE1_ARB, @T);
    end
    else
    begin
      glMultiTexCoord3fvARB(GL_TEXTURE0_ARB, @T);
      glMultiTexCoord3fvARB(GL_TEXTURE1_ARB, @T);
    end;
    glMultiTexCoord3fvARB(GL_TEXTURE2_ARB, @V);
    glVertex3fv(@V);
  end;

begin
  Water := TXWaterManager(GetWaterManager);
  if rci.ignoreMaterials or (Water = nil) then Exit;
  X := Water.Sub_00851C78 * 0.5 + FPosition.FCoords[0] - 0.5;
  Z := Water.Sub_00851C98 * 0.5 + FPosition.FCoords[2] - 0.5;
  Level := Water.Sub_00851CB8 + FPosition.FCoords[1];
  Shader := TXWaterShader(Water.Shader);
  T.R := 0;
  if Shader.Sub_0085600C and Shader.Sub_00855FE0 then
  begin
    if not FFlagA4 then
    begin
      FFlagA4 := True;
      FValueA8 := TXTerrain(FTerrain).Sub_0080FFE0(X, -Z);
      FValueAC := TXTerrain(FTerrain).Sub_0080FFE0(X, -(Z + 1));
      FValueB0 := TXTerrain(FTerrain).Sub_0080FFE0(X + 1, -Z);
      FValueB4 := TXTerrain(FTerrain).Sub_0080FFE0(X + 1, -(Z + 1));
    end;
    A0 := Shader.Sub_00856028(Level - FValueA8);
    A1 := Shader.Sub_00856028(Level - FValueAC);
    A2 := Shader.Sub_00856028(Level - FValueB0);
    A3 := Shader.Sub_00856028(Level - FValueB4);
    glColor4f(A0, 0, 0, 0);
    glVertex3f(X, Level, Z);
    glColor4f(A1, 0, 0, 0);
    glVertex3f(X, Level, Z + 1);
    glColor4f(A2, 0, 0, 0);
    glVertex3f(X + 1, Level, Z);
    glColor4f(A2, 0, 0, 0);
    glVertex3f(X + 1, Level, Z);
    glColor4f(A1, 0, 0, 0);
    glVertex3f(X, Level, Z + 1);
    glColor4f(A3, 0, 0, 0);
    glVertex3f(X + 1, Level, Z + 1);
  end
  else
  begin
    MultiVertex(X, Z, True);
    MultiVertex(X, Z + 1, False);
    MultiVertex(X + 1, Z, True);
    MultiVertex(X + 1, Z, True);
    MultiVertex(X, Z + 1, False);
    MultiVertex(X + 1, Z + 1, False);
  end;
  Inc(G008F61FC, 2);
  Inc(vXSPCounter704);
  Inc(vXSPWaterReflectionCount);
end;

end.
