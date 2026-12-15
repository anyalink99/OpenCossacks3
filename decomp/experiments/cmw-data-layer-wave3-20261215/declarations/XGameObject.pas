unit XGameObject;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWScene, OSWVectorTypes, XCollisionMask, XLODProxyActor, XProperty, XShaderLOD, XAnimation;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXGameObject = class(TOSWBaseSceneObject)
  private
    FActive: Boolean; { A0 }
    FActor: TXLODProxyActor; { A4 }
    FOwnerPlayer: TObject; { A8 }
    FGroup: Pointer; { AC }
    FStateTargetObject: TObject; { B0 }
    FLastCollisionOther: TXGameObject; { B4 }
    FStateTargetPosition: TAffineVector; { B8 }
    FSTArrowAngle: Single; { C4 }
    FObjectData: TXProperties; { C8 }
    FMoveData: TObject; { CC }
    FCollisionData: TXCollisionInterface; { D0 }
    FAnimationController: TXAnimationController; { D4 }
    FDecal: TOSWCustomSceneObject; { D8 }
    FLocalUp: TAffineVector; { DC }
    FCachedUp: TAffineVector; { E8 }
    FLocalDirection: TAffineVector; { F4 }
    FCachedDirection: TAffineVector; { 100 }
    FDirectionCacheDirty: Boolean; { 10C }
    FOnHeightChanged: TNotifyEvent; { 110 }
    OnAnimationEndFrame: TNotifyEvent; { 118 }
    OnAnimationStartFrame: TNotifyEvent; { 120 }
    FOnStateFrameChanged: String; { 128 }
    FOnStateEndFrameReached: String; { 12C }
    FOnStateStartFrameReached: String; { 130 }
    FOnStateFrameChangedIndex: Integer; { 134 }
    FOnStateEndFrameReachedIndex: Integer; { 138 }
    FOnStateStartFrameReachedIndex: Integer; { 13C }
    FStateInterval: Single; { 140 }
    FLastStateTime: Double; { 148 }
    FPicked: Boolean; { 150 }
    FHeightCollisionCount: Integer; { 154 }
    FGroupValue: Integer; { 158 }
    FHeightUpdated: Boolean; { 15C }
    FCollisionEnterState: Integer; { 160 }
    FCollisionExitState: Integer; { 164 }
    FCollisionIndex1: Integer; { 168 }
    FCollisionIndex2: Integer; { 16C }
    FCollidedTag: Integer; { 170 }
    FUniqueID: Integer; { 174 }
    FScheduledDelay: Single; { 178 }
    FScheduledState: Integer; { 17C }
    FRenderPool: TObject; { 180 }
    FShaderRenderPool: TXRenderShaderLODList; { 184 }
    FStatesTagDirect: Integer; { 188 }
    FPrevStatesTag: Integer; { 18C }
    FStateChanges: Byte; { 190 }
    DynamicUniforms: TObject; { 194 }
    FCollisionInertia: TObject; { 198 }
    FCollisionParticipation: Boolean; { 19C }
    FProgressSection: TObject; { 1A0 }
    FTagPathDataThread: Integer; { 1A4 }
    FSaveFlag: Boolean; { 1A8 }
    FGroundHeight: TNotifyEvent; { 1B0 }
  end;


implementation

end.
