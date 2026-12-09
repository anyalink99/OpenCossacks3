unit XClouds;

{ Source revision v2 of XClouds (wave 13, ANONL): the clouds block's destructor 0x590DC4 (game-template-bodies-40-
  20261123, 59 B, `GB00590DC4.TV00590DC4.Destroy`) as TXCloudsBlock.Destroy in the real unit XClouds (IDR unit name;
  the unit's TypeInfo records 0x58F5A0, 0x58F890, 0x58F9E4, 0x58FAEC and 0x58FC4C name it). Revision v1
  (game-template-bodies-XClouds-20261204, UpdateCloudLists 0x591904) is unchanged; its declarations are repeated here
  without its method and the collection's item reader. The unit's classes in their native order: the cloud
  item TXCloudItem (VMT 0x58F554, size 0x44, parent TCollectionItem), the cloud collection TXCloudsCollection (VMT
  0x58F83C, size 0x1C, parent TCollection), the cloud TXCloud (VMT 0x58F928, size 0xC4, parent TOSWCustomSceneObject)
  and the clouds block TXCloudsBlock (VMT 0x58FB68, size 0x76C, parent TOSWBaseSceneObject; InitTable 0x58FC18:
  string at C8 and E8, `.6` at EC). Delphi 7 numbers a unit's anonymous types in declaration order, every class
  declaration takes one number before its fields: TXCloudItem `.1`, TXCloudsCollection `.2`, TXCloud `.3`,
  TXCloudsBlock `.4`, then the block's `array[0..3, 0..99] of array of Word`: its dynamic level `.5` (0x58FAEC) and its
  static level `.6` (0x58FB0C, one TypeInfo of 400 elements for both dimensions; lab DCC32 measurement: the nested
  spelling `array[0..3] of array[0..99] of` would take two numbers). The library body links the class
  (`Pointer(TXCloudsBlock)`; v1 does not link it), so the compile emits its VMT, whose InitTable names `.6` at the
  native distance 0xB0 from the VMT (TOSWBaseSceneObject's 44 virtual slots, OSWScene; the block adds none).

  Layouts: TXCloudItem and TXCloudsCollection are complete from their published properties (TypeInfo 0x58F5A0: Name
  C, LibMaterialName 10, MinHeight 14 .. SpeedFactor 40; TypeInfo 0x58F890: FileName 18). TXCloud is declared as a
  type stub (no members; owner decision Q-META6-1 A). TXCloudsBlock: the published properties of TypeInfo 0x58FC4C
  give A0..CC (Active, Horizont, Height, FogDensity, SpeedFactor, MaterialLibraryInterface, CloudsCollection, Air,
  DateTimeManager, ColorTableInterface, FileName, RenderedClouds); the installed code gives the colour D0 (a TVector:
  set to (1, 1, 1, 1) by the initializer 0x590E00, multiplied by 0x5922D4), the last progress time E0 (a Double:
  subtracted from and assigned by the progress routine 0x5911CC), the string E8 (the InitTable; the loader 0x591C3C
  assigns it), the cloud lists EC (the list builder 0x591904), the ten per-weather Words 72C and Singles 740 (the
  initializer sets 10 and 3.0, the loader stores indices 0..9). The Integer at 768 is a layout-only field (owner
  decision V5: no installed code reads or writes it; the InstanceSize 0x76C requires 4 bytes there). This
  destructor frees B4 and B8 (the objects the block's constructor 0x590D30 creates). Classes of units not declared
  here are typed with their nearest declarable ancestor (owner decision B2): TXMaterialLibraryInterface (parent
  TComponent), TXAir, TXDateTimeManager and TXColorTableInterface (parent TObject). Names of fields without RTTI are
  invented (they do not reach the image); the published interfaces and the other methods are outside this
  description.

  Boundary (owner decision V1; targets.json): `inherited` calls the installed TOSWBaseSceneObject.Destroy (0x4C980C,
  IDR OSWScene.TOSWBaseSceneObject.Destroy; the destructor override of OSWScene, as in the XHeightField revision);
  TObject.Free and the System destructor helpers bind by name. 
  Source revision (CORE18, wave 14; COORDINATOR 2026-12-09) of the XClouds2-20261205 revision: TXCloudsBlock's published section
  in its native order (the re-published Visible and twelve field properties, all accessors fields, as
  class-metadata-witness-55 declares them); its four object fields have their real classes, declared as type
  stubs (owner decision Q-META6-1 A) in their native units XMaterialLibraryInterface, XAir, XDateTimeManager
  and XColorTable. }

interface

uses
  Classes, OSWVectorTypes, OSWScene, XMaterialLibraryInterface, XAir, XDateTimeManager, XColorTable;

type
  TXCloudItem = class(TCollectionItem)
  private
    FName: string;                           { 0C }
    FLibMaterialName: string;                { 10 }
    FMinHeight: Single;                      { 14 }
    FMaxHeight: Single;                      { 18 }
    FMinWidth: Single;                       { 1C }
    FMaxWidth: Single;                       { 20 }
    FMinWeather: Word;                       { 24 }
    FMaxWeather: Word;                       { 26 }
    FMinUpHeight: Single;                    { 28 }
    FMaxUpHeight: Single;                    { 2C }
    FPriority: Single;                       { 30 }
    FSeason: Byte;                           { 34 }
    FBillboardFactor: Single;                { 38 }
    FAlphaLerpDistance: Single;              { 3C }
    FSpeedFactor: Single;                    { 40 }
  published
    property Name: string read FName write FName;
    property LibMaterialName: string read FLibMaterialName write FLibMaterialName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinWidth: Single read FMinWidth write FMinWidth;
    property MaxWidth: Single read FMaxWidth write FMaxWidth;
    property MinWeather: Word read FMinWeather write FMinWeather;
    property MaxWeather: Word read FMaxWeather write FMaxWeather;
    property MinUpHeight: Single read FMinUpHeight write FMinUpHeight;
    property MaxUpHeight: Single read FMaxUpHeight write FMaxUpHeight;
    property Priority: Single read FPriority write FPriority;
    property Season: Byte read FSeason write FSeason;
    property BillboardFactor: Single read FBillboardFactor write FBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write FAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
  end;

  TXCloudsCollection = class(TCollection)
  private
    FFileName: string;                       { 18 }
  published
    property FileName: string read FFileName;
  end;

  TXCloud = class(TOSWCustomSceneObject);

  TXCloudsBlock = class(TOSWBaseSceneObject)
  private
    FActive: Boolean;                        { A0 }
    FHorizont: Single;                       { A4 }
    FHeight: Single;                         { A8 }
    FFogDensity: Single;                     { AC }
    FSpeedFactor: Single;                    { B0 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { B4 }
    FCloudsCollection: TXCloudsCollection;   { B8 }
    FAir: TXAir;                             { BC }
    FDateTimeManager: TXDateTimeManager;     { C0 }
    FColorTableInterface: TXColorTableInterface; { C4 }
    FFileName: string;                       { C8 }
    FRenderedClouds: Integer;                { CC }
    FColor: TVector;                         { D0 }
    FLastTime: Double;                       { E0 }
    FCloudsFileName: string;                 { E8 }
    FCloudLists: array[0..3, 0..99] of array of Word; { EC }
    FWeatherCounts: array[0..9] of Word;     { 72C }
    FWeatherDistances: array[0..9] of Single; { 740 }
    FReserved: Integer;                      { 768 }
  public
    destructor Destroy; override;
  published
    property Visible;
    property Active: Boolean read FActive write FActive;
    property Horizont: Single read FHorizont write FHorizont;
    property Height: Single read FHeight write FHeight;
    property FogDensity: Single read FFogDensity write FFogDensity;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property CloudsCollection: TXCloudsCollection read FCloudsCollection;
    property Air: TXAir read FAir write FAir;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write FDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write FColorTableInterface;
    property FileName: string read FFileName;
    property RenderedClouds: Integer read FRenderedClouds;
  end;

implementation

destructor TXCloudsBlock.Destroy;
begin
  FMaterialLibraryInterface.Free;
  FCloudsCollection.Free;
  inherited;
end;

end.
