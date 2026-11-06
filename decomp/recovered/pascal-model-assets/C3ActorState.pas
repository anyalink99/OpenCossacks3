unit C3ActorState;
{ Native actor state recovery. Native scene/lifetime services remain explicit
  boundaries in C3ActorStateABI. No source VMT replaces an engine VMT. }
{$C-}{$R-}
interface
uses Classes,SysUtils,C3MeshNative,C3MeshGeometry,C3ModelMeshABI,C3ActorStateABI;
type
 TActorAnimation=class(TCollectionItem)
 public
  Name:String;StartFrame,EndFrame,AAGroup:Integer;
  procedure Assign(Source:TPersistent);override;
 end;
 TActorAnimations=class(TCollection)
 public
  NativeResourceName:AnsiString;
  constructor Create;
  function GetItem(Index:Integer):TActorAnimation;
  function Add:TActorAnimation;
  function FindName(const Name:String):TActorAnimation;
  function FindAnimationID(const Name:String):Integer;
  property Items[Index:Integer]:TActorAnimation read GetItem;default;
 end;
 TActorMode=(amNone,amPlayOnce,amLoop,amBounceForward,amBounceBackward,amBackward);
 TActorReference=(arMorph,arSkeleton,arNone,arOSM);
 TActorInterpolation=(aiNone,aiLinear);
 TActorOptions=set of (aoNone,aoNormalizeNormals);
 TActorRenderOptions=set of(aroCompileOnRequest,aroOther);
 TActor=class(TActorBaseMesh)
 public
  NativeDC:Pointer;DisplayLists:TActorObjectList;
  FStartFrame,FEndFrame:Integer;FReference:TActorReference;
  FCurrentFrame:Integer;FCurrentFrameDelta:Single;FFrameInterpolation:TActorInterpolation;
  FInterval,FOriginalInterval:Integer;FAnimationMode:TActorMode;
  FOnFrameChanged,FOnEndFrameReached,FOnStartFrameReached:TNotifyEvent;
  FAnimations:TActorAnimations;FCurrentFrameBlend,FStartFrameBlend,FEndFrameBlend:Integer;
  FOptions:TActorOptions;FMaterialIndex:Integer;FOnMaterialChanged:TNotifyEvent;
  FRenderOptions:TActorRenderOptions;Frame:TSkeletonFrameView;UseLocalTransform:Boolean;FrameStep:Integer;FTransformFrameCount:Integer;
  procedure E4;virtual;abstract;procedure E8;virtual;abstract;procedure Initialize;virtual;
  constructor Create(AOwner:TComponent);override;
  procedure Assign(Source:TPersistent);override;
  procedure SetCurrentFrame(Value:Integer);procedure SetStartFrame(Value:Integer);procedure SetEndFrame(Value:Integer);
  procedure SetAnimations(Value:TActorAnimations);procedure SetOptions(const Value:TActorOptions);
  function NextBlendFrameIndex:Integer;function NextFrameIndex:Integer;
  procedure NextFrame(Steps:Integer=1);
  procedure PrepareMesh;override;procedure ResetMaterial;
  function FrameCount:Integer;
  procedure Synchronize(ReferenceActor:TActor);
  procedure SetMaterialIndex(Value:Integer);function MaterialCount:Integer;
  procedure SetRenderOptions(const Value:TActorRenderOptions);
  function BoneMatrix(Index:Integer):TActorMatrix;
  function BonePosition(Index:Integer):TVector;
  property CurrentFrame:Integer read FCurrentFrame write SetCurrentFrame;
 end;
