unit XBehaviours;

{ Declarations of the native unit XBehaviours (RTTI unit name): behaviours whose own fields are evidenced by the
  game code (declarations.json: the instructions of installed routines that read or write each field with its
  width; the names are the value names the class's own XML value reader passes for each field, the types those
  of the filer and value-reader calls). Methods are outside this description. }

interface

uses OSWScene, OSWVectorTypes;

type
  TXPoolBehaviour = class(TOSWBehaviour)
  private
    FTimeOut: Single;
    FPlayerRace: String;
    FPlayerName: String;
  end;

  TXThrowUpBehaviour = class(TOSWBehaviour)
  private
    FVelocity: TAffineVector;
    FGravity: TAffineVector;
    FTime: Single;
    FSpeedFactor: Single;
  end;

  TXDelayDestroyBehaviour = class(TOSWBehaviour)
  private
    FDelayTime: Single;
  end;

type
  TXTurnObjectBehaviour = class(TOSWBehaviour)
  private
    FTurnAngle: Single;
    FCurrentAngle: Single;
    FTimeInterval: Single;
    FEnabled: Boolean;
    procedure dep_0062183C(Value: Boolean);
  published
    property TurnAngle: Single read FTurnAngle write FTurnAngle;
    property CurrentAngle: Single read FCurrentAngle write FCurrentAngle;
    property TimeInterval: Single read FTimeInterval write FTimeInterval;
    property Enabled: Boolean read FEnabled write dep_0062183C;
  end;

implementation

procedure TXTurnObjectBehaviour.dep_0062183C(Value: Boolean); begin end;

end.
