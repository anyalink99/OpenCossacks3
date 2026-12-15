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
    PreviousBounds: TQuad;
    Direction: TAffineVector;
    Center: TAffineVector;
    Front: TAffineVector;
    Rear: TAffineVector;
    StateStack: TXStateMachineStack;
    Owner: TXArmies;
    StateName: AnsiString;
  end;

  TXPlayers = class(TOSWCadenceAbleComponent)
  public
    FItems: TPersistentObjectList;
    Project: TObject;
    FUpdateProgressIntervals: Boolean;
    FProgressSectionAutoClear: Boolean;
    FProgressSectionAutoClearInterval: Integer;
    FProgressEnabled: Boolean;
    FScenarios: TXScenarioList;
    FStretchLines: TXStretchLogicLinesCollection;
    ClassicDefence: TXFormationLogicBase;
    ClassicAttack: TXFormationLogicBase;
    DeepDefence: TXFormationLogicBase;
    DeepAttack: TXFormationLogicBase;
    RightFlankDefence: TXFormationLogicBase;
    RightFlankAttack: TXFormationLogicBase;
    LeftFlankDefence: TXFormationLogicBase;
    LeftFlankAttack: TXFormationLogicBase;
    AntiCover: TXFormationLogicBase;
    Line: TXFormationLogicBase;
    Point: TXFormationLogicBase;
    PointDot: TXFormationLogicBase;
    FRotate: TXFormationLogicRotate;
    FInitialArmyDist: Single;
    FDistKoef: Single;
    FPendingTargets: TPersistentObjectList;
    FLastDeltaTime: Double;
    FLastProgressTimes: TProgressTimes;
    FProgressThread: TXProgressPlayers;
    FProgressMaxDisabled: Boolean;
  end;

  TXPlayer = class(TObject)
  public
    FOwner: TXPlayers;
    FRace: TXRace;
    FCurrentPlayerName: AnsiString;
    FAllies: TPersistentObjectList;
    FEnemies: TPersistentObjectList;
    FObjectPartition: TXProgressPartition;
    FControlModeInt: TXControlMode;
    FProgressCounter: Integer;
    FStateMachine: TXStateMachine;
    FGroupsStateMachine: TXStateMachine;
    FsGlobalStateMachineEnabled: Boolean;
    FGroupsStateMachineEnabled: Boolean;
    FGroups: TXGroups;
    FGlobalStateMachineInterval: Integer;
    FGroupsStateMachineInterval: Integer;
    FGlobalStateElapsed: Single;
    FGroupsStateElapsed: Single;
    FEnabled: Boolean;
    StretchGroups: TXStretchGroupCollection;
    FRandomSeed: Integer;
    FRandomX: Integer;
    FRandomY: Integer;
    FGlobalBeforeSaveStateName: AnsiString;
    FGlobalAfterLoadStateName: AnsiString;
    FGroupsBeforeSaveStateName: AnsiString;
    FGroupsAfterLoadStateName: AnsiString;
    Armies: TXArmies;
    OpponentArmies: TXArmies;
    FScheduleEnabled: Boolean;
    FScheduledObjects: TPersistentObjectList;
    FScheduledGroups: TPersistentObjectList;
    FSkipSave: Boolean;
    FProgressOnLan: Boolean;
    FProgressOnEdit: Boolean;
    FProgressOnce: Boolean;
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
