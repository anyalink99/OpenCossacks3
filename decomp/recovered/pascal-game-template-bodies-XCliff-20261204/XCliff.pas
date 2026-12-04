unit XCliff;

{ Source revision of GB0084FCE4_P12 (game-template-bodies-239-20261123): TXCliffBlockSet.Init in the real unit
  XCliff. The unit's first types in their native order: the cliff block TXCliffBlock (VMT 0x84E308, size 0x10C,
  parent TOSWBaseSceneObject; TypeInfo 0x84E3EC) and the block set TXCliffBlockSet (VMT 0x84E5DC, size 0x440, parent
  TObject; TypeInfo 0x84E63C). Delphi 7 numbers a unit's anonymous types in declaration order, every class
  declaration takes one number before its fields: TXCliffBlock `.1`, TXCliffBlockSet `.2`, then the set's
  `array[0..112] of array of TXCliffBlock` (inner level `.3`, 0x84E528; outer `.4`, 0x84E548) and
  `array[0..112] of array of TList` (inner `.5`, 0x84E55C; outer `.6`, 0x84E57C). TXCliffBlockSetLibrary,
  TXCliffProxy and TXWaterProxy follow and are outside this description.

  Layout of TXCliffBlock (published properties of TypeInfo 0x84E3EC read A0 Loaded, A4 Mesh, E8 LibMatName,
  EC MaterialLibrary, F0 IDString, F8 Path, FC CountOfClients directly; the constructor 0x84F2C4 and Assign 0x84F3F0
  give the rest): FMeshScale A8 (TVector, default (1, 1, 1, 0); the setter 0x84F690 copies it to the mesh's Scaling,
  the loader 0x84F59D too), FMeshPosition B8 (TVector, copied to the mesh's Position), FHeights C8 and
  FHeightsDelta D8 (TVectors: the setter 0x84F640 stores the difference to the previous heights in D8 and the new
  heights in C8, the update 0x84FA40 moves the mesh's corner vertices by the four deltas D8..E4), FOwnerObject F4
  (the constructor's AOwner, from which the loader 0x84F519 creates the mesh), FMarginX/Y/Z 100..108 (copies of the
  set's margins, 0x850D5A; the vertex scaling 0x84F83C uses them). FFieldsTail-free: size 0x10C.
  Layout of TXCliffBlockSet (published properties of TypeInfo 0x84E63C: CliffBlockSetName 390, Summer/Autumn/Winter/
  SpringLibMatName 394..3A0, CliffBlockSetLibrary 3A4, MaterialLibrary 3A8, Loaded 3B4, BScale 3B8, CScale 3BC,
  MarginX/Y/Z 3C0..3C8): FFileName 4 (string; Init clears it and Assign 0x84FE78 copies it; no other access,
  owner decision V5), FBlocks 8 and FClients 1CC (Init; the loaders index them by kind), FModified 3AC (Boolean;
  Init clears it, Assign copies it, V5), FOwnerObject 3B0 (the scene object the blocks are added to: Init, the
  loaders 0x850095/0x850488), FBlockCounts 3CC (the 113 per-kind counts: Init, Assign 0x84FF22).
  Names of fields without published properties are invented (they do not reach the image). Classes of units not
  declared here are typed with their nearest declarable ancestor (owner decision B2): the mesh (TOSWBaseMesh) as
  TOSWCustomSceneObject, the material libraries (TOSWMaterialLibrary) as TOSWCadenceAbleComponent, the set library
  (TXCliffBlockSetLibrary, declared after the set) as TList.

  CliffBlockKinds is the unit's typed constant of the 113 block kind names (0x8FA8C4, ShortString[5] each: the 81
  corner height codes and the 32 transition codes), bound by name to the native table (targets.json).
  TXCliffBlock's eight published properties are declared as in its RTTI (TypeInfo 0x84E3EC, PropCount 10 with
  TComponent's Name and Tag; the compile's class TypeInfo must agree for the `.3` identity), their accessors are the
  native SetPath 0x84F628, SetLibMatName 0x84F710, SetMaterialLibrary 0x84F740 and GetHeight 0x84F774 (dep_<VA>
  placeholders, not called here). The set's published properties are outside this description.
  Boundaries: the overridden constructor TXCliffBlock.Create (0x84F2C4, targets.json) and the scene object's AddChild,
  virtual slot 29 (VMT+0x74) of the declared TOSWBaseSceneObject (OSWScene, owner decision V2). }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWScene;

