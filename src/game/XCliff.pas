unit XCliff;
interface
uses OSWOpenGL, OSWState, XWater, Classes, SysUtils, OSWScene, OSWTexture, OSWVectorFileObjects, OSWGeometry, OSWMisc, XMath, OSWSerializer, XMaterialLibraryInterface;
type
  TXCliffBlockSetLibrary = class;

  TXCliffInf = packed record // @size $0D
    Corners: array[0..1, 0..1] of ShortInt; // @offset $00
    Flags: TMatrix2b; // @offset $04
    Level: ShortInt; // @offset $08
    Mode: Byte; // @offset $09
    EdgeX: ShortInt; // @offset $0A
    EdgeY: ShortInt; // @offset $0B
    NeedsUpdate: Boolean; // @offset $0C
  end;

  PXCliffInf = ^TXCliffInf;

  TXCliffBlock = class(TOSWBaseSceneObject) // @size $10C
  public
    procedure DoPoolRender(const Matrix: TMatrix); // @unbound
  public
    FLoaded: Boolean; // @offset $A0
    FMesh: TOSWBaseMesh; // @offset $A4
    MeshScale: TVector; // @offset $A8
    MeshOffset: TVector; // @offset $B8
    CornerHeights: TVector; // @offset $C8
    HeightDelta: TVector; // @offset $D8
    FLibMatName: AnsiString; // @offset $E8
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $EC
    FIDString: AnsiString; // @offset $F0
    SceneOwner: TComponent; // @offset $F4
    FPath: AnsiString; // @offset $F8
    FCountOfClients: Integer; // @offset $FC
    MarginX: Single; // @offset $100
    MarginY: Single; // @offset $104
    MarginZ: Single; // @offset $108
    destructor Destroy; override; // @addr $84F3B8
    procedure Unload; // @addr $84F5F8
    procedure Load; // @addr $84F4F8
    procedure SetPath(const Value: AnsiString); // @addr $84F628
    procedure SetShift(const Value: TVector); // @addr $84F640
    procedure Build; // @addr $84FA40
    procedure SetScale(const Value: TVector); // @addr $84F690
    procedure SetOffset(const Value: TVector); // @addr $84F6E8
    procedure SetLibMatName(const Value: AnsiString); // @addr $84F710
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $84F740
    function GetHeight: Single; // @addr $84F774
    procedure ApplyMargin; // @addr $84F83C
    procedure Assign(Source: TPersistent); override; // @addr $84F3F0 @slot $08
    constructor Create(AOwner: TComponent); override; // @addr $84F2C4 @slot $2C
  published
    property Mesh: TOSWBaseMesh read FMesh;
    property LibMatName: AnsiString read FLibMatName write SetLibMatName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property IDString: AnsiString read FIDString write FIDString;
    property Loaded: Boolean read FLoaded write FLoaded;
    property Path: AnsiString read FPath write SetPath;
    property Height: Single read GetHeight;
    property CountOfClients: Integer read FCountOfClients write FCountOfClients;
  end;

  TVarTable = array[0..112] of Byte;
  TIDString = string[5];
  TIDTable = array[0..112] of TIDString;
  TXCliffBlockSet = class(TObject) // @size $440
  public
    procedure Clear; // @unbound
    procedure ClearUnused; // @unbound
  public
    Path: AnsiString; // @offset $04
    Blocks: array[0..112] of array of TXCliffBlock; // @offset $08
    Instances: array[0..112] of array of TList; // @offset $1CC
    Name: AnsiString; // @offset $390
    FSummerLibMatName: AnsiString; // @offset $394
    FAutumnLibMatName: AnsiString; // @offset $398
    FWinterLibMatName: AnsiString; // @offset $39C
    FSpringLibMatName: AnsiString; // @offset $3A0
    LibraryOwner: TXCliffBlockSetLibrary; // @offset $3A4
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $3A8
    Enabled: Boolean; // @offset $3AC
    SceneOwner: TOSWBaseSceneObject; // @offset $3B0
    FLoaded: Boolean; // @offset $3B4
    ScaleX: Single; // @offset $3B8
    ScaleY: Single; // @offset $3BC
    FMarginX: Single; // @offset $3C0
    FMarginY: Single; // @offset $3C4
    FMarginZ: Single; // @offset $3C8
    VariantCounts: TVarTable; // @offset $3CC
    constructor Create(AOwner: TOSWBaseSceneObject); // @addr $84FC68
    procedure BuildTable; // @addr $84FCE4
    function GetCurrentLibMatName: AnsiString; // @addr $84FDE4
    destructor Destroy; override; // @addr $84FE4C
    procedure Assign(Source: TXCliffBlockSet); // @addr $84FE78
    procedure ClearCliffBlocks; // @addr $850060
    procedure Load; // @addr $85014C
    procedure Unload; // @addr $8501F0
    procedure SetMarginX(Value: Single); // @addr $8502D4
    procedure SetMarginY(Value: Single); // @addr $8502F8
    procedure SetMarginZ(Value: Single); // @addr $85031C
    function FindCliffBlock(const Pattern: AnsiString; Variant: Byte; const Heights: TVector): TXCliffBlock; // @addr $850340
    function AddCliffBlock(const Pattern: AnsiString; Variant: Byte; const Heights: TVector): TXCliffBlock; // @addr $850420
    function GetCliffBlock(const Pattern: AnsiString; Variant: Byte; const Heights: TVector): TXCliffBlock; // @addr $8505D0
    procedure RemoveCliffBlock(Block: TXCliffBlock); // @addr $850668
    procedure SetCliffBlockSetName(const Value: AnsiString); // @addr $85066C
    procedure SetCurrentLibMatName(const Value: AnsiString); // @addr $850684
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $85070C
  published
    property CliffBlockSetName: AnsiString read Name write SetCliffBlockSetName;
    property CurrentLibMatName: AnsiString read GetCurrentLibMatName write SetCurrentLibMatName;
    property SummerLibMatName: AnsiString read FSummerLibMatName write FSummerLibMatName;
    property AutumnLibMatName: AnsiString read FAutumnLibMatName write FAutumnLibMatName;
    property WinterLibMatName: AnsiString read FWinterLibMatName write FWinterLibMatName;
    property SpringLibMatName: AnsiString read FSpringLibMatName write FSpringLibMatName;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read LibraryOwner write LibraryOwner;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property Loaded: Boolean read FLoaded;
    property BScale: Single read ScaleX write ScaleX;
    property CScale: Single read ScaleY write ScaleY;
    property MarginX: Single read FMarginX write SetMarginX;
    property MarginY: Single read FMarginY write SetMarginY;
    property MarginZ: Single read FMarginZ write SetMarginZ;
  end;
  TXCliffBlockSetLibrary = class(TList) // @size $28
  public
    procedure SaveLibMatsToStream(Stream: TStream); // @unbound
    procedure SaveLibMatsToFile(const FileName: AnsiString); // @unbound
    procedure LoadLibMatsFromStream(Stream: TStream); // @unbound
    procedure RemoveSet(const Value: AnsiString); overload; // @unbound
    procedure RemoveSet(Value: TXCliffBlockSet); overload; // @unbound
    procedure DestroyNull; // @unbound
    function GetSetIndex(const Value: AnsiString): Integer; // @addr $851228
    procedure LoadCliffBlockSetsFromStream(Stream: TStream); // @addr $8509EC
  public
    Terrain: TObject; // @offset $10
    Path: AnsiString; // @offset $14
    SceneOwner: TOSWBaseSceneObject; // @offset $18
    Materials: TXMaterialLibraryInterface; // @offset $1C
    Seasons: TObject; // @offset $20
    NullSet: TXCliffBlockSet; // @offset $24
    function IndexOf(const Value: AnsiString): Integer; overload; // @addr $8508EC
    function IndexOf(Value: TXCliffBlockSet): Integer; overload; // @addr $850934 @identity IndexOfSet
    procedure BuildNull; // @addr $850984
    procedure Unload; // @addr $8509C4
    constructor Create(AOwner: TOSWBaseSceneObject); // @addr $8507A8
    destructor Destroy; override; // @addr $850804
    procedure ClearCliffBlockSets; // @addr $8511E0
    function AddSet(Value: TXCliffBlockSet): Boolean; // @addr $85093C
    procedure Assign(Source: TXCliffBlockSetLibrary); // @addr $85086C
    procedure LoadCliffBlockSetsFromFile(const FileName: AnsiString); // @addr $851184
    procedure ClearMaterials; // @addr $8511D4
    procedure LoadLibMatsFromFile(const FileName: AnsiString); // @addr $85121C
    function GetSet(const Value: AnsiString): TXCliffBlockSet; // @addr $85127C
  published
    property SeasonSetLibrary: TObject read Seasons write Seasons;
    property NULLCliffBlockSet: TXCliffBlockSet read NullSet;
  end;

  TXCliffProxy = class(TOSWProxyObject) // @size $B0
  public
    procedure DoPoolRender; // @unbound
    function Blended: Boolean; override; // @addr $851344
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $851340
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $8512F0
    constructor Create(AOwner: TComponent); override; // @addr $8512A4
  end;

  TXWaterProxy = class(TOSWBaseSceneObject) // @size $B8
  public
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $8513E8
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $8519A0 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    constructor Create(AOwner: TComponent); override; // @addr $851378
    function Blended: Boolean; override; // @addr $85199C
    function GetWaterOffset: Single; // @addr $85135C
    function GetWaterManager: TXWaterManager; // @addr $851348
  public
    FTerrain: TObject; // @offset $A0
    HeightsCached: Boolean; // @offset $A4
    Heights: array[0..3] of Single; // @offset $A8
  published
    property Terrain: TObject read FTerrain write FTerrain;
    property WaterManager: TXWaterManager read GetWaterManager;
    property RayCastIntersected: Boolean read HeightsCached write HeightsCached;
    property WaterOffset: Single read GetWaterOffset;
  end;

