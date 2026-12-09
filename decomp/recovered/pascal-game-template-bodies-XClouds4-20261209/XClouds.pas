unit XClouds;

{ Source revision of GB00591904 (game-template-bodies-120-20261123): the cloud list builder 0x591904 of the clouds
  block as TXCloudsBlock.UpdateCloudLists in the real unit XClouds (IDR unit name; the unit's TypeInfo records
  0x58F5A0, 0x58F890, 0x58F9E4, 0x58FAEC and 0x58FC4C name it). The unit's classes in their native order: the cloud
  item TXCloudItem (VMT 0x58F554, size 0x44, parent TCollectionItem), the cloud collection TXCloudsCollection (VMT
  0x58F83C, size 0x1C, parent TCollection), the cloud TXCloud (VMT 0x58F928, size 0xC4, parent TOSWCustomSceneObject)
  and the clouds block TXCloudsBlock (VMT 0x58FB68, size 0x76C, parent TOSWBaseSceneObject; InitTable 0x58FC18:
  string at C8 and E8, `.6` at EC). Delphi 7 numbers a unit's anonymous types in declaration order, every class
  declaration takes one number before its fields: TXCloudItem `.1`, TXCloudsCollection `.2`, TXCloud `.3`,
  TXCloudsBlock `.4`, then the block's `array[0..3, 0..99] of array of Word`: its dynamic level `.5` (0x58FAEC) and its
  static level `.6` (0x58FB0C, one TypeInfo of 400 elements for both dimensions; lab DCC32 measurement: the nested
  spelling `array[0..3] of array[0..99] of` would take two numbers).

  Layouts: TXCloudItem and TXCloudsCollection are complete from their published properties (TypeInfo 0x58F5A0: Name
  C, LibMaterialName 10, MinHeight 14 .. SpeedFactor 40; TypeInfo 0x58F890: FileName 18). TXCloud is declared as a
  type stub (no members; owner decision Q-META6-1 A). TXCloudsBlock: the published properties of TypeInfo 0x58FC4C
  give A0..CC (Active, Horizont, Height, FogDensity, SpeedFactor, MaterialLibraryInterface, CloudsCollection, Air,
  DateTimeManager, ColorTableInterface, FileName, RenderedClouds); the installed code gives the colour D0 (a TVector:
  set to (1, 1, 1, 1) by the initializer 0x590E00, multiplied by 0x5922D4), the last progress time E0 (a Double:
  subtracted from and assigned by the progress routine 0x5911CC), the string E8 (the InitTable; the loader 0x591C3C
  assigns it), the cloud lists EC (this routine), the ten per-weather Words 72C and Singles 740 (the initializer sets
  10 and 3.0, the loader stores indices 0..9). The Integer at 768 is a layout-only field (owner decision V5: no
  installed code reads or writes it; the InstanceSize 0x76C requires 4 bytes there). Classes of units not declared
  here are typed with their nearest declarable ancestor (owner decision B2): TXMaterialLibraryInterface (parent
  TComponent), TXAir, TXDateTimeManager and TXColorTableInterface (parent TObject). Names of fields without RTTI are
  invented (they do not reach the image); the published interfaces and the other methods are outside this
  description.

  Boundaries (placeholders bound to the native bodies, owner decision V1; targets.json): the collection's item
  reader 0x590364 (TXCloudsCollection), the integer clamp 0x4A6E54 and the rounding 0x4A6A5C (OSWGeometry).
  TCollection.GetCount is the stock method. 
  Source revision (CORE18, wave 14; COORDINATOR 2026-12-09) of the XClouds-20261204 revision: TXCloudsBlock's published section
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
  public
    function dep_00590364(Index: Integer): TXCloudItem;   { the item reader }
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
    procedure UpdateCloudLists;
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

uses
  OSWGeometry;

function TXCloudsCollection.dep_00590364(Index: Integer): TXCloudItem; begin Result := nil; end;

{ Sorts the cloud items into one list per season (0..3) and weather value (0..99): every item is entered into the
  lists of its season from its minimum to its maximum weather (both clamped to 0..99 first), then each list is
  ordered by ascending priority (bubble sort). }
procedure TXCloudsBlock.UpdateCloudLists;
var
  C, D: Integer;
  A, B, E: Integer;
begin
  for A := 0 to 3 do
    for B := 0 to 99 do
      FCloudLists[A, B] := nil;
  for C := 0 to FCloudsCollection.Count - 1 do
  begin
    FCloudsCollection.dep_00590364(C).FMaxWeather :=
      dep_004A6A5C(dep_004A6E54(FCloudsCollection.dep_00590364(C).FMaxWeather, 0, 99));
    FCloudsCollection.dep_00590364(C).FMinWeather :=
      dep_004A6A5C(dep_004A6E54(FCloudsCollection.dep_00590364(C).FMinWeather, 0, 99));
    for B := dep_004A6A5C(FCloudsCollection.dep_00590364(C).FMinWeather) to
      dep_004A6A5C(FCloudsCollection.dep_00590364(C).FMaxWeather) do
    begin
      A := FCloudsCollection.dep_00590364(C).FSeason;
      D := Length(FCloudLists[A, B]);
      SetLength(FCloudLists[A, B], D + 1);
      FCloudLists[A, B][D] := C;
    end;
  end;
  for A := 0 to 3 do
    for B := 0 to 99 do
      for C := 0 to Length(FCloudLists[A, B]) - 1 do
        for E := 0 to Length(FCloudLists[A, B]) - 2 - C do
          if FCloudsCollection.dep_00590364(FCloudLists[A, B][E]).FPriority >
            FCloudsCollection.dep_00590364(FCloudLists[A, B][E + 1]).FPriority then
          begin
            D := FCloudLists[A, B][E];
            FCloudLists[A, B][E] := FCloudLists[A, B][E + 1];
            FCloudLists[A, B][E + 1] := D;
          end;
end;

end.
