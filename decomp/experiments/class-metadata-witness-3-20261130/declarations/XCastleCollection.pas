unit XCastleCollection;

{ Classes of the native unit XCastleCollection (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes;

type
  TXBlockVariationCollection = class(TCollection);
  TXCastleCollection = class(TCollection);
  TXWallBlockCollection = class(TCollection);
  TXMainWallBlockCollection = class(TXWallBlockCollection);

type
  TXBlockVariationItem = class(TCollectionItem)
  private
    FIncludedWallBlocks: TList;
    FName: String;
  published
    property IncludedWallBlocks: TList read FIncludedWallBlocks write FIncludedWallBlocks;
    property Name: String read FName write FName;
  end;

  TXWallBlockItem = class(TCollectionItem)
  private
    FName: String;
    FBaseName: String;
    FChildren: TXWallBlockCollection;
    FOffsetX: Single;
    FOffsetY: Single;
    FOffsetZ: Single;
  published
    property Name: String read FName write FName;
    property BaseName: String read FBaseName write FBaseName;
    property Children: TXWallBlockCollection read FChildren;
    property OffsetX: Single read FOffsetX write FOffsetX;
    property OffsetY: Single read FOffsetY write FOffsetY;
    property OffsetZ: Single read FOffsetZ write FOffsetZ;
  end;

  TXCastleItem = class(TCollectionItem)
  private
    FName: String;
    FRaceName: String;
    Fplayername: String;
    FCastleIndex: Integer;
    FMainWallBlocks: TXMainWallBlockCollection;
  published
    property Name: String read FName write FName;
    property RaceName: String read FRaceName write FRaceName;
    property playername: String read Fplayername write Fplayername;
    property CastleIndex: Integer read FCastleIndex write FCastleIndex;
    property MainWallBlocks: TXMainWallBlockCollection read FMainWallBlocks write FMainWallBlocks;
  end;

implementation

end.