const
  cCliffVariations: TVarTable = (
    0, 2, 1, 2, 3, 1, 2, 1, 2, 2, 2, 1, 3, 2, 1, 1,
    1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 2, 2, 2, 1, 2, 2,
    1, 1, 1, 1, 2, 2, 1, 2, 0, 0, 1, 0, 0, 1, 1, 1,
    1, 0, 0, 1, 0, 0, 2, 1, 2, 1, 1, 1, 2, 1, 2, 1,
    1, 1, 1, 0, 0, 1, 0, 0, 2, 1, 2, 1, 0, 0, 2, 0,
    0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1); // @addr $8FA850
  IDTable: TIDTable = (
    'AAAA', 'AAAB', 'AAAC', 'AABA', 'AABB', 'AABC', 'AACA', 'AACB',
    'AACC', 'ABAA', 'ABAB', 'ABAC', 'ABBA', 'ABBB', 'ABBC', 'ABCA',
    'ABCB', 'ABCC', 'ACAA', 'ACAB', 'ACAC', 'ACBA', 'ACBB', 'ACBC',
    'ACCA', 'ACCB', 'ACCC', 'BAAA', 'BAAB', 'BAAC', 'BABA', 'BABB',
    'BABC', 'BACA', 'BACB', 'BACC', 'BBAA', 'BBAB', 'BBAC', 'BBBA',
    'BBBB', 'BBBC', 'BBCA', 'BBCB', 'BBCC', 'BCAA', 'BCAB', 'BCAC',
    'BCBA', 'BCBB', 'BCBC', 'BCCA', 'BCCB', 'BCCC', 'CAAA', 'CAAB',
    'CAAC', 'CABA', 'CABB', 'CABC', 'CACA', 'CACB', 'CACC', 'CBAA',
    'CBAB', 'CBAC', 'CBBA', 'CBBB', 'CBBC', 'CBCA', 'CBCB', 'CBCC',
    'CCAA', 'CCAB', 'CCAC', 'CCBA', 'CCBB', 'CCBC', 'CCCA', 'CCCB',
    'CCCC', 'HLAA0', 'HLAA1', 'LHAA0', 'LHAA1', 'HLBA0', 'HLBA1', 'LHAB0',
    'LHAB1', 'AAHL0', 'AAHL1', 'AALH0', 'AALH1', 'BAHL0', 'BAHL1', 'ABLH0',
    'ABLH1', 'HALA0', 'HALA1', 'LAHA0', 'LAHA1', 'HBLA0', 'HBLA1', 'LAHB0',
    'LAHB1', 'AHAL0', 'AHAL1', 'ALAH0', 'ALAH1', 'BHAL0', 'BHAL1', 'ALBH0',
    'ALBH1'); // @addr $8FA8C4

function IsCliffInfRamped(const Pattern: TXCliffInf): Boolean; // @unbound
function CliffInfToIndex(const Pattern: TXCliffInf): Byte; // @unbound
function VectorEpsilonCompare(const A, B: TVector; Tolerance: Single): Integer; // @unbound
function SortCompare(Item1, Item2: Pointer): Integer; // @unbound
function TStringsEquals(A, B: TStrings): Boolean; // @unbound
function IndexToRampedCliff(Index: Byte): TXCliffInf; // @unbound
function IsIDStringRamped(const Name: AnsiString): Boolean; // @addr $84EC9C
function CliffInfToStr(const Pattern: TXCliffInf): AnsiString; // @addr $84ECE0
function RampIDStrToInt(Name: AnsiString): Integer; // @addr $84ED70
function IsInRange(Value, LowBound, HighBound: Integer): Boolean; // @addr $84F074
function StrToIndex(Name: AnsiString): ShortInt; // @addr $84F088
procedure SetNullCliffInf(var Pattern: TXCliffInf); // @addr $84F1C0
procedure IndexToCliffInf(Index: Byte; var Pattern: TXCliffInf); // @addr $84F218
function VectorEpsilonEquals(const A, B: TVector; Tolerance: Single): Boolean; // @addr $84F270

const
  cNullCliffInf: TXCliffInf = (Corners: ((0, 0), (0, 0)); Flags: ((False, False), (False, False)); Level: 0; Mode: 0; EdgeX: -1; EdgeY: 0; NeedsUpdate: False); // @addr $8FAB6C @indirect $8FC820

implementation

uses OSWVectorLists, XSeasonType, XSpacePartition, XSeason, XTerrain, OSWXOpenGL, XBaseActor, OSWApplicationFileIO;

function IsCliffInfRamped(const Pattern: TXCliffInf): Boolean;
var X, Y: Byte;
begin
  for X := 0 to 1 do
    for Y := 0 to 1 do
      if Pattern.Flags[X, Y] then
      begin
        Result := True;
        Exit;
      end;
  Result := False;
end;

{ @routine $84EC9C IsIDStringRamped }
function IsIDStringRamped(const Name: AnsiString): Boolean;
begin
  Result := (Pos('H', Name) > 0) or (Pos('L', Name) > 0);
end;
{ @end $84EC9C }

{ @routine $84ECE0 CliffInfToStr }
function CliffInfToStr(const Pattern: TXCliffInf): AnsiString;
var X, Y: Byte;
begin
  Result := '';
  for Y := 0 to 1 do
    for X := 0 to 1 do
      case Pattern.Corners[X, Y] of
        0: Result := Result + 'A';
        1: Result := Result + 'B';
        2: Result := Result + 'C';
      end;
end;
{ @end $84ECE0 }

function IndexToRampedCliff(Index: Byte): TXCliffInf;

  procedure SetCliffInf(var Pattern: TXCliffInf; A, B, C, D: ShortInt;
    RampA, RampB, RampC, RampD: Boolean);
  begin
    Pattern.Corners[1, 1] := A;
    Pattern.Corners[1, 0] := B;
    Pattern.Corners[0, 1] := C;
    Pattern.Corners[0, 0] := D;
    Pattern.Flags[1, 1] := RampA;
    Pattern.Flags[1, 0] := RampB;
    Pattern.Flags[0, 1] := RampC;
    Pattern.Flags[0, 0] := RampD;
  end;