implementation
const cDirectDraw:TActorStyles=[asDirectDraw];
procedure TActorAnimation.Assign(Source:TPersistent);
begin if Source is TActorAnimation then begin Name:=TActorAnimation(Source).Name;StartFrame:=TActorAnimation(Source).StartFrame;EndFrame:=TActorAnimation(Source).EndFrame;AAGroup:=TActorAnimation(Source).AAGroup;end else inherited;end;
constructor TActorAnimations.Create;begin inherited Create(TActorAnimation);end;
function TActorAnimations.GetItem(Index:Integer):TActorAnimation;begin Result:=TActorAnimation(inherited Items[Index]);end;
function TActorAnimations.Add:TActorAnimation;begin Result:=inherited Add as TActorAnimation;end;
function TActorAnimations.FindName(const Name:String):TActorAnimation;
var I:Integer;begin Result:=nil;for I:=0 to Count-1 do if SameText(Items[I].Name,Name)then begin Result:=Items[I];Break;end;end;
function TActorAnimations.FindAnimationID(const Name:String):Integer;var A:TActorAnimation;
begin A:=FindName(Name);if A<>nil then Result:=GetAnimationID(A) else Result:=-1;end;
constructor TActor.Create(AOwner:TComponent);
begin inherited Create(AOwner);ObjectStyle:=ObjectStyle+cDirectDraw;SceneNotify(nil);Frame:=TSkeletonFrameView.Create;Initialize;end;
procedure TActor.Assign(Source:TPersistent);
var Actor:TActor;
begin
 inherited;
 if Source is TActor then begin
  with TActor(Source)do begin
  Self.FAnimations:=FAnimations;
  Self.FAnimationMode:=FAnimationMode;
  Self.FOptions:=FOptions;
  Self.FOnFrameChanged:=FOnFrameChanged;
  Self.FOnEndFrameReached:=FOnEndFrameReached;
  Self.FOnStartFrameReached:=FOnStartFrameReached;
  Self.Material.SetLibrary(Material.LibraryObject);
  Self.SetMaterialLibrary(MaterialLibrary);
  Self.FOnMaterialChanged:=FOnMaterialChanged;
  Self.FRenderOptions:=FRenderOptions;
  Self.Frame:=Frame;
  Self.UseLocalTransform:=UseLocalTransform;
  Self.FrameStep:=FrameStep;
  Self.FTransformFrameCount:=FTransformFrameCount;
  Self.Synchronize(TActor(Source));
  end;
 end;
end;
procedure TActor.Initialize;begin ActorBoundary(Self,1);end;
procedure TActor.SetCurrentFrame(Value:Integer);
begin if Value<>FCurrentFrame then begin
 if (Value>FrameCount-1)and(FrameCount>0)then FCurrentFrame:=FrameCount-1
 else if Value<0 then FCurrentFrame:=0 else FCurrentFrame:=Value;
 FCurrentFrameDelta:=0;
 case FAnimationMode of
 amPlayOnce:if FCurrentFrame=FEndFrame then FAnimationMode:=amNone;
 amBounceForward:if FCurrentFrame=FEndFrame then FAnimationMode:=amBounceBackward;
 amBounceBackward:if FCurrentFrame=FStartFrame then FAnimationMode:=amBounceForward;
 end;
 if Assigned(FOnFrameChanged)then FOnFrameChanged(Self);
 end;end;
procedure TActor.SetStartFrame(Value:Integer);
begin if(Value>=0)and(Value<FrameCount)and(Value<>FStartFrame)then FStartFrame:=Value;
 if FEndFrame<FStartFrame then FEndFrame:=FStartFrame;
 if FCurrentFrame<FStartFrame then CurrentFrame:=FStartFrame;end;
procedure TActor.SetEndFrame(Value:Integer);
begin if(Value>=0)and(Value<FrameCount)and(Value<>FEndFrame)then FEndFrame:=Value;
 if FCurrentFrame>FEndFrame then CurrentFrame:=FEndFrame;end;
procedure TActor.SetAnimations(Value:TActorAnimations);begin FAnimations:=Value;FCurrentFrameBlend:=-1;end;
procedure TActor.SetOptions(const Value:TActorOptions);begin if Value<>FOptions then begin FOptions:=Value;StructureChanged;end;end;
function TActor.NextBlendFrameIndex:Integer;
begin case FAnimationMode of
 amNone..amBounceForward:begin Result:=FCurrentFrameBlend+1;if Result>FEndFrameBlend then Result:=FEndFrameBlend;end;
 else begin Result:=FCurrentFrameBlend-1;if Result<FStartFrameBlend then Result:=FStartFrameBlend;end;end;end;
