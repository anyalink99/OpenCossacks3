unit XCamera;

{ Batch 5 (XL): declared class layout for TXCamera; methods stay native. }

interface

uses Classes, OSWScene, OSWVectorTypes, OSWVectorLists, XGameObject;

type
  TXCameraRestrictInfo = record
    MinX, MaxX, MinZ, MaxZ: Single;
    MinTargetHeight, SphereHeight, MinSphereHeight: Single;
    SphereLength, MinSphereLength: Single;
  end;

  TXCameraElasticInfo = record
    HeightVelocityFactor, MoveVelocity, RotationVelocity: Single;
    TargetOffset, CameraOffset: Single;
    IntervalTime: Integer;
    StepTimeMove, StepTimeMoveDirection: Single;
    StepTimeMoveAccel, StepTimeMoveDecel: Single;
    StepTimeRotation, StepTimeTargetRaycast: Single;
    StepTimeCameraRaycast, StepTimeCameraDistance: Single;
  end;

  TXCameraFreeRotationInfo = record
    MinHeightMinAngle, MinHeightMaxAngle: Single;
    MaxHeightMinAngle, MaxHeightMaxAngle: Single;
    AngleLerpPower, MinDistToTargetObject: Single;
    MaxDistToTargetObject, MaxHeightLerpFactor: Single;
  end;

  TXCamera = class(TOSWCamera)
  private
    FOwner: TList; { E8 }
    FName: array[0..5] of Integer; { EC }
    FMoveStartX: Single; { 104 }
    FMoveStartZ: Single; { 108 }
    FMoveEndX: Single; { 10C }
    FMoveEndZ: Single; { 110 }
    FMoveToTarget: Boolean; { 114 }
    FEaseMovement: Boolean; { 115 }
    FMoveTime: Single; { 118 }
    FMoveDuration: Single; { 11C }
    FFollowTerrain: Boolean; { 120 }
    FMoveDirection: TAffineVector; { 124 }
    FTransitionTime: Single; { 130 }
    FCameraFrom: TAffineVector; { 134 }
    FTargetFrom: TAffineVector; { 140 }
    FCameraTo: TAffineVector; { 14C }
    FTargetTo: TAffineVector; { 158 }
    FTransitionActive: Boolean; { 164 }
    FViewDirection: TVector; { 168 }
    FViewUp: TVector; { 178 }
    FViewRight: TVector; { 188 }
    FViewLeft: TVector; { 198 }
    FHorizontalLeft: TAffineVector; { 1A8 }
    FHorizontalForward: TAffineVector; { 1B4 }
    FMoveScale: Single; { 1C0 }
    FRotateScale: Single; { 1C4 }
    FRelativeMarkQuarter: Byte; { 1C8 }
    FMoveToMarkObject: Boolean; { 1C9 }
    FTurnToMarkObject: Boolean; { 1CA }
    FTracking: Boolean; { 1CB }
    FFollowDistance: Single; { 1CC }
    FFollowOffset: TAffineVector; { 1D0 }
    FFollowObject: TObject; { 1DC }
    FFollowEnabled: Boolean; { 1E0 }
    FFollowObjectName: String; { 1E4 }
    FFollowGroupName: String; { 1E8 }
    FPositionDirty: Boolean; { 1EC }
    FRestrictInfo: TXCameraRestrictInfo; { 1F0 }
    FElasticInfo: TXCameraElasticInfo; { 214 }
    FFreeRotationInfo: TXCameraFreeRotationInfo; { 24C }
    FAllowElasticMode: Boolean; { 26C }
    FTransitionDirection: TAffineVector; { 270 }
    FDirectionFrom: TAffineVector; { 27C }
    FCurrentMoveVelocity: Single; { 288 }
    FMovingTargetOffset: Single; { 28C }
    FMovingCameraOffset: Single; { 290 }
    FElasticDistance: Single; { 294 }
    FHeightTarget: Single; { 298 }
    FElasticModes: Word; { 29C }
    FElasticRotateFactor: Single; { 2A0 }
    FElasticVRotateFactor: Single; { 2A4 }
    FElasticMoveFactor: Single; { 2A8 }
    FElapsedStepTime: array[0..7] of Double; { 2B0 }
    FElasticTargetObject: TXGameObject; { 2F0 }
    FFollowPosition: TAffineVector; { 2F4 }
    FCameraPosition: TAffineVector; { 300 }
    FTargetPosition: TAffineVector; { 30C }
    FNearestGroupIndex: Integer; { 318 }
    FBounded: Boolean; { 31C }
    FDisableAutoHeight: Boolean; { 31D }
    FProgressEnabled: Boolean; { 31E }
    FFreeRotation: Boolean; { 31F }
    FZoomRatio: Single; { 320 }
    FPitchAngle: Single; { 324 }
    FPitchMinimum: Single; { 328 }
    FPitchMaximum: Single; { 32C }
    FBoundaryPlayer: TObject; { 330 }
    FBoundary: TAffineVectorList; { 334 }
    FDistToGroups: Single; { 338 }
    FBoundaryRefreshInterval: Single; { 33C }
    FBoundaryRefreshProgress: Single; { 340 }
    FBoundaryInsetFactor: Single; { 344 }
    FBoundaryReturnDistance: Single; { 348 }
    FDynamicFocalLength: Boolean; { 34C }
    FMinFocalLength: Single; { 350 }
    FMaxFocalLength: Single; { 354 }
    FStartFocalLength: Single; { 358 }
    FEndFocalLength: Single; { 35C }
    FFocalLengthPower: Single; { 360 }
    FDynamicDOF: Boolean; { 364 }
    FPowerDOF: Single; { 368 }
    FLengthDOF: Single; { 36C }
    FMinLengthDOF: Single; { 370 }
    FMaxLengthDOF: Single; { 374 }
    FStartLengthDOF: Single; { 378 }
    FEndLengthDOF: Single; { 37C }
    FNearDOF: Single; { 380 }
    FMinNearDOF: Single; { 384 }
    FMaxNearDOF: Single; { 388 }
    FStartNearDOF: Single; { 38C }
    FEndNearDOF: Single; { 390 }
    FFarDOF: Single; { 394 }
    FMinFarDOF: Single; { 398 }
    FMaxFarDOF: Single; { 39C }
    FStartFarDOF: Single; { 3A0 }
    FEndFarDOF: Single; { 3A4 }
    FTargetObjectDistance: Single; { 3A8 }
    FMaxTargetHeight: Single; { 3AC }
    FSmoothedMaxTargetHeight: Single; { 3B0 }
    FDesiredTargetHeight: Single; { 3B4 }
    FFogDistance: Single; { 3B8 }
    FDynamicFogDepth: Boolean; { 3BC }
    FDynFogStart: Single; { 3C0 }
    FDynFogEnd: Single; { 3C4 }
    FDynFogDensity: Single; { 3C8 }
    FDynFogPower: Single; { 3CC }
    FDynFogOffset: Single; { 3D0 }
  end;


  TCamString = string[20];

  TXCameraInfo = record
    Name: TCamString;
    TargetX: Single;
    TargetY: Single;
    TargetZ: Single;
    PosX: Single;
    PosY: Single;
    PosZ: Single;
    DirX: Single;
    DirY: Single;
    DirZ: Single;
    UpX: Single;
    UpY: Single;
    UpZ: Single;
    FocalLength: Single;
    DepthOfView: Single;
    MoveScale: Single;
    RotateScale: Single;
    RelativeMarkQuarter: Byte;
    MoveToMarkObject: Boolean;
    TurnToMarkObject: Boolean;
    Tracking: Boolean;
    FollowDistance: Single;
    TrackingOffsetX: Single;
    TrackingOffsetY: Single;
    TrackingOffsetZ: Single;
    FollowObjectName: String;
    FollowGroupName: String;
    FollowEnabled: Boolean;
  end;

  { Wave 3 Batch 4 (Niotid): detached TypeInfo unit XCamera (0x7A50A4); $M- class with InitTable (two TXCameraInfo records). }
  TXCameraList = class(TList)
  private
    FSceneObject: TOSWBaseSceneObject; { 10 }
    FCurrentState: TXCameraInfo; { 14 }
    FPreviousState: TXCameraInfo; { 8C }
    FMapW: Integer; { 104 }
    FMapH: Integer; { 108 }
    FProject: TObject; { 10C }
    FSmoothingChange: Boolean; { 110 }
    FSmoothingTime: Single; { 114 }
    FDistToGroups: Single; { 118 }
    FMainCamera: TXCamera; { 11C TXCamera }
  end;

implementation

end.