begin
  case Index of
    0: SetCliffInf(Result, 1, 0, 0, 0, False, True, False, False);
    1: SetCliffInf(Result, 1, 0, 0, 0, False, False, True, False);
    2: SetCliffInf(Result, 0, 1, 0, 0, True, False, False, False);
    3: SetCliffInf(Result, 0, 1, 0, 0, False, False, False, True);
    4: SetCliffInf(Result, 0, 0, 0, 1, False, False, True, False);
    5: SetCliffInf(Result, 0, 0, 0, 1, False, True, False, False);
    6: SetCliffInf(Result, 0, 0, 1, 0, True, False, False, False);
    7: SetCliffInf(Result, 0, 0, 1, 0, False, False, False, True);
    8: SetCliffInf(Result, 1, 1, 0, 0, False, False, False, True);
    9: SetCliffInf(Result, 1, 1, 0, 0, False, False, True, False);
    10: SetCliffInf(Result, 0, 1, 0, 1, True, False, False, False);
    11: SetCliffInf(Result, 0, 1, 0, 1, False, False, True, False);
    12: SetCliffInf(Result, 0, 0, 1, 1, True, False, False, False);
    13: SetCliffInf(Result, 0, 0, 1, 1, False, True, False, False);
    14: SetCliffInf(Result, 1, 0, 1, 0, False, True, False, False);
    15: SetCliffInf(Result, 1, 0, 1, 0, False, False, False, True);
  end;
end;

{ @routine $84ED70 RampIDStrToInt }
function RampIDStrToInt(Name: AnsiString): Integer;
var Variant: AnsiChar;
begin
  Result := -1;
  if Length(Name) = 5 then
  begin
    Variant := Name[5];
    Delete(Name, 5, 1);
    if (Variant = '0') or (Variant = '1') then
    begin
      if Name = 'HLAA' then Result := 0
      else if Name = 'LHAA' then Result := 1
      else if Name = 'HLBA' then Result := 2
      else if Name = 'LHAB' then Result := 3
      else if Name = 'AAHL' then Result := 4
      else if Name = 'AALH' then Result := 5
      else if Name = 'BAHL' then Result := 6
      else if Name = 'ABLH' then Result := 7
      else if Name = 'HALA' then Result := 8
      else if Name = 'LAHA' then Result := 9
      else if Name = 'HBLA' then Result := 10
      else if Name = 'LAHB' then Result := 11
      else if Name = 'AHAL' then Result := 12
      else if Name = 'ALAH' then Result := 13
      else if Name = 'BHAL' then Result := 14
      else if Name = 'ALBH' then Result := 15;
      if Result > -1 then
      begin
        Result := Result shl 1;
        if Variant = '1' then Inc(Result);
      end;
    end;
  end;
end;
{ @end $84ED70 }

{ @routine $84F074 IsInRange }
function IsInRange(Value, LowBound, HighBound: Integer): Boolean;
begin
  Result := (LowBound <= HighBound) and (LowBound <= Value) and (Value <= HighBound);
end;
{ @end $84F074 }

{ @routine $84F088 StrToIndex }
function StrToIndex(Name: AnsiString): ShortInt;
var
  I: Byte;
  Weight: ShortInt;
begin
  Result := -1;
  if (Length(Name) = 4) or (Length(Name) = 5) then
  begin
    Name := AnsiUpperCase(Name);
    for I := 1 to Length(Name) do
      if not (Name[I] in ['A', 'B', 'C', 'L', 'H', '0', '1']) then Exit;
    if (Pos('H', Name) < 1) and (Pos('L', Name) < 1) then
    begin
      Result := 0;
      Weight := 1;
      for I := 4 downto 1 do
      begin
        Result := Result + (Ord(Name[I]) - Ord('A')) * Weight;
        Weight := Weight * 3;
      end;
    end else begin
      Result := RampIDStrToInt(Name);
      if Result > -1 then Result := Result + 81;
    end;
  end;
end;
{ @end $84F088 }

{ @routine $84F1C0 SetNullCliffInf }
procedure SetNullCliffInf(var Pattern: TXCliffInf);
begin
  Pattern.Corners[0, 0] := 0;
  Pattern.Corners[0, 1] := 0;
  Pattern.Corners[1, 0] := 0;
  Pattern.Corners[1, 1] := 0;
  Pattern.Flags[0, 0] := False;
  Pattern.Flags[0, 1] := False;
  Pattern.Flags[1, 0] := False;
  Pattern.Flags[1, 1] := False;
  Pattern.Mode := 0;
  Pattern.Level := 0;
  Pattern.EdgeX := -1;
  Pattern.EdgeY := 0;
end;
{ @end $84F1C0 }

{ @routine $84F218 IndexToCliffInf }
procedure IndexToCliffInf(Index: Byte; var Pattern: TXCliffInf);

  // @nested $84F1F0 ToBase3
  function ToBase3(var Value: Byte): Byte; // @addr $84F1F0
  begin
    Result := Value mod 3;
    Value := Value div 3;
  end;

begin
  if IsInRange(0, 80, Index) then
  begin
    Pattern.Corners[1, 1] := ToBase3(Index);
    Pattern.Corners[1, 0] := ToBase3(Index);
    Pattern.Corners[0, 1] := ToBase3(Index);
    Pattern.Corners[0, 0] := ToBase3(Index);
    Pattern.Mode := 0;
    Pattern.Level := 0;
  end else SetNullCliffInf(Pattern);
end;
{ @end $84F218 }

function CliffInfToIndex(const Pattern: TXCliffInf): Byte;
const
  Corners: array[0..3, 0..1] of Byte = ((1, 1), (0, 1), (1, 0), (0, 0));
var
  I, Weight: Byte;
begin
  Weight := 1;
  Result := 0;
  for I := 0 to 3 do
  begin
    Result := Result + Pattern.Corners[Corners[I, 0], Corners[I, 1]] * Weight;
    Weight := Weight * 3;
  end;
end;

{ @routine $84F270 VectorEpsilonEquals }
function VectorEpsilonEquals(const A, B: TVector; Tolerance: Single): Boolean;
var
  I: Byte;
begin
  Result := True;
  for I := 0 to 3 do
  begin
    if Result then Result := Result and (Abs(A[I] - B[I]) < Tolerance)
    else Break;
  end;
end;
{ @end $84F270 }

function VectorEpsilonCompare(const A, B: TVector; Tolerance: Single): Integer;
var I: Integer; Difference: Single;
begin
  for I := 0 to 3 do
  begin
    Difference := A[I] - B[I];
    if Difference < -0.001 then
    begin
      Result := 1;
      Exit;
    end;
    if Difference > 0.001 then
    begin
      Result := -1;
      Exit;
    end;
    Result := 0;
  end;
end;

function SortCompare(Item1, Item2: Pointer): Integer;
var
  A, B: TVector;
  I: Integer;
  Difference: Single;
begin
  A := TXCliffBlock(Item1).CornerHeights;
  B := TXCliffBlock(Item2).CornerHeights;
  for I := 0 to 3 do
  begin
    Difference := A[I] - B[I];
    if Difference < -0.001 then
    begin
      Result := 1;
      Exit;
    end;
    if Difference > 0.001 then
    begin
      Result := -1;
      Exit;
    end;
    Result := 0;
  end;
end;

function TStringsEquals(A, B: TStrings): Boolean;
var I: Integer;
begin
  Result := False;
  if (A = nil) and (B = nil) then Result := True
  else if Assigned(A) and Assigned(B) then
  begin
    for I := 0 to A.Count - 1 do
      if CompareStr(A[I], B[I]) <> 0 then Exit;
    Result := True;
  end;
end;

{ @routine $84F2C4 TXCliffBlock_Create }
constructor TXCliffBlock.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SceneOwner := AOwner;
  FPath := '';
  Loaded := False;
  CountOfClients := 0;
  IDString := '';
  SetVector(CornerHeights, NullVector, 0);
  SetVector(MeshScale, 1, 1, 1, 0);
  SetVector(MeshOffset, 0, 0, 0, 0);
  SetVector(HeightDelta, NullVector, 0);
  FDirection.SetVector(0, 0, 1);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  SetVisibilityCulling(vcNone);
  FLibMatName := '';
  FMesh := nil;
