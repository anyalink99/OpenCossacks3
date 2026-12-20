unit XCamera;
{$I oc3.inc}

{ Batch 5 (XL): declared class layout for TXCamera; methods stay native. }

interface

uses Classes, OSWScene, OSWVectorTypes, OSWVectorLists, XGameObject;

type
  TXCameraRestrictInfo = record
    MinX, MaxX, MinZ, MaxZ: Single;
    MinTargetHeight, SphereHeight, Member1074: Single;
    SphereLength, Member1075: Single;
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
    FField0502: Single; { 104 }
    FField0503: Single; { 108 }
    FField0497: Single; { 10C }
    FField0498: Single; { 110 }
    FField0506: Boolean; { 114 }
    FField0242: Boolean; { 115 }
    FMoveTime: Single; { 118 }
    FField0496: Single; { 11C }
    FField0302: Boolean; { 120 }
    FMoveDirection: TAffineVector; { 124 }
    FField0960: Single; { 130 }
    FField0149: TAffineVector; { 134 }
    FField0845: TAffineVector; { 140 }
    FField0151: TAffineVector; { 14C }
    FField0848: TAffineVector; { 158 }
    FField0957: Boolean; { 164 }
    FField1001: TVector; { 168 }
    FField1005: TVector; { 178 }
    FField1004: TVector; { 188 }
    FField1003: TVector; { 198 }
    FField0384: TAffineVector; { 1A8 }
    FField0383: TAffineVector; { 1B4 }
    FField0501: Single; { 1C0 }
    FField0712: Single; { 1C4 }
    FRelativeMarkQuarter: Byte; { 1C8 }
    FMoveToMarkObject: Boolean; { 1C9 }
    FTurnToMarkObject: Boolean; { 1CA }
    FTracking: Boolean; { 1CB }
    FField0294: Single; { 1CC }
    FField0299: TAffineVector; { 1D0 }
    FField0297: TObject; { 1DC }
    FField0295: Boolean; { 1E0 }
    FField0298: String; { 1E4 }
    FField0296: String; { 1E8 }
    FField0609: Boolean; { 1EC }
    FRestrictInfo: TXCameraRestrictInfo; { 1F0 }
    FElasticInfo: TXCameraElasticInfo; { 214 }
    FFreeRotationInfo: TXCameraFreeRotationInfo; { 24C }
    FField0100: Boolean; { 26C }
    FField0958: TAffineVector; { 270 }
    FField0228: TAffineVector; { 27C }
    FField0195: Single; { 288 }
    FField0508: Single; { 28C }
    FField0507: Single; { 290 }
    FElasticDistance: Single; { 294 }
    FHeightTarget: Single; { 298 }
    FField0244: Word; { 29C }
    FElasticRotateFactor: Single; { 2A0 }
    FElasticVRotateFactor: Single; { 2A4 }
    FElasticMoveFactor: Single; { 2A8 }
    FField0243: array[0..7] of Double; { 2B0 }
    FElasticTargetObject: TXGameObject; { 2F0 }
    FField0300: TAffineVector; { 2F4 }
    FCameraPosition: TAffineVector; { 300 }
    FTargetPosition: TAffineVector; { 30C }
    FField0525: Integer; { 318 }
    FBounded: Boolean; { 31C }
    FField0230: Boolean; { 31D }
    FProgressEnabled: Boolean; { 31E }
    FField0322: Boolean; { 31F }
    FField1028: Single; { 320 }
    FPitchAngle: Single; { 324 }
    FField0602: Single; { 328 }
    FField0601: Single; { 32C }
    FField0139: TObject; { 330 }
    FBoundary: TAffineVectorList; { 334 }
    FDistToGroups: Single; { 338 }
    FField0140: Single; { 33C }
    FField0141: Single; { 340 }
    FField0138: Single; { 344 }
    FField0142: Single; { 348 }
    FDynamicFocalLength: Boolean; { 34C }
    FMinFocalLength: Single; { 350 }
    FMaxFocalLength: Single; { 354 }
    FField0796: Single; { 358 }
    FField0247: Single; { 35C }
    FFocalLengthPower: Single; { 360 }
    FDynamicDOF: Boolean; { 364 }
    FPowerDOF: Single; { 368 }
    FField0423: Single; { 36C }
    FMinLengthDOF: Single; { 370 }
    FMaxLengthDOF: Single; { 374 }
    FField0797: Single; { 378 }
    FField0248: Single; { 37C }
    FField0524: Single; { 380 }
    FMinNearDOF: Single; { 384 }
    FMaxNearDOF: Single; { 388 }
    FField0798: Single; { 38C }
    FField0249: Single; { 390 }
    FField0279: Single; { 394 }
    FMinFarDOF: Single; { 398 }
    FMaxFarDOF: Single; { 39C }
    FField0795: Single; { 3A0 }
    FField0246: Single; { 3A4 }
    FField0847: Single; { 3A8 }
    FMaxTargetHeight: Single; { 3AC }
    FField0782: Single; { 3B0 }
    FField0223: Single; { 3B4 }
    FFogDistance: Single; { 3B8 }
    FField0241: Boolean; { 3BC }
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
    Member1078: Single;
    Member1140: Single;
    RelativeMarkQuarter: Byte;
    MoveToMarkObject: Boolean;
    TurnToMarkObject: Boolean;
    Tracking: Boolean;
    Member0535: Single;
    TrackingOffsetX: Single;
    TrackingOffsetY: Single;
    TrackingOffsetZ: Single;
    Member0538: String;
    Member0537: String;
    Member0536: Boolean;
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
