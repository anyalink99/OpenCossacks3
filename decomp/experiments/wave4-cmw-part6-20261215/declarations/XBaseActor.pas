unit XBaseActor;

interface

uses Classes, OSWParents;

type
  TXActorOption = (aoNone, aoRenderOptimize);
  TXActorOptions = set of TXActorOption;
  TXBaseActorRenderOptimizeOption = (barooNone, barooSkipBounds, barooSkipNormals);
  TXBaseActorRenderOptimizeOptions = set of TXBaseActorRenderOptimizeOption;

  TXBaseActor = class(TOSWBaseMesh)
  public
    FFrameHandles: TObject;
    FStartFrame: Integer;
    FEndFrame: Integer;
    FActorType: TActorAnimationReference;
    FCurrentFrame: Integer;
    FCurrentFrameDelta: Single;
    FFrameInterpolation: TActorFrameInterpolation;
    FInterval: Integer;
    FOrignInterval: Integer;
    FAnimationMode: TActorAnimationMode;
    FOnFrameChanged: TNotifyEvent;
    FOnEndFrameReached: TNotifyEvent;
    FOnStartFrameReached: TNotifyEvent;
    FAnimations: TObject;
    FCurrentFrameBlend: Integer;
    FStartFrameBlend: Integer;
    FEndFrameBlend: Integer;
    FOptions: TXActorOptions;
    FMaterialIndex: Integer;
    FOnMaterialChanged: TNotifyEvent;
    FRenderOptimizeOptions: TXBaseActorRenderOptimizeOptions;
    FRootFrame: TObject;
    FGotColors: Boolean;
    FScaleFrames: Integer;
    FIdentityTLFFrame: Integer;
  end;

implementation

end.