type
  TXCliffBlock = class(TOSWBaseSceneObject)
  private
    FLoaded: Boolean;                        { A0 }
    FMesh: TOSWCustomSceneObject;            { A4 }
    FMeshScale: TVector;                     { A8 }
    FMeshPosition: TVector;                  { B8 }
    FHeights: TVector;                       { C8 }
    FHeightsDelta: TVector;                  { D8 }
    FLibMatName: string;                     { E8 }
    FMaterialLibrary: TOSWCadenceAbleComponent; { EC }
    FIDString: string;                       { F0 }
    FOwnerObject: TComponent;                { F4 }
    FPath: string;                           { F8 }
    FCountOfClients: Integer;                { FC }
    FMarginX, FMarginY, FMarginZ: Single;    { 100 }
    procedure dep_0084F628(const Value: string);                     { SetPath }
    procedure dep_0084F710(const Value: string);                     { SetLibMatName }
    procedure dep_0084F740(const Value: TOSWCadenceAbleComponent);   { SetMaterialLibrary }
    function dep_0084F774: Single;                                   { GetHeight }
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Mesh: TOSWCustomSceneObject read FMesh;
    property LibMatName: string read FLibMatName write dep_0084F710;
    property MaterialLibrary: TOSWCadenceAbleComponent read FMaterialLibrary write dep_0084F740;
    property IDString: string read FIDString write FIDString;
    property Loaded: Boolean read FLoaded write FLoaded;
    property Path: string read FPath write dep_0084F628;
    property Height: Single read dep_0084F774;
    property CountOfClients: Integer read FCountOfClients write FCountOfClients;
  end;

  TXCliffBlockSet = class(TObject)
  private
    FFileName: string;                       { 4 }
    FBlocks: array[0..112] of array of TXCliffBlock;  { 8 }
    FClients: array[0..112] of array of TList;        { 1CC }
    FCliffBlockSetName: string;              { 390 }
    FSummerLibMatName: string;               { 394 }
    FAutumnLibMatName: string;               { 398 }
    FWinterLibMatName: string;               { 39C }
    FSpringLibMatName: string;               { 3A0 }
    FCliffBlockSetLibrary: TList;            { 3A4 }
    FMaterialLibrary: TOSWCadenceAbleComponent; { 3A8 }
    FModified: Boolean;                      { 3AC }
    FOwnerObject: TOSWBaseSceneObject;       { 3B0 }
    FLoaded: Boolean;                        { 3B4 }
    FBScale: Single;                         { 3B8 }
    FCScale: Single;                         { 3BC }
    FMarginX, FMarginY, FMarginZ: Single;    { 3C0 }
    FBlockCounts: array[0..112] of Byte;     { 3CC }
  public
    procedure Init;
  end;

implementation

const
  CliffBlockKinds: array[0..112] of string[5] = (
    'AAAA', 'AAAB', 'AAAC', 'AABA', 'AABB', 'AABC', 'AACA', 'AACB', 'AACC', 'ABAA', 'ABAB', 'ABAC',
    'ABBA', 'ABBB', 'ABBC', 'ABCA', 'ABCB', 'ABCC', 'ACAA', 'ACAB', 'ACAC', 'ACBA', 'ACBB', 'ACBC',
    'ACCA', 'ACCB', 'ACCC', 'BAAA', 'BAAB', 'BAAC', 'BABA', 'BABB', 'BABC', 'BACA', 'BACB', 'BACC',
    'BBAA', 'BBAB', 'BBAC', 'BBBA', 'BBBB', 'BBBC', 'BBCA', 'BBCB', 'BBCC', 'BCAA', 'BCAB', 'BCAC',
    'BCBA', 'BCBB', 'BCBC', 'BCCA', 'BCCB', 'BCCC', 'CAAA', 'CAAB', 'CAAC', 'CABA', 'CABB', 'CABC',
    'CACA', 'CACB', 'CACC', 'CBAA', 'CBAB', 'CBAC', 'CBBA', 'CBBB', 'CBBC', 'CBCA', 'CBCB', 'CBCC',
    'CCAA', 'CCAB', 'CCAC', 'CCBA', 'CCBB', 'CCBC', 'CCCA', 'CCCB', 'CCCC', 'HLAA0', 'HLAA1', 'LHAA0',
    'LHAA1', 'HLBA0', 'HLBA1', 'LHAB0', 'LHAB1', 'AAHL0', 'AAHL1', 'AALH0', 'AALH1', 'BAHL0', 'BAHL1', 'ABLH0',
    'ABLH1', 'HALA0', 'HALA1', 'LAHA0', 'LAHA1', 'HBLA0', 'HBLA1', 'LAHB0', 'LAHB1', 'AHAL0', 'AHAL1', 'ALAH0',
    'ALAH1', 'BHAL0', 'BHAL1', 'ALBH0', 'ALBH1');

procedure TXCliffBlock.dep_0084F628(const Value: string); begin end;
procedure TXCliffBlock.dep_0084F710(const Value: string); begin end;
procedure TXCliffBlock.dep_0084F740(const Value: TOSWCadenceAbleComponent); begin end;
function TXCliffBlock.dep_0084F774: Single; begin Result := 0; end;

constructor TXCliffBlock.Create(AOwner: TComponent);
begin
end;

procedure TXCliffBlockSet.Init;
var
  I, J: Integer;
begin
  for I := 0 to 112 do
  begin
    SetLength(FBlocks[I], FBlockCounts[I]);
    SetLength(FClients[I], FBlockCounts[I]);
    for J := 0 to FBlockCounts[I] - 1 do
    begin
      FBlocks[I][J] := TXCliffBlock.Create(FOwnerObject);
      FOwnerObject.dep_004C9E8C(FBlocks[I][J]);
      FBlocks[I][J].FIDString := CliffBlockKinds[I];
      FClients[I][J] := TList.Create;
    end;
  end;
  FBScale := 0;
  FCScale := 0;
  FCliffBlockSetName := '';
  FModified := False;
  FFileName := '';
end;

end.