end;
{ @end $84F2C4 }

{ @routine $84F3B8 TXCliffBlock_Destroy }
destructor TXCliffBlock.Destroy;
begin
  Unload;
  Mesh.Free;
  inherited Destroy;
end;
{ @end $84F3B8 }

{ @routine $84F3F0 TXCliffBlock_Assign }
procedure TXCliffBlock.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXCliffBlock then
    with TXCliffBlock(Source) do
  begin
    Self.Loaded := Loaded;
    Self.Mesh.Assign(Mesh);
    SetVector(Self.MeshScale, MeshScale);
    SetVector(Self.MeshOffset, MeshOffset);
    SetVector(Self.CornerHeights, CornerHeights);
    SetVector(Self.HeightDelta, HeightDelta);
    Self.FLibMatName := LibMatName;
    Self.FMaterialLibrary := MaterialLibrary;
    Self.IDString := IDString;
    Self.SceneOwner := SceneOwner;
    Self.FPath := Path;
    Self.CountOfClients := CountOfClients;
    Self.MarginX := MarginX;
    Self.MarginY := MarginY;
    Self.MarginZ := MarginZ;
  end;
end;
{ @end $84F3F0 }

{ @routine $84F4F8 TXCliffBlock_Load }
procedure TXCliffBlock.Load;
begin
  if Loaded then Exit;
  Loaded := True;
  if Mesh = nil then
  begin
    FMesh := TOSWBaseMesh.Create(SceneOwner);
    Mesh.SetVisibilityCulling(vcNone);
    Mesh.ObjectStyle := [];
    Mesh.Roll(90);
    AddChild(Mesh);
  end;
  Mesh.SetUseMeshMaterials(False);
  Mesh.Material.SetMaterialLibrary(MaterialLibrary);
  Mesh.Material.SetLibMaterialName(LibMatName);
  Mesh.FScale.AsVector := MeshScale;
  Mesh.FPosition.AsVector := MeshOffset;
  if FileStreamExists(Path) then Mesh.LoadFromFile(Path);
  ApplyMargin;
end;
{ @end $84F4F8 }

{ @routine $84F5F8 TXCliffBlock_Unload }
procedure TXCliffBlock.Unload;
begin
  if Loaded then
  begin
    Loaded := False;
    if Assigned(Mesh) then Mesh.GetMeshObjects.Clear;
  end;
end;
{ @end $84F5F8 }

{ @routine $84F628 TXCliffBlock_SetPath }
procedure TXCliffBlock.SetPath(const Value: AnsiString);
begin
  FPath := Value;
end;
{ @end $84F628 }

{ @routine $84F640 TXCliffBlock_SetShift }
procedure TXCliffBlock.SetShift(const Value: TVector);
begin
  if not VectorEquals(CornerHeights, Value) then
  begin
    SetVector(HeightDelta, VectorSubtract(Value, CornerHeights));
    SetVector(CornerHeights, Value);
    Build;
  end;
end;
{ @end $84F640 }

{ @routine $84F690 TXCliffBlock_SetScale }
procedure TXCliffBlock.SetScale(const Value: TVector);
begin
  if (Value[0] <> 0) and (Value[1] <> 0) and (Value[2] <> 0) then
  begin
    SetVector(MeshScale, Value);
    if Assigned(Mesh) then Mesh.FScale.AsVector := MeshScale;
  end;
end;
{ @end $84F690 }

{ @routine $84F6E8 TXCliffBlock_SetOffset }
procedure TXCliffBlock.SetOffset(const Value: TVector);
begin
  SetVector(MeshOffset, Value);
  if Assigned(Mesh) then Mesh.FPosition.AsVector := MeshOffset;
end;
{ @end $84F6E8 }

{ @routine $84F710 TXCliffBlock_SetLibMatName }
procedure TXCliffBlock.SetLibMatName(const Value: AnsiString);
begin
  FLibMatName := Value;
  if Assigned(Mesh) then Mesh.Material.SetLibMaterialName(Value);
end;
{ @end $84F710 }

{ @routine $84F740 TXCliffBlock_SetMaterialLibrary }
procedure TXCliffBlock.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  FMaterialLibrary := Value;
  if Assigned(Mesh) then
  begin
    Mesh.Material.SetMaterialLibrary(Value);
    Mesh.SetMaterialLibrary(Value);
  end;
end;
{ @end $84F740 }

{ @routine $84F774 TXCliffBlock_GetHeight }
function TXCliffBlock.GetHeight: Single;
var Minimum, Maximum: TAffineVector;
begin
  Result := 0;
  if Assigned(Mesh) then
  begin
    Mesh.GetExtents(Minimum, Maximum);
    Minimum := VectorTransform(Minimum, GetMatrix);
    Maximum := VectorTransform(Maximum, GetMatrix);
    Result := (Maximum[2] - Minimum[2]) * FScale.FCoords[1] + MeshOffset[2];
  end;
  if Result <= 0 then Result := 1;
end;
{ @end $84F774 }

{ @routine $84F83C TXCliffBlock_ApplyMargin }
procedure TXCliffBlock.ApplyMargin;
var
  I, J: Integer;
  Minimum, Maximum, Extents, Vertex: TAffineVector;
begin
  Mesh.GetExtents(Minimum, Maximum);
  SetVector(Extents, VectorSubtract(Maximum, Minimum));
  for I := 0 to Mesh.GetMeshObjects.Count - 1 do
    for J := 0 to Mesh.GetMeshObjects.GetMeshObject(I).Vertices.Count - 1 do
    begin
      Vertex := Mesh.GetMeshObjects.GetMeshObject(I).Vertices[J];
      Vertex[0] := Vertex[0] * (1 + 2 * MarginZ / 100);
      Vertex[1] := Vertex[1] * (1 + 2 * MarginX / 100);
      Vertex[2] := Vertex[2] * (1 + 2 * MarginY / 100);
      Vertex[0] := Vertex[0] + Extents[0] * MarginZ / 100;
      Vertex[1] := Vertex[1] - Extents[1] * MarginX / 100;
      Vertex[2] := Vertex[2] - Extents[2] * MarginY / 100;
      Mesh.GetMeshObjects.GetMeshObject(I).Vertices.Put(J, Vertex);
    end;
end;
{ @end $84F83C }

{ @routine $84FA40 TXCliffBlock_Build }
procedure TXCliffBlock.Build;
var
  I, J: Integer;
  Minimum, Maximum, P00, P10, P01, P11, Relative, Vertex: TAffineVector;
  Plane0, Plane1: TVector;
  Extents: TAffineVector;
  InverseScale: Single;
  // @nested $84F9D0 GetZ
  function GetZ(X, Y: Single): Single; // @addr $84F9D0
  begin
    if X + Y <= 1 then Result := -(Plane0[0] * X + Plane0[1] * Y + Plane0[3]) / Plane0[2]
    else Result := -(Plane1[0] * X + Plane1[1] * Y + Plane1[3]) / Plane1[2];
  end;
begin
  SetVector(P00, 0, 0, HeightDelta[0]);
  SetVector(P10, 1, 0, HeightDelta[1]);
  SetVector(P01, 0, 1, HeightDelta[2]);
  SetVector(P11, 1, 1, HeightDelta[3]);
  SetVector(Plane0, PlaneMake(P00, P10, P01));
  SetVector(Plane1, PlaneMake(P10, P01, P11));
  Mesh.GetExtents(Minimum, Maximum);
  SetVector(Extents, VectorSubtract(Maximum, Minimum));
  InverseScale := 1 / Mesh.FScale.FCoords[1];
  for I := 0 to Mesh.GetMeshObjects.Count - 1 do
    for J := 0 to Mesh.GetMeshObjects.GetMeshObject(I).Vertices.Count - 1 do
    begin
      SetVector(Relative, VectorSubtract(Mesh.GetMeshObjects.GetMeshObject(I).Vertices[J], Minimum));
      Vertex := Mesh.GetMeshObjects.GetMeshObject(I).Vertices[J];
      Mesh.GetMeshObjects.GetMeshObject(I).Vertices.CombineItem(J, AffineVectorMake(GetZ(Vertex[1], Vertex[2]) * InverseScale, 0, 0), -1);
    end;
  Mesh.StructureChanged;
