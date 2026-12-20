unit XWallConstructor;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWVectorTypes;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXWallConstructor = class(TObject)
  private
    FProject: TObject; { 04 }
    Member0398: TAffineVector; { 08 }
    Member1047: TAffineVector; { 14 }
    Member0397: String; { 20 }
    Member1046: String; { 24 }
    FPlayers: TOSWCadenceAbleComponent; { 28 }
    FCastleTypes: TCollection; { 2C }
    FCastles: TCollection; { 30 }
    FCurrentCastle: TCollectionItem; { 34 }
    Member1166: TCollectionItem; { 38 }
    Member1195: TCollectionItem; { 3C }
    EndBlock: TCollectionItem; { 40 }
    Member1167: TCollectionItem; { 44 }
    Member1198: TCollectionItem; { 48 }
    Member1265: TCollectionItem; { 4C }
    Member0088: TCollectionItem; { 50 }
    FConstructorMode: Byte; { 54 }
    SelectionCount: Integer; { 58 }
    Member1104: TAffineVector; { 5C }
    Member1102: Boolean; { 68 }
    Member1239: Boolean; { 69 }
    Member1247: Boolean; { 6A }
    StartAngle: Single; { 6C }
    Member1243: Boolean; { 70 }
    EndAngle: Single; { 74 }
    Member0006: Boolean; { 78 }
    Member0045: TPersistentObjectList; { 7C }
  end;


implementation

end.
