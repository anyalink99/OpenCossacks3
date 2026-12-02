unit OSWAnimatedSprite;

{ Declarations of the native unit OSWAnimatedSprite (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses OSWCollection;

type
  TSpriteAnimFrame = class(TOSWCollectionItem)
  private
    FOffsetX: Integer;
    FOffsetY: Integer;
    FWidth: Integer;
    FHeight: Integer;
    procedure dep_007ED094(Value: Integer);
    procedure dep_007ED0A4(Value: Integer);
    procedure dep_007ED0B4(Value: Integer);
    procedure dep_007ED0C4(Value: Integer);
  published
    property OffsetX: Integer read FOffsetX write dep_007ED094;
    property OffsetY: Integer read FOffsetY write dep_007ED0A4;
    property Width: Integer read FWidth write dep_007ED0B4;
    property Height: Integer read FHeight write dep_007ED0C4;
  end;

  TSpriteAnimFrameList = class(TOSWCollection);

  TSpriteAnimationList = class(TOSWCollection);

implementation

procedure TSpriteAnimFrame.dep_007ED094(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0A4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0B4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0C4(Value: Integer); begin end;

end.
