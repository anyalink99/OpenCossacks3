unit XCollisionTags;

{ Declarations of the native unit XCollisionTags (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo); methods are outside this description. }

interface

uses Classes;

type
  TXTileCollisionTag = class(TCollectionItem)
  private
    FTileBlock: String;
    FTag: Integer;
  published
    property TileBlock: String read FTileBlock write FTileBlock;
    property Tag: Integer read FTag write FTag;
  end;

  TXAngleCollisionTag = class(TCollectionItem)
  private
    FStartAngle: Single;
    FEndAngle: Single;
    FTag: Integer;
  published
    property StartAngle: Single read FStartAngle write FStartAngle;
    property EndAngle: Single read FEndAngle write FEndAngle;
    property Tag: Integer read FTag write FTag;
  end;

  TXTileCollisionTagCollection = class(TCollection)
  private
    FFileName: String;
  published
    property FileName: String read FFileName write FFileName;
  end;

  TXAngleCollisionTagCollection = class(TCollection)
  private
    FFileName: String;
  published
    property FileName: String read FFileName write FFileName;
  end;

implementation

end.
