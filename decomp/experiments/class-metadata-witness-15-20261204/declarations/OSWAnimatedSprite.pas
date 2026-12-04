unit OSWAnimatedSprite;

{ Declarations of the native unit OSWAnimatedSprite (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses Classes, OSWCollection;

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

  { Eighth route (class-metadata-witness-8): GLScene GLAnimatedSprite layout; FOwner typed with its nearest
    declarable ancestor (owner decision B2); setters are dep_<VA> boundaries of installed bodies. }
  TSpriteAnimMargins = class(TPersistent)
  private
    FOwner: TOSWCollectionItem;
    FLeft: Integer;
    FTop: Integer;
    FRight: Integer;
    FBottom: Integer;
    procedure dep_007ED19C(Value: Integer);
    procedure dep_007ED1AC(Value: Integer);
    procedure dep_007ED1BC(Value: Integer);
    procedure dep_007ED1CC(Value: Integer);
  published
    property Left: Integer read FLeft write dep_007ED19C;
    property Top: Integer read FTop write dep_007ED1AC;
    property Right: Integer read FRight write dep_007ED1BC;
    property Bottom: Integer read FBottom write dep_007ED1CC;
  end;

implementation

procedure TSpriteAnimFrame.dep_007ED094(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0A4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0B4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0C4(Value: Integer); begin end;

procedure TSpriteAnimMargins.dep_007ED19C(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1AC(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1BC(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1CC(Value: Integer); begin end;

end.
