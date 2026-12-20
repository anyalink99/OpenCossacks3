unit XPlayer;

interface

uses
  Classes, Wave4Base, XRace, XGroup, XScenario;

type
  TXPlayers = class;
  TXPlayer = class;
  TXProgressPlayers = class;

  TXArmy = class(TObject)
  public
    Name: AnsiString;
    Groups: TPersistentObjectList;
    Bounds: TQuad;
    Member1110: TQuad;
    Direction: TAffineVector;
    Center: TAffineVector;
    Front: TAffineVector;
    Rear: TAffineVector;
    Member1199: TXStateMachineStack;
    Owner: TXArmies;
    StateName: AnsiString;
  end;

  TXPlayers = class(TOSWCadenceAbleComponent)
  public
    FItems: TPersistentObjectList;
    Project: TObject;
    FField0975: Boolean;
    FField0652: Boolean;
    FField0653: Integer;
    FProgressEnabled: Boolean;
    FScenarios: TXScenarioList;
    FField0828: TXStretchLogicLinesCollection;
    ClassicDefence: TXFormationLogicBase;
    ClassicAttack: TXFormationLogicBase;
    DeepDefence: TXFormationLogicBase;
    DeepAttack: TXFormationLogicBase;
    RightFlankDefence: TXFormationLogicBase;
    RightFlankAttack: TXFormationLogicBase;
    LeftFlankDefence: TXFormationLogicBase;
    LeftFlankAttack: TXFormationLogicBase;
    Member0013: TXFormationLogicBase;
    Line: TXFormationLogicBase;
    Point: TXFormationLogicBase;
    PointDot: TXFormationLogicBase;
    FRotate: TXFormationLogicRotate;
    FField0391: Single;
    FField0235: Single;
    FField0598: TPersistentObjectList;
    FLastDeltaTime: Double;
    FField0417: TProgressTimes;
    FField0654: TXProgressPlayers;
    FField0646: Boolean;
  end;

  TXPlayer = class(TObject)
  public
    FOwner: TXPlayers;
    FRace: TXRace;
    FField0196: AnsiString;
    FField0099: TPersistentObjectList;
    FEnemies: TPersistentObjectList;
    FField0534: TXProgressPartition;
    FField0178: TXControlMode;
    FField0645: Integer;
    FStateMachine: TXStateMachine;
    FGroupsStateMachine: TXStateMachine;
    Member0769: Boolean;
    FGroupsStateMachineEnabled: Boolean;
    FGroups: TXGroups;
    FGlobalStateMachineInterval: Integer;
    FGroupsStateMachineInterval: Integer;
    FField0336: Single;
    FField0369: Single;
    FEnabled: Boolean;
    Member1203: TXStretchGroupCollection;
    FRandomSeed: Integer;
    FField0673: Integer;
    FField0674: Integer;
    FField0335: AnsiString;
    FField0334: AnsiString;
    FField0367: AnsiString;
    FField0366: AnsiString;
    Armies: TXArmies;
    Member1090: TXArmies;
    FField0747: Boolean;
    FField0745: TPersistentObjectList;
    FField0744: TPersistentObjectList;
    FField0779: Boolean;
    FField0649: Boolean;
    FField0648: Boolean;
    FField0647: Boolean;
  end;

  TXProgressPlayers = class(TThread)
  public
    FPlayers: TXPlayers;
    FTimes: TProgressTimes;
    FPlayerIndex: Integer;
    procedure Execute; override;
  end;

implementation

procedure TXProgressPlayers.Execute;
begin
end;

end.