end;
{ @end $84FA40 }

procedure TXCliffBlock.DoPoolRender(const Matrix: TMatrix);
var
  Meshes: TMeshObjectList;
  Obj: TMeshObject;
  Group: TFGIndexTexCoordList;
  I, J, K, Index: Integer;
  Vertices, Normals, TexCoords: PAffineVectorArray;
  Indices: PListIntegers;
  WorldMatrix, NormalMatrix: TMatrix;
  Vertex, Normal: TAffineVector;
begin
  WorldMatrix := MatrixMultiply(Mesh.AbsoluteMatrix, Matrix);
  NormalMatrix := Mesh.GetMatrix;
  Meshes := Mesh.GetMeshObjects;
  for I := 0 to Meshes.Count - 1 do
  begin
    Obj := Meshes.GetMeshObject(I);
    Vertices := Obj.Vertices.Data;
    Normals := Obj.Normals.Data;
    for J := 0 to Obj.FaceGroups.Count - 1 do
    begin
      Group := TFGIndexTexCoordList(Obj.FaceGroups.GetFaceGroup(J));
      TexCoords := Group.TexCoords.Data;
      Indices := Group.VertexIndices.Data;
      for K := 0 to Group.VertexIndices.Count - 1 do
      begin
        xglTexCoord2fv(@TexCoords^[K]);
        Index := Indices^[K];
        Normal := VectorTransform(Normals^[Index], NormalMatrix);
        Vertex := VectorTransform(Vertices^[Index], WorldMatrix);
        glNormal3fv(@Normal);
        glVertex3fv(@Vertex);
      end;
      Inc(vMeshesTriangleCount, Group.TriangleCount);
    end;
  end;
end;

{ @routine $84FC68 TXCliffBlockSet_Create }
constructor TXCliffBlockSet.Create(AOwner: TOSWBaseSceneObject);
begin
  inherited Create;
  VariantCounts := cCliffVariations;
  SceneOwner := AOwner;
  FLoaded := False;
  FMarginX := 0;
  FMarginY := 0;
  FMarginZ := 0;
  BuildTable;
end;
{ @end $84FC68 }

{ @routine $84FCE4 TXCliffBlockSet_BuildTable }
procedure TXCliffBlockSet.BuildTable;
var I, J: Integer;
begin
  for I := 0 to 112 do
  begin
    SetLength(Blocks[I], VariantCounts[I]);
    SetLength(Instances[I], VariantCounts[I]);
    for J := 0 to VariantCounts[I] - 1 do
    begin
      Blocks[I][J] := TXCliffBlock.Create(SceneOwner);
      SceneOwner.AddChild(Blocks[I][J]);
      Blocks[I][J].IDString := IDTable[I];
      Instances[I][J] := TList.Create;
    end;
  end;
  ScaleX := 0;
  ScaleY := 0;
  Name := '';
  Enabled := False;
  Path := '';
end;
{ @end $84FCE4 }

{ @routine $84FDE4 TXCliffBlockSet_GetCurrentLibMatName }
function TXCliffBlockSet.GetCurrentLibMatName: AnsiString;
begin
  case TXSeasonSetLibrary(LibraryOwner.Seasons).GetDefaultSet.DefaultIndex of
    stSummer: Result := SummerLibMatName;
    stAutumn: Result := AutumnLibMatName;
    stWinter: Result := WinterLibMatName;
    stSpring: Result := SpringLibMatName;
  end;
end;
{ @end $84FDE4 }

{ @routine $84FE4C TXCliffBlockSet_Destroy }
destructor TXCliffBlockSet.Destroy;
begin
  ClearCliffBlocks;
  inherited Destroy;
end;
{ @end $84FE4C }

{ @routine $84FE78 TXCliffBlockSet_Assign }
procedure TXCliffBlockSet.Assign(Source: TXCliffBlockSet);
var
  I, J: Integer;
  SourceBlock, Block: TXCliffBlock;
begin
  if Source <> nil then
  begin
    ClearCliffBlocks;
    Path := Source.Path;
    Name := Source.Name;
    FMaterialLibrary := Source.MaterialLibrary;
    Enabled := Source.Enabled;
    SceneOwner := Source.SceneOwner;
    FLoaded := Source.Loaded;
    ScaleX := Source.ScaleX;
    ScaleY := Source.ScaleY;
    FMarginX := Source.MarginX;
    FMarginY := Source.MarginY;
    FMarginZ := Source.MarginZ;
    for I := 0 to 112 do
      for J := 0 to Source.VariantCounts[I] - 1 do
      begin
        SourceBlock := Source.Blocks[I][J];
        Block := AddCliffBlock(SourceBlock.IDString, 1, SourceBlock.CornerHeights);
        Block.Loaded := SourceBlock.Loaded;
        if (Block.Mesh <> nil) and (SourceBlock.Mesh <> nil) then
          Block.Mesh.Assign(SourceBlock.Mesh);
        SetVector(Block.MeshScale, SourceBlock.MeshScale);
        SetVector(Block.MeshOffset, SourceBlock.MeshOffset);
        SetVector(Block.CornerHeights, SourceBlock.CornerHeights);
        { The native copy reads the vector from the set object. }
        SetVector(Block.HeightDelta, TXCliffBlock(Source).HeightDelta);
        Block.FLibMatName := SourceBlock.LibMatName;
        Block.FMaterialLibrary := MaterialLibrary;
        Block.IDString := SourceBlock.IDString;
        Block.FPath := SourceBlock.Path;
        Block.MarginX := SourceBlock.MarginX;
        Block.MarginY := SourceBlock.MarginY;
        Block.MarginZ := SourceBlock.MarginZ;
      end;
  end;
end;
{ @end $84FE78 }

procedure TXCliffBlockSet.ClearUnused;
var
  Block: TXCliffBlock;
  I, J, K: Integer;
begin
  for I := 0 to 112 do
    for J := 0 to VariantCounts[I] - 1 do
      for K := Instances[I][J].Count - 1 downto 0 do
      begin
        Block := TXCliffBlock(Instances[I][J][K]);
        if Block.CountOfClients > 0 then Continue;
        Instances[I][J].Delete(K);
        SceneOwner.Remove(Block, False);
        Block.Free;
      end;
end;

{ @routine $850060 TXCliffBlockSet_ClearCliffBlocks }
procedure TXCliffBlockSet.ClearCliffBlocks;
var I, J, K: Integer; Block: TXCliffBlock;
begin
  for I := 0 to 112 do
    for J := 0 to VariantCounts[I] - 1 do
    begin
      SceneOwner.Remove(Blocks[I][J], False);
      Blocks[I][J].Free;
      for K := Instances[I][J].Count - 1 downto 0 do
      begin
        Block := TXCliffBlock(Instances[I][J][K]);
        Instances[I][J].Delete(K);
        SceneOwner.Remove(Block, False);
        Block.Free;
      end;
      Instances[I][J].Free;
    end;
end;
{ @end $850060 }

{ @routine $85014C TXCliffBlockSet_Load }
procedure TXCliffBlockSet.Load;
var I, J: Integer;
begin
  FLoaded := True;
  for I := 0 to 112 do
    for J := 0 to VariantCounts[I] - 1 do
    begin
      Blocks[I][J].Load;
      Blocks[I][J].SetMaterialLibrary(MaterialLibrary);
      Blocks[I][J].SetLibMatName(GetCurrentLibMatName);
    end;
end;
{ @end $85014C }

{ @routine $8501F0 TXCliffBlockSet_Unload }
procedure TXCliffBlockSet.Unload;
var I, J, K: Integer; Block: TXCliffBlock;
begin
  if not Loaded then Exit;
  FLoaded := False;
  for I := 0 to 112 do
    for J := 0 to VariantCounts[I] - 1 do
    begin
      Blocks[I][J].Unload;
      for K := Instances[I][J].Count - 1 downto 0 do
      begin
        Block := TXCliffBlock(Instances[I][J][K]);
        Instances[I][J].Delete(K);
        SceneOwner.Remove(Block, False);
        Block.Free;
      end;
    end;
