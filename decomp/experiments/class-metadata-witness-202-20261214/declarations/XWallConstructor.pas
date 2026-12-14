unit XWallConstructor;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWVectorTypes;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXWallConstructor = class(TObject)
  private
    FProject: TObject; { 04 }
    FirstPlacementPoint: TAffineVector; { 08 }
    LastPlacementPoint: TAffineVector; { 14 }
    FirstPlacementBlockName: String; { 20 }
    LastPlacementBlockName: String; { 24 }
    FPlayers: TOSWCadenceAbleComponent; { 28 }
    FCastleTypes: TCollection; { 2C }
    FCastles: TCollection; { 30 }
    FCurrentCastle: TCollectionItem; { 34 }
    SelectedBlock: TCollectionItem; { 38 }
    StartBlock: TCollectionItem; { 3C }
    EndBlock: TCollectionItem; { 40 }
    SelectedCastleType: TCollectionItem; { 44 }
    StartTemplate: TCollectionItem; { 48 }
    WallTemplate: TCollectionItem; { 4C }
    EndTemplate: TCollectionItem; { 50 }
    FConstructorMode: Byte; { 54 }
    SelectionCount: Integer; { 58 }
    PlacementOrigin: TAffineVector; { 5C }
    PlacementCommitted: Boolean; { 68 }
    UseBlockSpacing: Boolean; { 69 }
    UseStartAngle: Boolean; { 6A }
    StartAngle: Single; { 6C }
    UseEndAngle: Boolean; { 70 }
    EndAngle: Single; { 74 }
    AlignWallLength: Boolean; { 78 }
    CastleWalls: TPersistentObjectList; { 7C }
  end;


implementation

end.
