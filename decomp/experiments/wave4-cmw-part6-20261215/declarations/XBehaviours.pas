unit XBehaviours;

interface

uses OSWParents;

type
  TXMoveRotateWaveBehaviour = class(TOSWMovement)
  protected
    FPitchAngle: Single;
    FRollAngle: Single;
    FTurnAngle: Single;
    FWavingAmpX: Single;
    FWavingAmpY: Single;
    FWavingAmpZ: Single;
    FWavingFreqX: Single;
    FWavingFreqY: Single;
    FWavingFreqZ: Single;
    FWaveTimeX: Single;
    FWaveTimeY: Single;
    FWaveTimeZ: Single;
    FWaveSinCosX: TXWaveSinCos;
    FWaveSinCosY: TXWaveSinCos;
    FWaveSinCosZ: TXWaveSinCos;
    FEnabled: Boolean;
    FForceMatrixOnDestroy: Boolean;
    FOnStatePathTravelStart: AnsiString;
    FOnStatePathTravelStop: AnsiString;
    FOnStateAllPathTravelledOver: AnsiString;
    FMovementPathPosition: TXMovementPathPosition;
    FMovementPathScale: TXMovementPathScale;
    FMovementPathRotate: TXMovementPathRotate;
    FOffsetTime: Single;
  end;

  TXTLFAnimationBehaviour = class(TOSWBehaviour)
  protected
    FObjects: TObject;
    FMatrices: TObject;
    FTLFObject: TObject;
    FLastFrame: Integer;
  end;

  TXTLFAnimationChildrenBehaviour = class(TOSWBehaviour)
  protected
    FObjects: TObject;
    FMatrices: TObject;
    FTLFObject: TObject;
    FLastFrame: Integer;
  end;

implementation

end.
