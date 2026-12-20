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
    FField0158: Boolean;
    FCIMaxProcessObject: Integer;
    FField0644: Integer;
    FMoveDirection: TAffineVector;
    FField0415: TAffineVector;
    FPreviousPosition: TAffineVector;
    FLastDirection: TAffineVector;
    FField0404: TAffineVector;
    FField0840: Integer;
    FField0120: Single;
    FField0128: Boolean;
    FProcessing: Boolean;
    FObstacle: TOSWBaseSceneObject;
    FField0633: TOSWBaseSceneObject;
    FField0121: TOSWBaseSceneObject;
    FField0129: TOSWBaseSceneObject;
    FField0290: Integer;
    FField0177: Boolean;
    FField0809: Boolean;
    FField0288: TOSWBaseSceneObject;
    FField0754: TOSWBaseSceneObject;
    FField0991: Boolean;
  end;

implementation

end.