end;
{ @end $8501F0 }

{ @routine $8502D4 TXCliffBlockSet_SetMarginX }
procedure TXCliffBlockSet.SetMarginX(Value: Single);
begin
  if Value >= 0 then FMarginX := Value;
end;
{ @end $8502D4 }

{ @routine $8502F8 TXCliffBlockSet_SetMarginY }
procedure TXCliffBlockSet.SetMarginY(Value: Single);
begin
  if Value >= 0 then FMarginY := Value;
end;
{ @end $8502F8 }

{ @routine $85031C TXCliffBlockSet_SetMarginZ }
procedure TXCliffBlockSet.SetMarginZ(Value: Single);
begin
  if Value >= 0 then FMarginZ := Value;
end;
{ @end $85031C }

{ @routine $850340 TXCliffBlockSet_FindCliffBlock }
function TXCliffBlockSet.FindCliffBlock(const Pattern: AnsiString; Variant: Byte; const Heights: TVector): TXCliffBlock;
var I, Index, VariantIndex: Integer;
begin
  Result := nil;
  Index := StrToIndex(Pattern);
  if Index < 0 then Exit;
  if VariantCounts[Index] > 0 then
  begin
    VariantIndex := Variant mod VariantCounts[Index];
    if VectorEpsilonEquals(Heights, NullHmgVector, 0.001) then Result := Blocks[Index][VariantIndex]
    else for I := 0 to Instances[Index][VariantIndex].Count - 1 do
      if VectorEpsilonEquals(TXCliffBlock(Instances[Index][VariantIndex][I]).CornerHeights, Heights, 0.001) then
      begin
        Result := TXCliffBlock(Instances[Index][VariantIndex][I]);
        Break;
      end;
  end;
end;
{ @end $850340 }

{ @routine $850420 TXCliffBlockSet_AddCliffBlock }
function TXCliffBlockSet.AddCliffBlock(const Pattern: AnsiString; Variant: Byte;
  const Heights: TVector): TXCliffBlock;
var
  Index: Integer;
  Block: TXCliffBlock;
begin
  Result := nil;
  if VectorEquals(Heights, NullHmgVector) then Exit;
  Index := StrToIndex(Pattern);
  if Index < 0 then Exit;
  if VariantCounts[Index] = 0 then Exit;
  Variant := Variant mod VariantCounts[Index];
  if Variant < VariantCounts[Index] then
  begin
    Block := TXCliffBlock.Create(SceneOwner);
    SceneOwner.AddChild(Block);
    if (Length(Blocks[Index]) > Variant) and (Blocks[Index][Variant] <> nil) then
      if Blocks[Index][Variant].Mesh <> nil then
      begin
        Block.Load;
        Block.Mesh.Assign(Blocks[Index][Variant].Mesh);
        Block.SetMaterialLibrary(Blocks[Index][Variant].MaterialLibrary);
        Block.SetLibMatName(Blocks[Index][Variant].LibMatName);
      end;
    Block.Loaded := Blocks[Index][Variant].Loaded;
    Block.SetPath(Blocks[Index][Variant].Path);
    Block.IDString := Pattern;
    Block.SetShift(Heights);
    Block.Mesh.Material.SetMaterialLibrary(Block.MaterialLibrary);
    Block.Mesh.Material.SetLibMaterialName(Block.LibMatName);
    Instances[Index][Variant].Add(Block);
    Result := Block;
  end;
end;
{ @end $850420 }

{ @routine $8505D0 TXCliffBlockSet_GetCliffBlock }
function TXCliffBlockSet.GetCliffBlock(const Pattern: AnsiString; Variant: Byte;
  const Heights: TVector): TXCliffBlock;
var
  Index: Integer;
  Block: TXCliffBlock;
begin
  Result := nil;
  Index := StrToIndex(Pattern);
  if Index < 0 then Exit;
  if VariantCounts[Index] = 0 then Exit;
  Variant := Variant mod VariantCounts[Index];
  Block := FindCliffBlock(Pattern, Variant, Heights);
  if Block <> nil then
    Result := Block
  else
    Result := AddCliffBlock(Pattern, Variant, Heights);
  if Result <> nil then
    if not VectorEquals(Result.CornerHeights, NullHmgVector) then
      Result.FCountOfClients := Result.FCountOfClients + 1;
end;
{ @end $8505D0 }

{ @routine $850668 TXCliffBlockSet_RemoveCliffBlock }
procedure TXCliffBlockSet.RemoveCliffBlock(Block: TXCliffBlock);
begin
end;
{ @end $850668 }

{ @routine $85066C TXCliffBlockSet_SetCliffBlockSetName }
procedure TXCliffBlockSet.SetCliffBlockSetName(const Value: AnsiString);
begin
  Name := Value;
end;
{ @end $85066C }

{ @routine $850684 TXCliffBlockSet_SetCurrentLibMatName }
procedure TXCliffBlockSet.SetCurrentLibMatName(const Value: AnsiString);
var I, J, K: Integer;
begin
  for I := 0 to 112 do
    for J := 0 to VariantCounts[I] - 1 do
    begin
      Blocks[I][J].SetLibMatName(Value);
      for K := 0 to Instances[I][J].Count - 1 do
        TXCliffBlock(Instances[I][J][K]).SetLibMatName(Value);
    end;
end;
{ @end $850684 }

{ @routine $85070C TXCliffBlockSet_SetMaterialLibrary }
procedure TXCliffBlockSet.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var I, J, K: Integer;
begin
  FMaterialLibrary := Value;
  for I := 0 to 112 do
    for J := 0 to VariantCounts[I] - 1 do
    begin
      if Assigned(Blocks[I][J]) then Blocks[I][J].SetMaterialLibrary(Value);
      for K := 0 to Instances[I][J].Count - 1 do
        TXCliffBlock(Instances[I][J][K]).SetMaterialLibrary(Value);
    end;
end;
{ @end $85070C }

procedure TXCliffBlockSet.Clear;
var I, J, K: Byte; Block: TXCliffBlock;
begin
  for I := 0 to 112 do
    for J := 0 to VariantCounts[I] - 1 do
    begin
      Blocks[I][J].Unload;
      for K := Instances[I][J].Count - 1 downto 0 do
      begin
        Block := TXCliffBlock(Instances[I][J][K]);
        Instances[I][J].Delete(K);
        SceneOwner.Remove(Block, False);
        Block.Free;
      end;
    end;
end;

{ @routine $8507A8 TXCliffBlockSetLibrary_Create }
constructor TXCliffBlockSetLibrary.Create(AOwner: TOSWBaseSceneObject);
begin
  inherited Create;
  SceneOwner := AOwner;
  Materials := TXMaterialLibraryInterface.Create(nil);
  Seasons := nil;
  BuildNull;
end;
{ @end $8507A8 }

{ @routine $850804 TXCliffBlockSetLibrary_Destroy }
destructor TXCliffBlockSetLibrary.Destroy;
var I: Integer; Item: TXCliffBlockSet;
begin
  for I := Count - 1 downto 0 do
  begin
    Item := TXCliffBlockSet(Items[I]);
    Delete(I);
    Item.Free;
  end;
  NullSet.Destroy;
  Materials.Destroy;
  inherited Destroy;
end;
{ @end $850804 }

{ @routine $85086C TXCliffBlockSetLibrary_Assign }
procedure TXCliffBlockSetLibrary.Assign(Source: TXCliffBlockSetLibrary);
var I: Integer; Item: TXCliffBlockSet;
begin
  if Assigned(Source) then
  begin
    ClearCliffBlockSets;
    Terrain := Source.Terrain;
    Path := Source.Path;
    SceneOwner := Source.SceneOwner;
    Materials.Assign(Source.Materials);
    NullSet.Assign(Source.NullSet);
    for I := 0 to Source.Count - 1 do
    begin
      Item := TXCliffBlockSet.Create(SceneOwner);
      AddSet(Item);
      Item.Assign(TXCliffBlockSet(Items[I]));
    end;
  end;
