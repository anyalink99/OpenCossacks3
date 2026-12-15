unit XTrackPoint;

interface

uses OSWParents;

type
  TXTrackPointPointInfo = class(TObject)
  public
    Position: TAffineVector;
    GroupStep: Integer;
    Flag: Byte;
  end;

  TXTrackPoint = class(TObject)
  public
    FMoveFlag: Boolean;
    FOwner: TOSWBaseSceneObject;
    FPoints: TObject;
    FOverridePosition: TAffineVector;
    FUseOverride: Boolean;
    FTargetPosition: TAffineVector;
    FMoveRate: Integer;
    FSpeed: Single;
    FTurnRate: Integer;
    FTurnSpeed: Single;
    FArrivalRadius: Single;
    FDirectionCosine: Single;
    FCurrentIndex: Cardinal;
    FMode: TXMovementMode;
    FTurnMode: TXTrackPointStates;
    FMoveAnimation: AnsiString;
    FStopAnimation: AnsiString;
    FStateDistance: Single;
    FStartScript: AnsiString;
    FStopState: AnsiString;
    FPointScript: AnsiString;
    FEndScript: AnsiString;
    FOverrideScript: AnsiString;
    FStopStateIndex: Integer;
    FMoveStateIndex: Integer;
    FMoveState: AnsiString;
    FTargetObject: TOSWBaseSceneObject;
    FFacingMode: TXObservationRotatingMode;
    FFacingOrigin: TAffineVector;
    FFacingDirection: TAffineVector;
    FFacingScript: AnsiString;
    FUseTurnPosition: Boolean;
    FTurnOrigin: TAffineVector;
    FTurnTarget: TAffineVector;
    FTurnDirection: TAffineVector;
    FArrowAngle: Single;
    FArrowStartSpeed: Single;
    FArrowSpeedFactor: Single;
    FTurnValueD0: Single;
    FArrowTime: Single;
    FArrowTargetEpsilonDistance: Single;
    FArrowAutoChangeDirection: Boolean;
    FTurnScript: AnsiString;
    FMovementTimeLeft: Single;
    FPathIndex: Integer;
    FPreset: TObject;
    FPresetPosition: Single;
    FRemainingDistance: Single;
    FGroupDistance: Single;
    FPresetPhase: TXTrackPointAction;
    FPresetTransition: TXTrackPointActionState;
    FPreviousPresetPhase: TXTrackPointAction;
    FAnimationMode: Boolean;
    FPreviousMove: TObject;
    FCurrentMove: TObject;
    FSelectBySpeed: Boolean;
    FMoveSpeed: Single;
    FRequestedSpeed: Single;
    FAlignmentToFlagman: Boolean;
    FUsingFlagmanSpeed: Boolean;
    FPresetScript: AnsiString;
    FPendingPreset: TObject;
    FPendingAnimation: AnsiString;
    FTurnAlignment: Single;
    FTurnAnimationCycles: Integer;
    FFormationIndex: Integer;
    FFormationPoints: TObject;
    FTrackPointFollowAutoMovement: Boolean;
    FTrackPointFollowMinMoveStep: Single;
    FTrackPointFollowMaxMoveStep: Single;
    FTrackPointFollowMinTurnStep: Single;
    FTrackPointFollowMaxTurnStep: Single;
    FTrackPointFollowMoveMaxRange: Single;
    FTrackPointFollowAnimMove: AnsiString;
    FTrackPointFollowAnimStand: AnsiString;
    FOnStateFollowTargetMoveAway: AnsiString;
    FFollowTargetMovedAway: Boolean;
    FActiveWallCell: TObject;
    FWantWallCell: TObject;
    FTargetWallCell: TObject;
    FUseSpeedScale: Boolean;
    FSpeedScale: Single;
    FSpeedOffset: Single;
    FSpeedIndex: Integer;
  end;

implementation

end.