function TActor.NextFrameIndex:Integer;begin Result:=RetainedNextFrame(Self);end;
procedure TActor.NextFrame(Steps:Integer);var N:Integer;
begin N:=Steps;if FCurrentFrameBlend>-1 then begin
 case FAnimationMode of amNone..amBounceForward:begin Inc(FCurrentFrameBlend,N);if FCurrentFrameBlend>FEndFrameBlend then FCurrentFrameBlend:=-1;end
 else begin Dec(FCurrentFrameBlend,N);if FCurrentFrameBlend<FStartFrameBlend then FCurrentFrameBlend:=-1;end;end;
 while N>0 do begin CurrentFrame:=NextFrameIndex;Dec(N);
 if Assigned(FOnEndFrameReached)and(FCurrentFrame=FEndFrame)then FOnEndFrameReached(Self)
 else if Assigned(FOnStartFrameReached)and(FCurrentFrame=FStartFrame)then FOnStartFrameReached(Self);end;end else begin while N>0 do begin CurrentFrame:=NextFrameIndex;Dec(N);
 if Assigned(FOnEndFrameReached)and(FCurrentFrame=FEndFrame)then FOnEndFrameReached(Self)
 else if Assigned(FOnStartFrameReached)and(FCurrentFrame=FStartFrame)then FOnStartFrameReached(Self);end;end;end;
procedure TActor.PrepareMesh;
begin FStartFrame:=0;FEndFrame:=FrameCount-1;FCurrentFrame:=0;FCurrentFrameBlend:=-1;
 if Assigned(FOnFrameChanged)then FOnFrameChanged(Self);ResetMaterial;inherited;end;
procedure TActor.ResetMaterial;begin FMaterialIndex:=-1;if Assigned(FOnMaterialChanged)then FOnMaterialChanged(Self);end;
function TActor.FrameCount:Integer;
begin case FReference of arMorph:Result:=MeshFrameCount(GetMeshObjects)*FrameStep;arOSM:Result:=Frame.Count;arNone:Result:=0;else Result:=0;end;end;
procedure TActor.Synchronize(ReferenceActor:TActor);
begin if ReferenceActor<>nil then begin
 if ReferenceActor.FStartFrame<FrameCount then FStartFrame:=ReferenceActor.FStartFrame;
 if ReferenceActor.FEndFrame<FrameCount then FEndFrame:=ReferenceActor.FEndFrame;
 FReference:=ReferenceActor.FReference;
 if ReferenceActor.FCurrentFrame<FrameCount then FCurrentFrame:=ReferenceActor.FCurrentFrame;
 FCurrentFrameDelta:=ReferenceActor.FCurrentFrameDelta;FAnimationMode:=ReferenceActor.FAnimationMode;FFrameInterpolation:=ReferenceActor.FFrameInterpolation;
 FCurrentFrameBlend:=ReferenceActor.FCurrentFrameBlend;FStartFrameBlend:=ReferenceActor.FStartFrameBlend;FEndFrameBlend:=ReferenceActor.FEndFrameBlend;
 end;end;
procedure TActor.SetMaterialIndex(Value:Integer);
begin if(Value<>FMaterialIndex)and(Material.LibraryObject<>nil)then begin
 if Value>MaterialCount-1 then FMaterialIndex:=MaterialCount-1 else if Value<0 then FMaterialIndex:=0 else FMaterialIndex:=Value;
 Material.SetLibraryMaterial(Material.LibraryObject.Materials.GetItem(FMaterialIndex));
 if Assigned(FOnMaterialChanged)then FOnMaterialChanged(Self);end;end;
function TActor.MaterialCount:Integer;begin if Material.LibraryObject<>nil then Result:=Material.LibraryObject.Materials.Count else Result:=0;end;
procedure TActor.SetRenderOptions(const Value:TActorRenderOptions);begin if Value<>FRenderOptions then begin FRenderOptions:=Value;DestroyHandle;StructureChanged;end;end;
function TActor.BoneMatrix(Index:Integer):TActorMatrix;begin Result:=Frame.LocalMatrices^[Index];end;
function TActor.BonePosition(Index:Integer):TVector;begin SetHmgVector(Result,Frame.Position[Index],0);end;
end.
