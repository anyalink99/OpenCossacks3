unit OSWMovement;

{ Declarations of the native unit OSWMovement (RTTI unit name). Fifth route (class-metadata-witness-5): own fields
  from the published PropInfo field readers (vector fields: the readers of their elements); the published setters
  are the installed static methods of the game, declared as dep_<VA> boundaries (declarations.json binds each to its
  PropInfo SetProc and ledger row). Field names of the GLScene ancestor (TGLPathNode). }

interface

uses Classes, OSWVectorTypes, OSWScene, OSWObjects;

type
  TOSWPathNode = class(TCollectionItem)
  private
    FPosition: TVector;
    FScale: TVector;
    FRotation: TVector;
    FSpeed: Single;
    procedure dep_00604A40(Index: Integer; Value: Single);
    procedure dep_00604A68(Index: Integer; Value: Single);
    procedure dep_00604A90(Index: Integer; Value: Single);
    procedure dep_00604AB8(Value: Single);
  published
    property X: Single index 0 read FPosition[0] write dep_00604A40;
    property Y: Single index 1 read FPosition[1] write dep_00604A40;
    property Z: Single index 2 read FPosition[2] write dep_00604A40;
    property PitchAngle: Single index 0 read FRotation[0] write dep_00604A68;
    property TurnAngle: Single index 1 read FRotation[1] write dep_00604A68;
    property RollAngle: Single index 2 read FRotation[2] write dep_00604A68;
    property ScaleX: Single index 0 read FScale[0] write dep_00604A90;
    property ScaleY: Single index 1 read FScale[1] write dep_00604A90;
    property ScaleZ: Single index 2 read FScale[2] write dep_00604A90;
    property Speed: Single read FSpeed write dep_00604AB8;
  end;

  { TCollection descendants with their own owner field, evidenced by the installed GetOwner overrides (dynamic:
    Result := [Self+18]); FOwner as in TOwnedCollection. }
  TOSWPathNodes = class(TCollection)
  private
    FOwner: TPersistent;
  end;

  { Sixty-first route (class-metadata-witness-61, ANON17): the movement path, a fork of GLScene's TGLMovementPath:
    published properties of the RTTI record; the other fields carry the GLScene names of the same roles (the filer
    routines keep TGLMovementPath's order). Undeclared classes take their nearest declared ancestor (B2: FPathLine is a
    TOSWLines, the three spline controls are TCubicSpline objects). declarations.json cites the native accesses. }
  TOSWMovementPath = class(TCollectionItem)
  private
    FPathLine: TOSWImmaterialSceneObject;        { 0C TOSWLines in the game (B2) }
    FShowPath: Boolean;                          { 10 }
    FPathSplineMode: TLineSplineMode;            { 11 }
    FNodes: TOSWPathNodes;                       { 14 }
    FStartTime: Double;                          { 18 }
    FInitialTime: Double;                        { 20 }
    FEstimateTime: Double;                       { 28 }
    FCurrentNode: TOSWPathNode;                  { 30 }
    FInTravel: Boolean;                          { 34 }
    FLooped: Boolean;                            { 35 }
    FName: String;                               { 38 }
    MotionSplineControl: TObject;                { 3C TCubicSpline in the game (B2) }
    RotationSplineControl: TObject;              { 40 TCubicSpline in the game (B2) }
    ScaleSplineControl: TObject;                 { 44 TCubicSpline in the game (B2) }
    FOnTravelStart: TNotifyEvent;                { 48 }
    FOnTravelStop: TNotifyEvent;                 { 50 }
    FCurrentNodeIndex: Integer;                  { 58 }
    procedure dep_00604EDC(Value: TLineSplineMode);
    procedure dep_006057F4(const Value: Double);
    procedure dep_00604F40(Value: Boolean);
  published
    property Name: String read FName write FName;
    property PathSplineMode: TLineSplineMode read FPathSplineMode write dep_00604EDC;
    property StartTime: Double read FStartTime write dep_006057F4;
    property EstimateTime: Double read FEstimateTime;
    property Looped: Boolean read FLooped write FLooped;
    property Nodes: TOSWPathNodes read FNodes;
    property ShowPath: Boolean read FShowPath write dep_00604F40;
  end;

  TOSWMovementPaths = class(TCollection)
  private
    FOwner: TPersistent;
  end;

implementation

procedure TOSWMovementPath.dep_00604EDC(Value: TLineSplineMode); begin end;
procedure TOSWMovementPath.dep_006057F4(const Value: Double); begin end;
procedure TOSWMovementPath.dep_00604F40(Value: Boolean); begin end;

procedure TOSWPathNode.dep_00604A40(Index: Integer; Value: Single); begin end;
procedure TOSWPathNode.dep_00604A68(Index: Integer; Value: Single); begin end;
procedure TOSWPathNode.dep_00604A90(Index: Integer; Value: Single); begin end;
procedure TOSWPathNode.dep_00604AB8(Value: Single); begin end;

end.
