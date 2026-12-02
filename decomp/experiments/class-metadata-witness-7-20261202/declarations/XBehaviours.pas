unit XBehaviours;

{ Declarations of the native unit XBehaviours (RTTI unit name): behaviours whose own fields are evidenced by the
  game code (declarations.json: the instructions of installed routines that read or write each field with its
  width; the names are the value names the class's own XML value reader passes for each field, the types those
  of the filer and value-reader calls). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWVectorTypes, OSWPersistentClasses;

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

type
  { Sixth route (class-metadata-witness-6): behaviours holding a list of game objects. The list is the OSW fork's
    TPersistentObjectList that the installed constructor creates (seventh route: its real class; the sixth route
    declared it with its nearest declarable ancestor,
    owner decision B2); the Boolean's name is the value name the class's own XML value reader (slot 26) passes for it,
    the list's name the reader's sub-command name. }
  TXProgressChildrenBehaviour = class(TOSWBehaviour)
  private
    FFullProgress: Boolean;
    FProgressObjects: TPersistentObjectList;
  end;

  TXDecalChildrenBehaviour = class(TOSWBehaviour)
  private
    FDecals: TPersistentObjectList;
    FDoCleanOnDestroy: Boolean;
  end;

  TXDelayDestroyListBehaviour = class(TOSWBehaviour)
  private
    FDestroyList: TPersistentObjectList;
    FCleanOnDestroy: Boolean;
  end;

implementation

procedure TXTurnObjectBehaviour.dep_0062183C(Value: Boolean); begin end;

end.