end;
{ @end $85086C }

{ @routine $8508EC TXCliffBlockSetLibrary_IndexOf }
function TXCliffBlockSetLibrary.IndexOf(const Value: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if TXCliffBlockSet(Items[I]).Name = Value then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $8508EC }

{ @routine $850934 TXCliffBlockSetLibrary_IndexOfSet }
function TXCliffBlockSetLibrary.IndexOf(Value: TXCliffBlockSet): Integer; // @identity IndexOfSet
begin
  Result := inherited IndexOf(Value);
end;
{ @end $850934 }

{ @routine $85093C TXCliffBlockSetLibrary_AddSet }
function TXCliffBlockSetLibrary.AddSet(Value: TXCliffBlockSet): Boolean;
begin
  Result := False;
  if (IndexOf(Value) < 0) and (IndexOf(Value.Name) < 0) then
  begin
    Add(Value);
    Value.SetMaterialLibrary(Materials.MaterialLibrary);
    Result := True;
  end;
end;
{ @end $85093C }

{ @routine $850984 TXCliffBlockSetLibrary_BuildNull }
procedure TXCliffBlockSetLibrary.BuildNull;
begin
  NullSet := TXCliffBlockSet.Create(SceneOwner);
  NullSet.LibraryOwner := Self;
  NullSet.SetCliffBlockSetName('NULL');
end;
{ @end $850984 }

procedure TXCliffBlockSetLibrary.DestroyNull;
begin
  NullSet.LibraryOwner := nil;
  NullSet.Destroy;
end;

{ @routine $8509C4 TXCliffBlockSetLibrary_Unload }
procedure TXCliffBlockSetLibrary.Unload;
var I: Integer;
begin
  if Assigned(Self) then
    for I := Count - 1 downto 0 do TXCliffBlockSet(Items[I]).Unload;
end;
{ @end $8509C4 }

{ @routine $8509EC TXCliffBlockSetLibrary_LoadCliffBlockSetsFromStream }
procedure TXCliffBlockSetLibrary.LoadCliffBlockSetsFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, PatternNode, VariantNode: TOSWParserStruct;
  I, J, K, V, Count, Variant, PatternIndex: Integer;
  Item: TXCliffBlockSet;
  Pattern: TXCliffInf;
  Scale, Offset, Direction, Up: TVector;
  MaterialName, SetName: AnsiString;
  PreviousPattern: Integer;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromStream(Stream) then
  begin
    ClearCliffBlockSets;
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      SetName := Node.ReadAsString('SetName', '');
      Item := TXCliffBlockSet.Create(SceneOwner);
      Item.LibraryOwner := Self;
      Item.ClearCliffBlocks;
      for K := 0 to 112 do
        if cCliffVariations[K] > 0 then
        begin
          Count := Node.ReadAsInteger(IDTable[K] + 'Count', 0);
          if IsInRangeI(Count, 1, 255) then Item.VariantCounts[K] := Count;
        end;
      Item.BuildTable;
      Item.SetCliffBlockSetName(SetName);
      AddSet(Item);
      Item.ScaleX := Node.ReadAsSingle('BScale', Item.ScaleX);
      Item.ScaleY := Node.ReadAsSingle('CScale', Item.ScaleY);
      Item.SetMarginX(Node.ReadAsSingle('MarginX', Item.MarginX));
      Item.SetMarginY(Node.ReadAsSingle('MarginY', Item.MarginY));
      Item.SetMarginZ(Node.ReadAsSingle('MarginZ', Item.MarginZ));
      MaterialName := '';
      Item.SummerLibMatName := Node.ReadAsString('SummerLibMatName', Item.SummerLibMatName);
      MaterialName := '';
      Item.AutumnLibMatName := Node.ReadAsString('AutumnLibMatName', Item.AutumnLibMatName);
      MaterialName := '';
      Item.WinterLibMatName := Node.ReadAsString('WinterLibMatName', Item.WinterLibMatName);
      MaterialName := '';
      Item.SpringLibMatName := Node.ReadAsString('SpringLibMatName', Item.SpringLibMatName);
      if Assigned(Item) then
      begin
        Item.SetMaterialLibrary(Materials.MaterialLibrary);
        for K := 0 to 112 do
          for V := 0 to Item.VariantCounts[K] - 1 do
          begin
            IndexToCliffInf(K, Pattern);
            Pattern.Mode := V;
            Item.Blocks[K][V].SetScale(PointMake(1, 1, 1));
            Item.Blocks[K][V].SetOffset(PointMake(0, 0, 0));
            Item.Blocks[K][V].MarginX := Item.MarginX;
            Item.Blocks[K][V].MarginY := Item.MarginY;
            Item.Blocks[K][V].MarginZ := Item.MarginZ;
            Item.SetMaterialLibrary(Materials.MaterialLibrary);
          end;
        PreviousPattern := -2;
        for J := 0 to Node.GetCount - 1 do
        begin
          PatternNode := Node.GetChildByIndex(J);
          if PatternNode.GetCount > 0 then
          begin
            PatternIndex := StrToIndex(PatternNode.Name);
            if PatternIndex > -1 then
            begin
              for K := 0 to PatternNode.GetCount - 1 do
              begin
                VariantNode := PatternNode.GetChildByIndex(K);
                Variant := StrToIntDef(VariantNode.Name, -1);
                if IsInRangeI(Variant, 0, Item.VariantCounts[PatternIndex] - 1) then
                begin
                  if PatternIndex <> PreviousPattern then
                  begin
                    Item.Blocks[PatternIndex][Variant].IDString := PatternNode.Name;
                    SetVector(Scale, Item.Blocks[PatternIndex][Variant].MeshScale);
                    SetVector(Offset, Item.Blocks[PatternIndex][Variant].MeshOffset);
                    SetVector(Direction, Item.Blocks[PatternIndex][Variant].FDirection.AsVector);
                    SetVector(Up, Item.Blocks[PatternIndex][Variant].FUp.AsVector);
                    PreviousPattern := PatternIndex;
                  end;
                  Item.Blocks[PatternIndex][Variant].SetLibMatName(MaterialName);
                  Item.Blocks[PatternIndex][Variant].SetPath(VariantNode.ReadAsString('Path', Item.Blocks[PatternIndex][Variant].Path));
                  Item.Blocks[PatternIndex][Variant].SetScale(VariantNode.ReadAsVector('Scale', Scale, 4));
                  Item.Blocks[PatternIndex][Variant].SetOffset(VariantNode.ReadAsVector('Offset', Offset, 4));
                  Item.Blocks[PatternIndex][Variant].FDirection.AsVector := VariantNode.ReadAsVector('direction', Direction, 4);
                  Item.Blocks[PatternIndex][Variant].FUp.AsVector := VariantNode.ReadAsVector('up', Up, 4);
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $8509EC }

{ @routine $851184 TXCliffBlockSetLibrary_LoadCliffBlockSetsFromFile }
procedure TXCliffBlockSetLibrary.LoadCliffBlockSetsFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  Stream := CreateFileStream(FileName, 0, False);
  try
    LoadCliffBlockSetsFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $851184 }

{ @routine $8511D4 TXCliffBlockSetLibrary_ClearMaterials }
procedure TXCliffBlockSetLibrary.ClearMaterials;
begin
  Materials.Clear;
end;
{ @end $8511D4 }

{ @routine $8511E0 TXCliffBlockSetLibrary_ClearCliffBlockSets }
procedure TXCliffBlockSetLibrary.ClearCliffBlockSets;
var I: Integer; Item: TXCliffBlockSet;
begin
  for I := Count - 1 downto 0 do
  begin
    Item := TXCliffBlockSet(Items[I]);
    Delete(I);
    Item.Free;
  end;
  Clear;
end;
{ @end $8511E0 }

procedure TXCliffBlockSetLibrary.SaveLibMatsToFile(const FileName: AnsiString);
begin
  Materials.SaveToFile(FileName);
end;

procedure TXCliffBlockSetLibrary.SaveLibMatsToStream(Stream: TStream);
begin
  Materials.SaveToStream(Stream);
