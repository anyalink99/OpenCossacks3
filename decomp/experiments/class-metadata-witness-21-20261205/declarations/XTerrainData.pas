unit XTerrainData;

{ Classes of the native unit XTerrainData declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Classes whose detached TypeInfo record names their fields (the published property that reads each field) and whose
  installed methods evidence them (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses OSWMisc, OSWPersistentClasses;

type
  TXTerrainSet = class(TObject)
  private
    FSetName: String;                            { 04 }
    FDefaultIndex: Integer;                      { 08 }
    FMaterialLibrary: TOSWCadenceAbleComponent;  { 0C TOSWMaterialLibrary }
    FTileBlocks: TPersistentObjectList;          { 10 }
    FCliffBlockSets: TPersistentObjectList;      { 14 }
    FNULLTileBlock: TObject;                     { 18 TXTileBlock }
    FNULLCliffBlockSet: TObject;                 { 1C TXCliffBlockSet }
  end;

implementation

end.
