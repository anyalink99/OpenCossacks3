unit XCollisionInertia;

interface

uses OSWParents;

type
  TXCollisionInertia = class(TObject)
  public
    FOwner: TOSWBaseSceneObject;
    FCIMovable: Boolean;
    FCIMass: Single;
    FCIIntersectRadius: Single;
    FCIMaxDistKoef: Single;
    FCIDeltaStep: Single;
    FCIRotationSpeed: Single;
    FCIStuckAngle: Single;
    FCIEpsilonAngle: Single;
    FCIEpsilonShift: Single;
    FCIEpsilonMove: Single;
    FCIDistExtPointEpsilon: Single;
    FCIAvoidPointMaxAngle: Single;
    FCIMaxCollideCounter: Integer;
    FCIBuildExtPoints: Boolean;
    FCIMaxProcessObject: Integer;
    FProcessedCount: Integer;
    FMoveDirection: TAffineVector;
    FLastPosition: TAffineVector;
    FPreviousPosition: TAffineVector;
    FLastDirection: TAffineVector;
    FLastAvoidancePoint: TAffineVector;
    FStuckCount: Integer;
    FAvoidanceAngle: Single;
    FBlockedByStatic: Boolean;
    FProcessing: Boolean;
    FObstacle: TOSWBaseSceneObject;
    FPreviousObstacle: TOSWBaseSceneObject;
    FAvoidedObstacle: TOSWBaseSceneObject;
    FBlockingObject: TOSWBaseSceneObject;
    FFixedContactCount: Integer;
    FContactWithBlocker: Boolean;
    FStaticContact: Boolean;
    FFirstContact: TOSWBaseSceneObject;
    FSecondContact: TOSWBaseSceneObject;
    FUsingAvoidancePoint: Boolean;
  end;

implementation

end.
