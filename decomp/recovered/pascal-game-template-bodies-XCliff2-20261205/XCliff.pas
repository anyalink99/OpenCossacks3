unit XCliff;

{ Source revision v2 of XCliff (wave 13, ANONL): GB00850984 (game-template-bodies-89-20261123, 45 B), the block set
  library's helper that creates its NULL block set, as TXCliffBlockSetLibrary.CreateNULLCliffBlockSet in the real
  unit XCliff. Revision v1 (game-template-bodies-XCliff-20261204: TXCliffBlockSet.Init, the block kinds table) is
  unchanged; this unit repeats its first two classes and adds the third one.

  Types in their native order (VMTs and TypeInfo records of the unit's RTTI region 0x84E2BC..0x84ECDC): the cliff
  block TXCliffBlock (VMT 0x84E308, size 0x10C), the block set TXCliffBlockSet (VMT 0x84E5DC, size 0x440, parent
  TObject) and the block set library TXCliffBlockSetLibrary (VMT 0x84E8D4, size 0x28, parent TList); TXCliffProxy and
  TXWaterProxy follow and are outside this description. Delphi 7 numbers a unit's anonymous types in declaration
  order, every class declaration takes one number before its fields: TXCliffBlock `.1`, TXCliffBlockSet `.2`, then
  the set's `array[0..112] of array of TXCliffBlock` (inner level `.3`, 0x84E528; outer `.4`, 0x84E548) and
  `array[0..112] of array of TList` (inner `.5`, 0x84E55C; outer `.6`, 0x84E57C), TXCliffBlockSetLibrary `.7`.
  The helper creates a TXCliffBlockSet (class reference `mov eax, [VMT - 76]`), so this layer's compile links the
  set's VMT, whose InitTable (0x84E5DC: FFileName, then `.4` at 8 and `.6` at 1CC) names the two static arrays; the
  compile emits them with the native names.

  Layouts of TXCliffBlock and TXCliffBlockSet as in revision v1 (evidence there). TXCliffBlockSet also declares its
  constructor (0x84FC68: the owner object parameter goes to FOwnerObject 3B0) and the name setter (0x85066C: stores
  the name at 390); the name property is published natively (TypeInfo 0x84E63C), the set's published section is
  outside this description. Layout of TXCliffBlockSetLibrary (published properties of TypeInfo 0x84E914:
  SeasonSetLibrary 20 typed TObject, NULLCliffBlockSet 24 read-only; InitTable 0x84E8E4: a string at 14): the
  constructor 0x8507A8 stores its owner object parameter at 18 (passed on to every set it creates, 0x8508B7), creates
  the material library interface at 1C (TXMaterialLibraryInterface, VMT 0x8702F0, parent TComponent, unit
  XMaterialLibraryInterface: typed with its nearest declarable ancestor TComponent, owner decision B2), clears 20 and
  calls this helper; the destructor 0x850804 frees 24 and 1C; Assign 0x85086C copies 10 (four bytes, no other access:
  layout-only field typed by width, owner decision V5), 14 (string), 18, 1C (Assign) and 24 (CopyFrom). Names of
  fields without published properties and the helper's name are invented (they do not reach the image).

  Boundaries: TXCliffBlockSet.Create (0x84FC68) and SetCliffBlockSetName (0x85066C) by name (targets.json); the
  class reference TXCliffBlockSet by its real name and shape; the literal 'NULL'. }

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
    constructor Create(AOwnerObject: TOSWBaseSceneObject);
    procedure SetCliffBlockSetName(const Value: string);
    property CliffBlockSetName: string read FCliffBlockSetName write SetCliffBlockSetName;
  end;

  TXCliffBlockSetLibrary = class(TList)
  private
    FVersion: Integer;                       { 10 }
    FFileName: string;                       { 14 }
    FOwnerObject: TOSWBaseSceneObject;       { 18 }
    FMaterialLibraryInterface: TComponent;   { 1C }
    FSeasonSetLibrary: TObject;              { 20 }
    FNULLCliffBlockSet: TXCliffBlockSet;     { 24 }
  public
    procedure CreateNULLCliffBlockSet;
  end;

implementation

procedure TXCliffBlock.dep_0084F628(const Value: string); begin end;
procedure TXCliffBlock.dep_0084F710(const Value: string); begin end;
procedure TXCliffBlock.dep_0084F740(const Value: TOSWCadenceAbleComponent); begin end;
function TXCliffBlock.dep_0084F774: Single; begin Result := 0; end;

constructor TXCliffBlock.Create(AOwner: TComponent);
begin
end;

constructor TXCliffBlockSet.Create(AOwnerObject: TOSWBaseSceneObject);
begin
end;

procedure TXCliffBlockSet.SetCliffBlockSetName(const Value: string);
begin
end;

procedure TXCliffBlockSetLibrary.CreateNULLCliffBlockSet;
begin
  FNULLCliffBlockSet := TXCliffBlockSet.Create(FOwnerObject);
  FNULLCliffBlockSet.FCliffBlockSetLibrary := Self;
  FNULLCliffBlockSet.CliffBlockSetName := 'NULL';
end;

end.
