unit XTerrainData;
{$I oc3.inc}

{ Classes of the native unit XTerrainData declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Classes whose detached TypeInfo record names their fields (the published property that reads each field) and whose
  installed methods evidence them (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWContext, OSWScene, XTile, XCliff, OSWTexture;

type
  TXTerrainSet = class(TObject)
  private
    FSetName: String;                            { 04 }
    FDefaultIndex: Integer;                      { 08 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 0C }
    FTileBlocks: TPersistentObjectList;          { 10 }
    FCliffBlockSets: TPersistentObjectList;      { 14 }
    FNULLTileBlock: TXTileBlock;                 { 18 }
    FNULLCliffBlockSet: TObject;                 { 1C TXCliffBlockSet }
  end;

  { Twenty-eighth route (class-metadata-witness-28, META19): TXTerrainData (TERRAIN follow-up, COORDINATOR
    Q-META19-2). Grid elements: the element records of the accepted XTerrainData revision
    (pascal-game-template-bodies-XTerrainData-20261205, round 234), members not witnessed; TBlock's members carry their
    evidenced roles (block bounds routine sub_0082EF4C: minimum / maximum height, valid flag), same layout. }
  TTile = record
    Material: Integer;
    Flag: Byte;
    X, Y, Z, W: Single;
  end;
  TBlock = record
    MinHeight, MaxHeight: Single;
    Valid: Boolean;
  end;
  TCell = packed record
    A, B, C: Integer;
    Dirty: Boolean;
  end;

  { the (Sender, X, Y) notification of the tile / height / cell setters (sub_0083276C); type name descriptive }
  TXTerrainDataChangeEvent = procedure(Sender: TObject; X, Y: Integer) of object;

  { FTag: identifier not evidenced (the accepted layers' offset name F10 is refused by the natural() gate); no
    installed routine reads or writes it (owner decision V5). FCliffs / FWaters: grids of TXCliffProxy /
    TXWaterProxy, which this group does not declare; their nearest declared ancestors (B2). }
  TXTerrainData = class(TObject)
  private
    FWidth: Integer;                                 { 04 }
    FHeight: Integer;                                { 08 }
    FBlockSize: Integer;                             { 0C }
    FTag: Integer;                                   { 10 layout-only (V5): no installed routine reads or writes it }
    FTiles: array of array of TTile;                 { 14 }
    FHeights: array of array of Single;              { 18 }
    FBlocks: array of array of TBlock;               { 1C }
    FCells: array of array of TCell;                 { 20 }
    FMinHeight: Single;                              { 24 }
    FMaxHeight: Single;                              { 28 }
    FHeightRangeValid: Boolean;                      { 2C }
    FCliffs: array of array of TOSWProxyObject;      { 30 TXCliffProxy }
    FWaters: array of array of TOSWBaseSceneObject;  { 34 TXWaterProxy }
    FOnReset: TNotifyEvent;                          { 38 }
    FOnChange: TXTerrainDataChangeEvent;             { 40 }
    FTextureData: Pointer;                           { 48 }
    FTextureChanged: Boolean;                        { 4C }
    FTextureTarget: Cardinal;                        { 50 }
    FTextureMode: Byte;                              { 54 }
    FTextureHandle: TOSWTextureHandle;               { 58 }
    FTextureWidth: Integer;                          { 5C }
    FTextureHeight: Integer;                         { 60 }
    FTextureDataSize: Integer;                       { 64 }
  end;

type
  { Thirty-third route (class-metadata-witness-33, CORE14): the terrain set library (published field accessors;
    the static setters and the DefaultSet getter bound to their installed bodies). }
  TXTerrainSetLibrary = class(TPersistentObjectList)
  private
    FTileBlockLibrary: TXTileBlockLibrary;       { 1C }
    FCliffBlockSetLibrary: TXCliffBlockSetLibrary; { 20 }
    FDefaultIndex: Integer;                      { 24 }
    FNULLTerrainSet: TXTerrainSet;               { 28 }
    procedure dep_0082E5DC(Value: TXTileBlockLibrary);
    procedure dep_0082E5E8(Value: TXCliffBlockSetLibrary);
    procedure dep_0082E570(Value: Integer);
    function dep_0082E594: TXTerrainSet;
  published
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write dep_0082E5DC;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read FCliffBlockSetLibrary write dep_0082E5E8;
    property NULLTerrainSet: TXTerrainSet read FNULLTerrainSet;
    property DefaultIndex: Integer read FDefaultIndex write dep_0082E570;
    property DefaultSet: TXTerrainSet read dep_0082E594;
  end;

implementation

procedure TXTerrainSetLibrary.dep_0082E5DC(Value: TXTileBlockLibrary); begin end;
procedure TXTerrainSetLibrary.dep_0082E5E8(Value: TXCliffBlockSetLibrary); begin end;
procedure TXTerrainSetLibrary.dep_0082E570(Value: Integer); begin end;
function TXTerrainSetLibrary.dep_0082E594: TXTerrainSet; begin Result := nil; end;

end.
