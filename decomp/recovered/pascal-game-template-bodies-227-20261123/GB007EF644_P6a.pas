unit GB007EF644_P6a;
//VA 007EF644
//SYM TOSWAnimatedSprite.NextFrame
//NOTE hand-written: GLScene TGLAnimatedSprite.NextFrame port (frame step, end/start/changed events, mode case via jump table); enum names from RTTI
interface
uses Classes;
type
TSpriteAnimationMode = (samNone, samPlayOnce, samLoop, samBounceForward, samBounceBackward, samLoopBackward);
TSpriteFrameDimensions = (sfdAuto, sfdManual);
TOSWCollection = class;
TOSWCollectionItem = class(TPersistent)
private
  FOwner: TOSWCollection;
  FName: AnsiString;
end;
TOSWCollection = class(TPersistent)
private
  FOwner: TPersistent;
  FList: TList;
  FCount: Integer;
public
  function dep_004C49A8(Index: Integer): TOSWCollectionItem;
  property Count: Integer read FCount;
  property Items[Index: Integer]: TOSWCollectionItem read dep_004C49A8; default;
end;
TSpriteAnimFrameList = class(TOSWCollection)
end;
TSpriteAnimation = class(TOSWCollectionItem)
private
  FCurrentFrame: Integer;
  FStartFrame: Integer;
  FEndFrame: Integer;
  FFrameWidth: Integer;
  FFrameHeight: Integer;
  FInterval: Integer;
  FFrames: TSpriteAnimFrameList;
  FLibMaterialName: AnsiString;
  FLibMaterialCached: TObject;
  FField30: Integer;  { not published }
  FDimensions: TSpriteFrameDimensions;
  procedure dep_007ED6C8(const Value: Integer);
public
  property CurrentFrame: Integer read FCurrentFrame write dep_007ED6C8;
  property StartFrame: Integer read FStartFrame write FStartFrame;
  property EndFrame: Integer read FEndFrame write FEndFrame;
  property Frames: TSpriteAnimFrameList read FFrames;
  property Dimensions: TSpriteFrameDimensions read FDimensions;
end;
TOSWAnimatedSprite = class(TComponent)
private
  FInheritedFields: array[$30..$9F] of Byte;
  FAnimations: TOSWCollection;
  FMaterialLibrary: TObject;
  FAnimationIndex: Integer;
  FInterval: Integer;
  FPixelRatio: Integer;
  FRotation: Single;
  FMirrorU: Boolean;
  FMirrorV: Boolean;
  FAnimationMode: TSpriteAnimationMode;
  FFieldsBB: array[$BB..$C7] of Byte;
  FOnFrameChanged: TNotifyEvent;
  FOnEndFrameReached: TNotifyEvent;
  FOnStartFrameReached: TNotifyEvent;
public
  procedure dep_007EF89C(const val: TSpriteAnimationMode);
  procedure NextFrame;
  property AnimationMode: TSpriteAnimationMode read FAnimationMode write dep_007EF89C;
end;
implementation
function TOSWCollection.dep_004C49A8(Index: Integer): TOSWCollectionItem; begin Result := nil; end;
procedure TSpriteAnimation.dep_007ED6C8(const Value: Integer); begin end;
procedure TOSWAnimatedSprite.dep_007EF89C(const val: TSpriteAnimationMode); begin end;
procedure TOSWAnimatedSprite.NextFrame;
var
  currentFrame, startFrame, endFrame: Integer;
  anim: TSpriteAnimation;
begin
  if (FAnimationIndex = -1) or (FAnimationIndex >= FAnimations.Count) then Exit;
  anim := TSpriteAnimation(FAnimations.Items[FAnimationIndex]);
  currentFrame := anim.CurrentFrame;
  if anim.Dimensions = sfdManual then begin
    startFrame := 0;
    endFrame := anim.Frames.Count - 1;
  end else begin
    startFrame := anim.StartFrame;
    endFrame := anim.EndFrame;
  end;
  case AnimationMode of
    samPlayOnce, samLoop, samBounceForward: begin
      if (currentFrame = endFrame) and Assigned(FOnEndFrameReached) then
        FOnEndFrameReached(Self);
      Inc(currentFrame);
    end;
    samBounceBackward, samLoopBackward: begin
      if (currentFrame = startFrame) and Assigned(FOnStartFrameReached) then
        FOnStartFrameReached(Self);
      Dec(currentFrame);
    end;
  end;
  if (AnimationMode <> samNone) and Assigned(FOnFrameChanged) then
    FOnFrameChanged(Self);
  case AnimationMode of
    samPlayOnce:
      if currentFrame > endFrame then AnimationMode := samNone;
    samLoop:
      if currentFrame > endFrame then currentFrame := startFrame;
    samBounceForward:
      if currentFrame = endFrame then AnimationMode := samBounceBackward;
    samLoopBackward:
      if currentFrame < startFrame then currentFrame := endFrame;
    samBounceBackward:
      if currentFrame = startFrame then AnimationMode := samBounceForward;
  end;
  anim.CurrentFrame := currentFrame;
end;
end.