end;

{ @routine $85121C TXCliffBlockSetLibrary_LoadLibMatsFromFile }
procedure TXCliffBlockSetLibrary.LoadLibMatsFromFile(const FileName: AnsiString);
begin
  Materials.LoadFromFile(FileName);
end;
{ @end $85121C }

procedure TXCliffBlockSetLibrary.LoadLibMatsFromStream(Stream: TStream);
begin
  Materials.LoadFromStream(Stream);
end;

procedure TXCliffBlockSetLibrary.RemoveSet(Value: TXCliffBlockSet);
begin
  if Assigned(Value) then RemoveSet(Value.Name);
end;

procedure TXCliffBlockSetLibrary.RemoveSet(const Value: AnsiString);
var Index: Integer;
begin
  Index := GetSetIndex(Value);
  if Index > 0 then Delete(Index);
end;

{ @routine $851228 TXCliffBlockSetLibrary_GetSetIndex }
function TXCliffBlockSetLibrary.GetSetIndex(const Value: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if Assigned(Items[I]) then
      if CompareStr(TXCliffBlockSet(Items[I]).Name, Value) = 0 then
      begin
        Result := I;
        Break;
      end;
end;
{ @end $851228 }

{ @routine $85127C TXCliffBlockSetLibrary_GetSet }
function TXCliffBlockSetLibrary.GetSet(const Value: AnsiString): TXCliffBlockSet;
var I: Integer;
begin
  Result := nil;
  I := GetSetIndex(Value);
  if I > -1 then Result := TXCliffBlockSet(Items[I]);
end;
{ @end $85127C }

{ @routine $8512A4 TXCliffProxy_Create }
constructor TXCliffProxy.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
  ObjectStyle := [osNoVisibilityCulling];
end;
{ @end $8512A4 }

{ @routine $8512F0 TXCliffProxy_DoRender }
procedure TXCliffProxy.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  inherited DoRender(RCI, RenderSelf, RenderChildren);
  if Assigned(MasterObject) and Assigned(TXCliffBlock(MasterObject).Mesh) then
  begin
    vMeshesTriangleCount := vMeshesTriangleCount + TXCliffBlock(MasterObject).Mesh.GetMeshObjects.TriangleCount;
    Inc(vMeshesRenderCount);
  end;
end;
{ @end $8512F0 }

{ @routine $851340 TXCliffProxy_DoProgress }
procedure TXCliffProxy.DoProgress(const Times: TProgressTimes);
begin

end;
{ @end $851340 }

{ @routine $851344 TXCliffProxy_Blended }
function TXCliffProxy.Blended: Boolean;
begin
  Result := False;
end;
{ @end $851344 }

procedure TXCliffProxy.DoPoolRender;
begin
  TXCliffBlock(MasterObject).DoPoolRender(AbsoluteMatrix);
  Inc(vMeshPoolRenderCount);
end;

{ @routine $851348 TXWaterProxy_GetWaterManager }
function TXWaterProxy.GetWaterManager: TXWaterManager;
begin
  if Assigned(Terrain) then Result := TXTerrain(Terrain).WaterManager else Result := nil;
end;
{ @end $851348 }

{ @routine $85135C TXWaterProxy_GetWaterOffset }
function TXWaterProxy.GetWaterOffset: Single;
begin
  Result := GetWaterManager.GetCurrentWaterOffset;
end;
{ @end $85135C }

{ @routine $851378 TXWaterProxy_Create }
constructor TXWaterProxy.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := [osDirectDraw];
  Terrain := nil;
  HeightsCached := False;
  Heights[0] := 0;
  Heights[1] := 0;
  Heights[2] := 0;
  Heights[3] := 0;
end;
{ @end $851378 }

{ @routine $8513E8 TXWaterProxy_DoRender }
procedure TXWaterProxy.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  X, Z, H: Single;
  Alpha00, Alpha01, Alpha10, Alpha11: Single;
  Vertex: TAffineVector;
  UV: TTexPoint;
  Provider: TXWaterManager;
begin
  Provider := GetWaterManager;
  if (not RCI.IgnoreMaterials) and Assigned(Provider) then
  begin
    X := Provider.GetCurrentWaterWidth * 0.5 + FPosition.FCoords[0] - 0.5;
    Z := Provider.GetCurrentWaterHeight * 0.5 + FPosition.FCoords[2] - 0.5;
    H := FPosition.FCoords[1] + Provider.GetCurrentWaterOffset;
    if Provider.Shader.GetGLSLEnable and Provider.Shader.GetGLFBOSupport then
    begin
      if not HeightsCached then
      begin
        HeightsCached := True;
        Heights[0] := TXTerrain(Terrain).RayCastIntersect(X, -Z);
        Heights[1] := TXTerrain(Terrain).RayCastIntersect(X, -(Z + 1));
        Heights[2] := TXTerrain(Terrain).RayCastIntersect(X + 1, -Z);
        Heights[3] := TXTerrain(Terrain).RayCastIntersect(X + 1, -(Z + 1));
      end;
      Alpha00 := Provider.Shader.GetCurrentAlpha(H - Heights[0]);
      Alpha01 := Provider.Shader.GetCurrentAlpha(H - Heights[1]);
      Alpha10 := Provider.Shader.GetCurrentAlpha(H - Heights[2]);
      Alpha11 := Provider.Shader.GetCurrentAlpha(H - Heights[3]);
      glColor4f(Alpha00, 0, 0, 0);
      glVertex3f(X, H, Z);
      glColor4f(Alpha01, 0, 0, 0);
      glVertex3f(X, H, Z + 1);
      glColor4f(Alpha10, 0, 0, 0);
      glVertex3f(X + 1, H, Z);
      glColor4f(Alpha10, 0, 0, 0);
      glVertex3f(X + 1, H, Z);
      glColor4f(Alpha01, 0, 0, 0);
      glVertex3f(X, H, Z + 1);
      glColor4f(Alpha11, 0, 0, 0);
      glVertex3f(X + 1, H, Z + 1);
    end
    else
    begin
      SetVector(Vertex, X, H, Z);
      UV := TexPointMake(X, Z);
      glMultiTexCoord2fvARB($84C0, @UV);
      glMultiTexCoord2fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);
      SetVector(Vertex, X, H, Z + 1);
      UV := TexPointMake(X, Z + 1);
      glMultiTexCoord3fvARB($84C0, @UV);
      glMultiTexCoord3fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);
      SetVector(Vertex, X + 1, H, Z);
      UV := TexPointMake(X + 1, Z);
      glMultiTexCoord2fvARB($84C0, @UV);
      glMultiTexCoord2fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);
      SetVector(Vertex, X + 1, H, Z);
      UV := TexPointMake(X + 1, Z);
      glMultiTexCoord2fvARB($84C0, @UV);
      glMultiTexCoord2fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);
      SetVector(Vertex, X, H, Z + 1);
      UV := TexPointMake(X, Z + 1);
      glMultiTexCoord3fvARB($84C0, @UV);
      glMultiTexCoord3fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);
      SetVector(Vertex, X + 1, H, Z + 1);
      UV := TexPointMake(X + 1, Z + 1);
      glMultiTexCoord3fvARB($84C0, @UV);
      glMultiTexCoord3fvARB($84C1, @UV);
      glMultiTexCoord3fvARB($84C2, @Vertex);
      glVertex3fv(@Vertex);
    end;
    Inc(vMeshesTriangleCount, 2);
    Inc(vMeshPoolRenderCount);
    Inc(vWaterQuadsRenderCount);
  end;
end;
{ @end $8513E8 }

{ @routine $85199C TXWaterProxy_Blended }
function TXWaterProxy.Blended: Boolean;
begin
  Result := False;
end;
{ @end $85199C }

{ @routine $8519A0 TXWaterProxy_AxisAlignedDimensionsUnscaled }
function TXWaterProxy.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := 0.5;
  Result[1] := 0.5;
  Result[2] := 0.5;
  Result[3] := 0;
end;
{ @end $8519A0 }

// @unit-initialization $8519EC
// @unit-finalization $8519BC
initialization
end.
