unit OSWMovement;

{ Declarations of the native unit OSWMovement (RTTI unit name). Fifth route (class-metadata-witness-5): own fields
  from the published PropInfo field readers (vector fields: the readers of their elements); the published setters
  are the installed static methods of the game, declared as dep_<VA> boundaries (declarations.json binds each to its
  PropInfo SetProc and ledger row). Field names of the GLScene ancestor (TGLPathNode). }

interface

uses Classes, OSWVectorTypes, OSWScene;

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

  TOSWMovementPaths = class(TCollection)
  private
    FOwner: TPersistent;
  end;

  { W67-2 type stub (RTTI unit name OSWMovement): PropType of TOSWMovement.ActivePath (a path item of
    TOSWMovementPaths) }
  TOSWMovementPath = class(TCollectionItem);

  { Eighty-second route (FREE20): the movement behaviour (paths of path nodes; GLScene GLMovement fork). }
  TOSWMovement = class(TOSWBehaviour)
  private
    FPaths: TOSWMovementPaths;                   { 0C }
    FAutoStartNextPath: Boolean;                 { 10 }
    FActivePathIndex: Integer;                   { 14 }
    FUnknown18: Integer;                         { 18; only written (zero) by the constructor; role not evidenced }
    FUnknown1C: Integer;                         { 1C; only written (zero) by the constructor; role not evidenced }
    FUnknown20: Integer;                         { 20; only written (zero) by the constructor; role not evidenced }
    FUnknown24: Integer;                         { 24; only written (zero) by the constructor; role not evidenced }
    FUnknown28: Integer;                         { 28; only written (zero) by the constructor; role not evidenced }
    FUnknown2C: Integer;                         { 2C; only written (zero) by the constructor; role not evidenced }
    procedure dep_00605C44(Value: Integer);
    function dep_00605D08: TOSWMovementPath;
    procedure dep_00605D20(Value: TOSWMovementPath);
  published
    property Paths: TOSWMovementPaths read FPaths;
    property AutoStartNextPath: Boolean read FAutoStartNextPath write FAutoStartNextPath;
    property ActivePathIndex: Integer read FActivePathIndex write dep_00605C44;
    property ActivePath: TOSWMovementPath read dep_00605D08 write dep_00605D20;
  end;

implementation

procedure TOSWMovement.dep_00605C44(Value: Integer); begin end;
function TOSWMovement.dep_00605D08: TOSWMovementPath; begin end;
procedure TOSWMovement.dep_00605D20(Value: TOSWMovementPath); begin end;

procedure TOSWPathNode.dep_00604A40(Index: Integer; Value: Single); begin end;
procedure TOSWPathNode.dep_00604A68(Index: Integer; Value: Single); begin end;
procedure TOSWPathNode.dep_00604A90(Index: Integer; Value: Single); begin end;
procedure TOSWPathNode.dep_00604AB8(Value: Single); begin end;

end.
