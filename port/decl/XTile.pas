unit XTile;
{$I oc3.inc}

{ Classes of the native unit XTile declared by the twenty-third class witness route (class-metadata-witness-23, META17).
  The tile blocks of the native unit XTile: the two enumerations of TXTileBlock's published properties, the tile
  block with the fields that the published field accessors of its detached TypeInfo record name (its material library
  evidenced by the unit's reset and copy routines), and the tile block library with the fields of its published field
  accessors.
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, XMaterialLibraryContainer, OSWTexture;

type
  { Twenty-third route (META17): names and EnumUnitName of the native TypeInfo 0x543AEC; PropType of the published
    property TileScheme of TXTileBlock. }
  TXTileScheme = (tsSingle, tsDouble, tsTriple, tsTetris, tsQuinque);
  { Twenty-third route (META17): names and EnumUnitName of the native TypeInfo 0x543B40; PropType of the published
    property TileType of TXTileBlock. }
  TXTileType = (ttUsual, ttExtended);

type
  { Twenty-third route (class-metadata-witness-23, META17), first batch: The tile blocks of the native unit XTile:
    the two enumerations of TXTileBlock's published properties, the tile block with the fields that the published
    field accessors of its detached TypeInfo record name (its material library evidenced by the unit's reset and copy
    routines), and the tile block library with the fields of its published field accessors. }
  TXTileBlock = class(TObject)
  private
    FAlphaLibMatIndex: Integer;                  { 04 }
    FLibMatIndex: Integer;                       { 08 }
    FTileScheme: TXTileScheme;                   { 0C }
    FTileType: TXTileType;                       { 0D }
    FMaterialLibrary: TOSWMaterialLibrary;       { 10 }
    FPath: String;                               { 14 }
    FTileBlockName: String;                      { 18 }
    FXOffset: Single;                            { 1C }
    FYOffset: Single;                            { 20 }
    FRows: Byte;                                 { 24 }
    FCols: Byte;                                 { 25 }
    FTileSize: Integer;                          { 28 }
    FAlphaRows: Byte;                            { 2C }
    FAlphaCols: Byte;                            { 2D }
    FAlphaTileSize: Integer;                     { 30 }
    FAngleX: Single;                             { 34 }
    FAngleZ: Single;                             { 38 }
  end;

type
  { Twenty-third route (class-metadata-witness-23, META17), first batch: own fields named by the published field
    accessors of the class TypeInfo (NULLTileBlock and MaterialLibContainer read-only). }
  TXTileBlockLibrary = class(TPersistentObjectList)
  private
    FNULLTileBlock: TXTileBlock;                 { 1C }
    FMaterialLibContainer: TXMaterialLibraryContainer; { 20 }
    FTileBlocksLibMatFileName: String;           { 24 }
  published
    property NULLTileBlock: TXTileBlock read FNULLTileBlock;
    property MaterialLibContainer: TXMaterialLibraryContainer read FMaterialLibContainer;
    property TileBlocksLibMatFileName: String read FTileBlocksLibMatFileName write FTileBlocksLibMatFileName;
  end;


implementation

end.
