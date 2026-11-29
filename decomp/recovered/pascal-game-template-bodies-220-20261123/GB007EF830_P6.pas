unit GB007EF830_P6;
//VA 007EF830
//SYM TOSWAnimatedSprite.SetAnimationIndex
//NOTE hand-written: AnimationIndex setter (GLScene-style animated sprite); enum names from RTTI
interface
uses Classes;
type
TSpriteAnimationMode = (samNone, samPlayOnce, samLoop, samBounceForward, samBounceBackward, samLoopBackward);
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
TSpriteAnimation = class(TOSWCollectionItem)
private
  FCurrentFrame: Integer;
  FStartFrame: Integer;
  FEndFrame: Integer;
  procedure dep_007ED6C8(const Value: Integer);
public
  property CurrentFrame: Integer read FCurrentFrame write dep_007ED6C8;
  property StartFrame: Integer read FStartFrame write FStartFrame;
  property EndFrame: Integer read FEndFrame write FEndFrame;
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
public
  procedure SetAnimationIndex(const val: Integer);
end;
implementation
function TOSWCollection.dep_004C49A8(Index: Integer): TOSWCollectionItem; begin Result := nil; end;
procedure TSpriteAnimation.dep_007ED6C8(const Value: Integer); begin end;
procedure TOSWAnimatedSprite.SetAnimationIndex(const val: Integer);
begin
  if val <> FAnimationIndex then begin
    FAnimationIndex := val;
    if FAnimationIndex < 0 then FAnimationIndex := -1;
    if (FAnimationIndex <> -1) and (FAnimationIndex < FAnimations.Count) then
      with TSpriteAnimation(FAnimations[FAnimationIndex]) do
        case FAnimationMode of
          samNone, samPlayOnce, samLoop, samBounceForward: CurrentFrame := StartFrame;
          samBounceBackward, samLoopBackward: CurrentFrame := EndFrame;
        end;
  end;
end;
end.
