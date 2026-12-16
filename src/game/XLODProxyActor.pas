unit XLODProxyActor;
interface
uses OSWVectorFileObjects, Classes, OSWScene, OSWGeometry, XLODActor, OSWTexture, OSWMisc, OSWState, OSWOctree;
type
  TXLODProxyActor = class;
  TLodActorChangedEvent = procedure(sender: TObject; afrom: TXLODActor) of object;

  TXLODProxyActor = class(TOSWBaseSceneObject) // @size $138
  public
    FMasterObject: TXLODActor; // @offset $A0
    FLOD: Integer; // @offset $A4
    FPreviousLOD: Integer; // @offset $A8
    AnimationStartFrame: Integer; // @offset $AC
    AnimationEndFrame: Integer; // @offset $B0
    FCurrentFrame: Integer; // @offset $B4
    FFrameDelta: Single; // @offset $B8
    FTransitionFrame: Integer; // @offset $BC
    FMaxFrameBlend: Integer; // @offset $C0
    FMinFrameBlend: Integer; // @offset $C4
    FStartFrame: Integer; // @offset $C8
    FEndFrame: Integer; // @offset $CC
    FAnimationMode: TActorAnimationMode; // @offset $D0
    FOnFrameChanged: TNotifyEvent; // @offset $D8
    FOnEndFrameReached: TNotifyEvent; // @offset $E0
    FOnStartFrameReached: TNotifyEvent; // @offset $E8
    CurrentAnimationIndex: Integer; // @offset $F0
    FMaterialIndex: Integer; // @offset $F4
    FIntervalFactor: Single; // @offset $F8
    FOnMaterialChanged: TNotifyEvent; // @offset $100
    FProgressTimes: TProgressTimes; // @offset $108
    FLastProgressTime: Double; // @offset $118
    FOnMasterChanged: TLodActorChangedEvent; // @offset $120
    FDeferredFrameBlend: Boolean; // @offset $128
    FLastFrame: Integer; // @offset $12C
    FPendingStartFrame: Integer; // @offset $130
    FPendingEndFrame: Integer; // @offset $134
    procedure ResetDeferredFrameBlend; // @addr $568820
    procedure SyncMode; // @addr $5688DC
    procedure SyncCurr; // @addr $568904
    procedure GetFieldsFromLODActor; // @addr $568920
    procedure SetFieldsToLODActor; // @addr $568A78
    function GetActorName: AnsiString; // @addr $568BDC
    procedure SetActorName(const Name: AnsiString); // @addr $568C20
    procedure SetActorIndex(Index: Integer); // @addr $568C48
    function GetMaterialLibrary: TOSWMaterialLibrary; // @addr $568C70
    function MaterialCount: Integer; // @addr $568C80
    function GetMaterialName: AnsiString; // @addr $568C8C
    procedure SetMaterialName(const Name: AnsiString); // @addr $568CB4
    function FrameCount: Integer; // @addr $56A530
    function GetFrameAnimationName: AnsiString; // @addr $56A5A0
    procedure SetFrameAnimationName(const Name: AnsiString); // @addr $56A5F4
    procedure SetFrameAnimationIndex(Index: Integer); // @addr $56A5FC
    function GetCurrentFramePosition: Single; // @addr $56A604
    procedure SetCurrentFramePosition(Value: Single); // @addr $56A63C
    procedure SetProgress(const Times: TProgressTimes); // @addr $56A690
    function ToString: AnsiString; override; // @addr $568CD4 @slot $44
    constructor Create(AOwner: TComponent); override; // @addr $568D48 @slot $2C
    procedure Assign(Source: TPersistent); override; // @addr $568E3C @slot $08
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $568FE4 @slot $30
    procedure DoProgressFrameAnimation(const Times: TProgressTimes); // @addr $568FF8
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); overload; override; // @addr $56905C @slot $98
    procedure DoRender(var RCI: TRenderContextInfo; DistanceSquared: Single); overload; // @addr $569104 @identity RenderAtDistance
    function Blended: Boolean; override; // @addr $569194 @slot $48
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $5691D4 @slot $54 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $569208 @slot $64
    function OctreeRayCastIntersectTriInfo(const Origin, Direction: TVector; Point, Normal: PVector; Triangle: POctreeTriangleInfo): Boolean; // @addr $569340
    function OctreeRayCastIntersectTransformed(Matrix, InverseMatrix: TMatrix; const Origin, Direction: TVector; Point, Normal: PVector4f): Boolean; // @addr $5694DC @ida "bool __userpurge $name@<al>(void *Self@<eax>, TMatrix *Matrix@<edx>, TMatrix *InverseMatrix@<ecx>, const TVector *Origin@<^12>, const TVector *Direction@<^8>, TVector *Point@<^4>, TVector *Normal@<^0>);"
    function OctreeSphereSweepIntersect(const StartPos, Direction: TVector; Distance, Radius: Single; Point, Normal: PVector): Boolean; // @addr $569710
    function OctreeSphereSweepIntersectTransformed(Matrix, InverseMatrix: TMatrix; const StartPos, Direction: TVector; Distance, Radius: Single; Point, Normal: PVector4f): Boolean; // @addr $569740 @ida "bool __userpurge $name@<al>(void *Self@<eax>, TMatrix *Matrix@<edx>, TMatrix *InverseMatrix@<ecx>, const TVector *StartPos@<^20>, const TVector *Direction@<^16>, float Distance@<^12>, float Radius@<^8>, TVector *Point@<^4>, TVector *Normal@<^0>);"
    function OctreeRayCastIntersect(const RayStart, RayVector: TVector; Point, Normal: PVector): Boolean; // @addr $569A74
    procedure GetExtents(var Minimum, Maximum: TAffineVector); // @addr $569BAC
    function GetMaxExtent: TAffineVector; // @addr $569C0C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $569C54 @slot $10
    procedure SwitchToAnimation(const Name: AnsiString; Blend: Boolean); overload; // @addr $569C6C
    procedure DoClampBlendAnimation; // @addr $569C98
    procedure DoBlendAnimationLessEnd; // @addr $569D28
    procedure DoBlendAnimation; // @addr $569EB0
    procedure DoRandomCurrentFrame(Delta: Single); // @addr $56A038
    procedure DoSynchronize(Source: TXLODProxyActor); // @addr $56A0B0
    procedure SwitchToAnimation(Index: Integer; Blend: Boolean); overload; // @addr $56A168 @identity SetAnimationIndex
    function SwitchAAGroup(Group: Integer): Boolean; // @addr $56A364
    procedure GetFrameBlendFields(var Frame, FirstFrame, LastFrame: Integer); // @addr $56A49C
    procedure SetFrameBlendFields(Frame, FirstFrame, LastFrame: Integer); // @addr $56A4EC
    procedure SyncFrames; // @unbound
    procedure SetLODActorFields(ActorIndex, LODIndex: Integer); // @unbound
    function GetMinExtent: TAffineVector; // @unbound
    function NextFrameIndex: Integer; // @unbound
    procedure NextFrame(Steps: Integer); // @unbound
    procedure PrevFrame(Steps: Integer); // @unbound
  end;
implementation

uses XBaseActor, XLODActorLibrary{$IFDEF FPC}, OSWPersistentClasses{$ENDIF};

{ @routine $568820 TXLODProxyActor_ResetDeferredFrameBlend }
procedure TXLODProxyActor.ResetDeferredFrameBlend;
begin
  if FLastFrame <> -1 then
  begin
    FTransitionFrame := -1;
    if FAnimationMode = aamNone then FCurrentFrame := FPendingEndFrame
    else FCurrentFrame := FLastFrame;
    AnimationStartFrame := FPendingStartFrame;
    AnimationEndFrame := FPendingEndFrame;
    FLastFrame := -1;
    if FMasterObject.FSpatialData = Self then
      with FMasterObject do
      begin
        CurrentFrameBlend := FTransitionFrame;
        DirectStartFrame := AnimationStartFrame;
        DirectEndFrame := AnimationEndFrame;
        DirectCurrentFrame := Self.FCurrentFrame;
      end;
  end
  else
  begin
    FTransitionFrame := -1;
    if FMasterObject.FSpatialData = Self then FMasterObject.CurrentFrameBlend := FTransitionFrame;
  end;
end;
{ @end $568820 }

procedure TXLODProxyActor.SyncFrames;
begin
  if FMasterObject.FSpatialData = Self then
    with FMasterObject do
    begin
      DirectStartFrame := AnimationStartFrame;
      DirectEndFrame := AnimationEndFrame;
      DirectCurrentFrame := Self.FCurrentFrame;
      CurrentFrameBlend := FTransitionFrame;
      StartFrameBlend := Self.FStartFrame;
      EndFrameBlend := Self.FEndFrame;
    end;
end;

{ @routine $5688DC TXLODProxyActor_SyncMode }
procedure TXLODProxyActor.SyncMode;
begin
  if FMasterObject.FSpatialData = Self then
    with FMasterObject do
    begin
      DirectCurrentFrame := Self.FCurrentFrame;
      AnimationMode := Self.FAnimationMode;
    end;
end;
{ @end $5688DC }

{ @routine $568904 TXLODProxyActor_SyncCurr }
procedure TXLODProxyActor.SyncCurr;
begin
  if FMasterObject.FSpatialData = Self then FMasterObject.DirectCurrentFrame := FCurrentFrame;
end;
{ @end $568904 }

{ @routine $568920 TXLODProxyActor_GetFieldsFromLODActor }
procedure TXLODProxyActor.GetFieldsFromLODActor;
var
  Actor: TXLODActor;
begin
  Actor := FMasterObject;
  Actor.FSpatialData := nil;
  FLOD := Actor.FActorIndex;
  FPreviousLOD := Actor.FLODIndex;
  FCurrentFrame := Actor.FCurrentFrame;
  FFrameDelta := Actor.FCurrentFrameDelta;
  FTransitionFrame := Actor.FCurrentFrameBlend;
  if Actor.FAnimationMode = aamNone then
  begin
    FTransitionFrame := -1;
    if FLastFrame <> -1 then
    begin
      FCurrentFrame := FPendingEndFrame;
      AnimationStartFrame := FPendingStartFrame;
      AnimationEndFrame := FPendingEndFrame;
      FLastFrame := -1;
    end;
    FAnimationMode := aamNone;
  end;
  Actor.FOnFrameChanged := nil;
  Actor.FOnEndFrameReached := nil;
  Actor.FOnStartFrameReached := nil;
  Actor.FInterval := Actor.FOrignInterval;
  if (FLastFrame <> -1) and (FTransitionFrame = -1) then
  begin
    if (AnimationStartFrame <> FPendingStartFrame) or (FPendingEndFrame <> AnimationEndFrame) or
      (FCurrentFrame < AnimationStartFrame) or (FCurrentFrame > AnimationEndFrame) then
    begin
      DoBlendAnimation;
      FCurrentFrame := FLastFrame;
      AnimationStartFrame := FPendingStartFrame;
      AnimationEndFrame := FPendingEndFrame;
      DoClampBlendAnimation;
    end;
    FLastFrame := -1;
  end;
end;
{ @end $568920 }

{ @routine $568A78 TXLODProxyActor_SetFieldsToLODActor }
procedure TXLODProxyActor.SetFieldsToLODActor;
{$IFDEF FPC}
var
  Master: TXLODActor;
  CurItem: TXLODActorItem;
begin
  if (FLastFrame <> -1) and (FTransitionFrame <> -1) and
    (FCurrentFrame + FMinFrameBlend > AnimationEndFrame) then Dec(FCurrentFrame);
  Master := FMasterObject;
  Master.FSpatialData := Self;
  Master.FActorIndex := FLOD;
  Master.FLODIndex := FPreviousLOD;
  CurItem := Master.FCurrentItem;
  if (CurItem <> nil) and (CurItem.Index = FPreviousLOD) and
     (CurItem.Owner <> nil) and (CurItem.Owner.Owner = Master) and
     (CurItem.Owner.Index = FLOD) then
    Master.FScaleFrames := CurItem.FScaleFrames
  else
    Master.FCurrentItem := nil;
  Master.FStartFrame := AnimationStartFrame;
  Master.FEndFrame := AnimationEndFrame;
  if (FCurrentFrame > AnimationEndFrame) or (FCurrentFrame < AnimationStartFrame) then
    FCurrentFrame := AnimationStartFrame;
  Master.FCurrentFrame := FCurrentFrame;
  Master.FCurrentFrameDelta := FFrameDelta;
  Master.FAnimationMode := FAnimationMode;
  Master.FCurrentFrameBlend := FTransitionFrame;
  Master.FStartFrameBlend := FStartFrame;
  Master.FEndFrameBlend := FEndFrame;
  Master.FOnFrameChanged := FOnFrameChanged;
  Master.FOnEndFrameReached := FOnEndFrameReached;
  Master.FOnStartFrameReached := FOnStartFrameReached;
  if FIntervalFactor = 1.0 then
    Master.FInterval := Master.FOrignInterval
  else if FIntervalFactor > EPSILON then
    Master.FInterval := OSWGeometry.Round(Master.FOrignInterval / FIntervalFactor)
  else
    Master.FInterval := 0;
end;
{$ELSE}
begin
  if (FLastFrame <> -1) and (FTransitionFrame <> -1) and
    (FCurrentFrame + FMinFrameBlend > AnimationEndFrame) then Dec(FCurrentFrame);
  with FMasterObject do
  begin
    FSpatialData := Self;
    DirectActorIndex := FLOD;
    DirectLODIndex := FPreviousLOD;
    ResetCurrentLODActorItem;
    DirectStartFrame := AnimationStartFrame;
    DirectEndFrame := AnimationEndFrame;
    if (Self.FCurrentFrame > AnimationEndFrame) or (Self.FCurrentFrame < AnimationStartFrame) then
      Self.FCurrentFrame := AnimationStartFrame;
    DirectCurrentFrame := Self.FCurrentFrame;
    CurrentFrameDelta := FFrameDelta;
    AnimationMode := Self.FAnimationMode;
    CurrentFrameBlend := FTransitionFrame;
    StartFrameBlend := Self.FStartFrame;
    EndFrameBlend := Self.FEndFrame;
    OnFrameChanged := Self.FOnFrameChanged;
    OnEndFrameReached := Self.FOnEndFrameReached;
    OnStartFrameReached := Self.FOnStartFrameReached;
    if FIntervalFactor > EPSILON then FInterval := OSWGeometry.Round(FOrignInterval / FIntervalFactor)
    else FInterval := 0;
  end;
end;
{$ENDIF}
{ @end $568A78 }

{ @routine $568BDC TXLODProxyActor_GetActorName }
function TXLODProxyActor.GetActorName: AnsiString;
begin
  if FMasterObject.GetActorExists(FLOD) then Result := FMasterObject.GetActor(FLOD).Name
  else Result := '';
end;
{ @end $568BDC }

{ @routine $568C20 TXLODProxyActor_SetActorName }
procedure TXLODProxyActor.SetActorName(const Name: AnsiString);
var
  Actor: TXLODActorCollection;
begin
  Actor := FMasterObject.GetActor(Name);
  if Actor <> nil then
  begin
    FLOD := Actor.Index;
    FPreviousLOD := 0;
  end;
end;
{ @end $568C20 }

{ @routine $568C48 TXLODProxyActor_SetActorIndex }
procedure TXLODProxyActor.SetActorIndex(Index: Integer);
begin
  if FMasterObject.GetActorExists(Index) then
  begin
    FLOD := Index;
    FPreviousLOD := 0;
  end;
end;
{ @end $568C48 }

{ @routine $568C70 TXLODProxyActor_GetMaterialLibrary }
function TXLODProxyActor.GetMaterialLibrary: TOSWMaterialLibrary;
begin
  Result := FMasterObject.Material.MaterialLibrary;
end;
{ @end $568C70 }

{ @routine $568C80 TXLODProxyActor_MaterialCount }
function TXLODProxyActor.MaterialCount: Integer;
begin
  Result := FMasterObject.MaterialCount;
end;
{ @end $568C80 }

{ @routine $568C8C TXLODProxyActor_GetMaterialName }
function TXLODProxyActor.GetMaterialName: AnsiString;
begin
  Result := GetMaterialLibrary.Materials.GetItems(FMaterialIndex).Name;
end;
{ @end $568C8C }

{ @routine $568CB4 TXLODProxyActor_SetMaterialName }
procedure TXLODProxyActor.SetMaterialName(const Name: AnsiString);
begin
  FMaterialIndex := GetMaterialLibrary.Materials.GetIndexMaterialByName(Name);
end;
{ @end $568CB4 }

{ @routine $568CD4 TXLODProxyActor_ToString }
function TXLODProxyActor.ToString: AnsiString;
begin
  Result := 'TXLODProxyActor-' + FParent.ToString;
end;
{ @end $568CD4 }

{ @routine $568D48 TXLODProxyActor_Create }
constructor TXLODProxyActor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  FMasterObject := nil;
  FLOD := 0;
  FPreviousLOD := 0;
  FMaterialIndex := -1;
  AnimationStartFrame := 0;
  AnimationEndFrame := 0;
  FCurrentFrame := 0;
  FFrameDelta := 0;
  FTransitionFrame := -1;
  FMaxFrameBlend := 8;
  FMinFrameBlend := 6;
  FStartFrame := -1;
  FEndFrame := -1;
  FAnimationMode := aamNone;
  CurrentAnimationIndex := 0;
  FIntervalFactor := 1;
  FDeferredFrameBlend := True;
  FLastFrame := -1;
  FPendingStartFrame := -1;
  FPendingEndFrame := -1;
end;
{ @end $568D48 }

{ @routine $568E3C TXLODProxyActor_Assign }
procedure TXLODProxyActor.Assign(Source: TPersistent);
begin
  if Source is TXLODProxyActor then
  begin
    FMasterObject := TXLODProxyActor(Source).FMasterObject;
    FLOD := TXLODProxyActor(Source).FLOD;
    FPreviousLOD := TXLODProxyActor(Source).FPreviousLOD;
    AnimationStartFrame := TXLODProxyActor(Source).AnimationStartFrame;
    AnimationEndFrame := TXLODProxyActor(Source).AnimationEndFrame;
    FCurrentFrame := TXLODProxyActor(Source).FCurrentFrame;
    FFrameDelta := TXLODProxyActor(Source).FFrameDelta;
    FTransitionFrame := TXLODProxyActor(Source).FTransitionFrame;
    FMaxFrameBlend := TXLODProxyActor(Source).FMaxFrameBlend;
    FMinFrameBlend := TXLODProxyActor(Source).FMinFrameBlend;
    FStartFrame := TXLODProxyActor(Source).FStartFrame;
    FEndFrame := TXLODProxyActor(Source).FEndFrame;
    FAnimationMode := TXLODProxyActor(Source).FAnimationMode;
    FOnFrameChanged := TXLODProxyActor(Source).FOnFrameChanged;
    FOnEndFrameReached := TXLODProxyActor(Source).FOnEndFrameReached;
    FOnStartFrameReached := TXLODProxyActor(Source).FOnStartFrameReached;
    CurrentAnimationIndex := TXLODProxyActor(Source).CurrentAnimationIndex;
    FMaterialIndex := TXLODProxyActor(Source).FMaterialIndex;
    FIntervalFactor := TXLODProxyActor(Source).FIntervalFactor;
    FOnMaterialChanged := TXLODProxyActor(Source).FOnMaterialChanged;
    FProgressTimes := TXLODProxyActor(Source).FProgressTimes;
    FLastProgressTime := TXLODProxyActor(Source).FLastProgressTime;
    FDeferredFrameBlend := TXLODProxyActor(Source).FDeferredFrameBlend;
    FLastFrame := TXLODProxyActor(Source).FLastFrame;
    FPendingStartFrame := TXLODProxyActor(Source).FPendingStartFrame;
    FPendingEndFrame := TXLODProxyActor(Source).FPendingEndFrame;
  end;
  inherited Assign(Source);
end;
{ @end $568E3C }

{ @routine $568FE4 TXLODProxyActor_DoProgress }
procedure TXLODProxyActor.DoProgress(const Times: TProgressTimes);
begin
  FProgressTimes := Times;
end;
{ @end $568FE4 }

{ @routine $568FF8 TXLODProxyActor_DoProgressFrameAnimation }
procedure TXLODProxyActor.DoProgressFrameAnimation(const Times: TProgressTimes);
var
  Progress: TProgressTimes;
begin
  if Times.NewTime > FLastProgressTime then
  begin
    SetFieldsToLODActor;
    Progress := Times;
    Progress.DeltaTime := Progress.NewTime - FLastProgressTime;
    FMasterObject.DoProgressFrameAnimation(Progress);
    FLastProgressTime := Times.NewTime;
    GetFieldsFromLODActor;
  end;
end;
{ @end $568FF8 }

{ @routine $56905C TXLODProxyActor_DoRender }
procedure TXLODProxyActor.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  {$IFDEF FPC}
  DoRender(RCI, VectorDistance2(RCI.CameraPosition, AbsolutePositionAsAddress^));
  {$ELSE}
  FMasterObject.SqrDistanceToCamera := VectorDistance2(RCI.CameraPosition, AbsolutePositionAsAddress^);
  FPreviousLOD := FMasterObject.GetActor(FLOD).GetLODIndexByDistance(FMasterObject.SqrDistanceToCamera);
  SetFieldsToLODActor;
  if FProgressTimes.NewTime > FLastProgressTime then
  begin
    FMasterObject.DoProgressFrameAnimation(FProgressTimes);
    FLastProgressTime := FProgressTimes.NewTime;
  end;
  FMasterObject.DoLODRender(RCI);
  GetFieldsFromLODActor;
  {$ENDIF}
end;
{ @end $56905C }

{ @routine $569104 TXLODProxyActor_RenderAtDistance }
procedure TXLODProxyActor.DoRender(var RCI: TRenderContextInfo; DistanceSquared: Single); // @identity RenderAtDistance
{$IFDEF FPC}
var
  Master: TXLODActor;
  Col: TXLODActorCollection;
  LODItem: TXLODActorItem;
  LODList: PPointerObjectList;
  I, LODIdx, IntervalVal: Integer;
  DidProgress: Boolean;
begin
  Master := FMasterObject;
  Master.FSqrDistanceToCamera := DistanceSquared;
  Col := TXLODActorCollection(Master.Actors.List^[FLOD]);
  LODList := Col.Items.List;
  LODIdx := Col.Items.Count - 1;
  if LODIdx > 0 then
  begin
    for I := LODIdx downto 0 do
      if DistanceSquared >= TXLODActorItem(LODList^[I]).DistanceMin2 then
      begin
        LODIdx := I;
        Break;
      end;
  end;
  FPreviousLOD := LODIdx;

  if (FLastFrame <> -1) and (FTransitionFrame <> -1) and
    (FCurrentFrame + FMinFrameBlend > AnimationEndFrame) then Dec(FCurrentFrame);
  if (FCurrentFrame > AnimationEndFrame) or (FCurrentFrame < AnimationStartFrame) then
    FCurrentFrame := AnimationStartFrame;

  Master.FSpatialData := Self;
  Master.FActorIndex := FLOD;
  Master.FLODIndex := LODIdx;
  if LODIdx >= 0 then
  begin
    LODItem := TXLODActorItem(LODList^[LODIdx]);
    Master.FCurrentItem := LODItem;
    Master.FScaleFrames := LODItem.FScaleFrames;
  end
  else
    Master.FCurrentItem := nil;
  Master.FStartFrame := AnimationStartFrame;
  Master.FEndFrame := AnimationEndFrame;
  Master.FCurrentFrame := FCurrentFrame;
  Master.FCurrentFrameDelta := FFrameDelta;
  Master.FAnimationMode := FAnimationMode;
  Master.FCurrentFrameBlend := FTransitionFrame;
  Master.FStartFrameBlend := FStartFrame;
  Master.FEndFrameBlend := FEndFrame;

  DidProgress := False;
  if FProgressTimes.NewTime > FLastProgressTime then
  begin
    FLastProgressTime := FProgressTimes.NewTime;
    if (FAnimationMode <> aamNone) and (AnimationStartFrame <> AnimationEndFrame) then
    begin
      if FIntervalFactor = 1.0 then
        IntervalVal := Master.FOrignInterval
      else if FIntervalFactor > EPSILON then
        IntervalVal := OSWGeometry.Round(Master.FOrignInterval / FIntervalFactor)
      else
        IntervalVal := 0;
      if IntervalVal > 0 then
      begin
        DidProgress := True;
        Master.FInterval := IntervalVal;
        Master.FOnFrameChanged := FOnFrameChanged;
        Master.FOnEndFrameReached := FOnEndFrameReached;
        Master.FOnStartFrameReached := FOnStartFrameReached;
        Master.DoProgressFrameAnimation(FProgressTimes);
        if FMasterObject <> Master then
        begin
          Master.FSpatialData := nil;
          Master.FOnFrameChanged := nil;
          Master.FOnEndFrameReached := nil;
          Master.FOnStartFrameReached := nil;
          Master.FInterval := Master.FOrignInterval;
          Master := FMasterObject;
        end;
      end;
    end;
  end;

  Master.DoLODRender(RCI);

  Master.FSpatialData := nil;
  FLOD := Master.FActorIndex;
  FPreviousLOD := Master.FLODIndex;
  if DidProgress then
  begin
    FCurrentFrame := Master.FCurrentFrame;
    FFrameDelta := Master.FCurrentFrameDelta;
    FTransitionFrame := Master.FCurrentFrameBlend;
    Master.FOnFrameChanged := nil;
    Master.FOnEndFrameReached := nil;
    Master.FOnStartFrameReached := nil;
    Master.FInterval := Master.FOrignInterval;
  end;
  if Master.FAnimationMode = aamNone then
  begin
    FTransitionFrame := -1;
    if FLastFrame <> -1 then
    begin
      FCurrentFrame := FPendingEndFrame;
      AnimationStartFrame := FPendingStartFrame;
      AnimationEndFrame := FPendingEndFrame;
      FLastFrame := -1;
    end;
    FAnimationMode := aamNone;
  end;
  if (FLastFrame <> -1) and (FTransitionFrame = -1) then
  begin
    if (AnimationStartFrame <> FPendingStartFrame) or (FPendingEndFrame <> AnimationEndFrame) or
      (FCurrentFrame < AnimationStartFrame) or (FCurrentFrame > AnimationEndFrame) then
    begin
      DoBlendAnimation;
      FCurrentFrame := FLastFrame;
      AnimationStartFrame := FPendingStartFrame;
      AnimationEndFrame := FPendingEndFrame;
      DoClampBlendAnimation;
    end;
    FLastFrame := -1;
  end;
end;
{$ELSE}
begin
  FMasterObject.SqrDistanceToCamera := DistanceSquared;
  FPreviousLOD := FMasterObject.GetActor(FLOD).GetLODIndexByDistance(DistanceSquared);
  SetFieldsToLODActor;
  if FProgressTimes.NewTime > FLastProgressTime then
  begin
    FMasterObject.DoProgressFrameAnimation(FProgressTimes);
    FLastProgressTime := FProgressTimes.NewTime;
  end;
  FMasterObject.DoLODRender(RCI);
  GetFieldsFromLODActor;
end;
{$ENDIF}
{ @end $569104 }

{ @routine $569194 TXLODProxyActor_Blended }
function TXLODProxyActor.Blended: Boolean;
begin
  if (FMaterialIndex >= 0) and (FMaterialIndex < MaterialCount) then
    Result := GetMaterialLibrary.Materials.GetItems(FMaterialIndex).Material.Blended
  else Result := False;
end;
{ @end $569194 }

{ @routine $5691D4 TXLODProxyActor_AxisAlignedDimensionsUnscaled }
function TXLODProxyActor.AxisAlignedDimensionsUnscaled: TVector;
begin
  if FMasterObject <> nil then Result := FMasterObject.GetActor(FLOD).AxisAlignedDimensionsUnscaled
  else Result := inherited AxisAlignedDimensionsUnscaled;
end;
{ @end $5691D4 }

{ @routine $569208 TXLODProxyActor_RayCastIntersect }
function TXLODProxyActor.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean;
var
  LocalStart, LocalDirection: TVector;
begin
  if FMasterObject <> nil then
  begin
    SetVector(LocalStart, FParent.AbsoluteToLocal(RayStart));
    SetVector(LocalStart, FMasterObject.LocalToAbsolute(LocalStart));
    SetVector(LocalDirection, FParent.AbsoluteToLocal(RayVector));
    SetVector(LocalDirection, FMasterObject.LocalToAbsolute(LocalDirection));
    NormalizeVector(LocalDirection);
    Result := FMasterObject.RayCastIntersect(FLOD, LocalStart, LocalDirection, IntersectPoint, IntersectNormal);
    if Result then
    begin
      if IntersectPoint <> nil then
      begin
        SetVector(IntersectPoint^, FMasterObject.AbsoluteToLocal(IntersectPoint^));
        SetVector(IntersectPoint^, FParent.LocalToAbsolute(IntersectPoint^));
      end;
      if IntersectNormal <> nil then
      begin
        SetVector(IntersectNormal^, FMasterObject.AbsoluteToLocal(IntersectNormal^));
        SetVector(IntersectNormal^, FParent.LocalToAbsolute(IntersectNormal^));
      end;
    end;
  end
  else Result := False;
end;
{ @end $569208 }

{ @routine $569340 TXLODProxyActor_OctreeRayCastIntersectTriInfo }
function TXLODProxyActor.OctreeRayCastIntersectTriInfo(const Origin, Direction: TVector;
  Point, Normal: PVector; Triangle: POctreeTriangleInfo): Boolean;
var
  LocalOrigin, LocalDirection: TVector;
  I: Integer;
begin
  if FMasterObject <> nil then
  begin
    SetVector(LocalOrigin, FParent.AbsoluteToLocal(Origin));
    SetVector(LocalOrigin, FMasterObject.LocalToAbsolute(LocalOrigin));
    SetVector(LocalDirection, FParent.AbsoluteToLocal(Direction));
    SetVector(LocalDirection, FMasterObject.LocalToAbsolute(LocalDirection));
    NormalizeVector(LocalDirection);
    Result := FMasterObject.OctreeRayCastIntersectTriInfo(FLOD, LocalOrigin, LocalDirection, Point, Normal, Triangle);
    if Result then
    begin
      if Point <> nil then
      begin
        SetVector(Point^, FMasterObject.AbsoluteToLocal(Point^));
        SetVector(Point^, FParent.LocalToAbsolute(Point^));
      end;
      if Normal <> nil then
      begin
        SetVector(Normal^, FMasterObject.AbsoluteToLocal(Normal^));
        SetVector(Normal^, FParent.LocalToAbsolute(Normal^));
      end;
      if Triangle <> nil then
        for I := Low(Triangle^.Vertex) to High(Triangle^.Vertex) do
        begin
          SetVector(Triangle^.Vertex[I], FMasterObject.AbsoluteToLocal(Triangle^.Vertex[I]));
          SetVector(Triangle^.Vertex[I], FParent.LocalToAbsolute(Triangle^.Vertex[I]));
        end;
    end;
  end
  else Result := False;
end;
{ @end $569340 }

{ @routine $5694DC TXLODProxyActor_OctreeRayCastIntersectTransformed }
function TXLODProxyActor.OctreeRayCastIntersectTransformed(Matrix, InverseMatrix: TMatrix; const Origin, Direction: TVector; Point, Normal: PVector4f): Boolean;
var
  LocalOrigin, LocalDirection: TVector;
begin
  if FMasterObject <> nil then
  begin
    SetVector(LocalOrigin, FParent.AbsoluteToLocal(Origin));
    LocalOrigin := VectorTransform(LocalOrigin, InverseMatrix);
    SetVector(LocalOrigin, FMasterObject.LocalToAbsolute(LocalOrigin));
    SetVector(LocalDirection, FParent.AbsoluteToLocal(Direction));
    LocalDirection := VectorTransform(LocalDirection, InverseMatrix);
    SetVector(LocalDirection, FMasterObject.LocalToAbsolute(LocalDirection));
    NormalizeVector(LocalDirection);
    Result := FMasterObject.OctreeRayCastIntersect(FLOD, LocalOrigin, LocalDirection, Point, Normal);
    if Result then
    begin
      if Point <> nil then
      begin
        SetVector(Point^, FMasterObject.AbsoluteToLocal(Point^));
        Point^ := VectorTransform(Point^, Matrix);
        SetVector(Point^, FParent.LocalToAbsolute(Point^));
      end;
      if Normal <> nil then
      begin
        SetVector(Normal^, FMasterObject.AbsoluteToLocal(Normal^));
        Normal^ := VectorTransform(Normal^, Matrix);
        SetVector(Normal^, FParent.LocalToAbsolute(Normal^));
      end;
    end;
  end
  else Result := False;
end;
{ @end $5694DC }

{ @routine $569710 TXLODProxyActor_OctreeSphereSweepIntersect }
function TXLODProxyActor.OctreeSphereSweepIntersect(const StartPos, Direction: TVector; Distance, Radius: Single; Point, Normal: PVector): Boolean;
begin
  Result := OctreeSphereSweepIntersectTransformed(IdentityHmgMatrix, IdentityHmgMatrix, StartPos, Direction, Distance, Radius, Point, Normal);
end;
{ @end $569710 }

{ @routine $569740 TXLODProxyActor_OctreeSphereSweepIntersectTransformed }
function TXLODProxyActor.OctreeSphereSweepIntersectTransformed(Matrix, InverseMatrix: TMatrix; const StartPos, Direction: TVector; Distance, Radius: Single; Point, Normal: PVector4f): Boolean;
var
  LocalOrigin, LocalDirection, DistanceVector, RadiusVector: TVector;
begin
  if FMasterObject <> nil then
  begin
    DistanceVector[0] := Distance;
    DistanceVector[1] := 0;
    DistanceVector[2] := 0;
    DistanceVector[3] := 0;
    SetVector(DistanceVector, FParent.AbsoluteToLocal(DistanceVector));
    SetVector(DistanceVector, FMasterObject.LocalToAbsolute(DistanceVector));
    RadiusVector[0] := Radius;
    RadiusVector[1] := 0;
    RadiusVector[2] := 0;
    RadiusVector[3] := 0;
    SetVector(RadiusVector, FParent.AbsoluteToLocal(RadiusVector));
    SetVector(RadiusVector, FMasterObject.LocalToAbsolute(RadiusVector));
    SetVector(LocalOrigin, FParent.AbsoluteToLocal(StartPos));
    LocalOrigin := VectorTransform(LocalOrigin, InverseMatrix);
    SetVector(LocalOrigin, FMasterObject.LocalToAbsolute(LocalOrigin));
    SetVector(LocalDirection, FParent.AbsoluteToLocal(Direction));
    LocalDirection := VectorTransform(LocalDirection, InverseMatrix);
    SetVector(LocalDirection, FMasterObject.LocalToAbsolute(LocalDirection));
    NormalizeVector(LocalDirection);
    Result := FMasterObject.OctreeSphereSweepIntersect(FLOD, LocalOrigin, LocalDirection,
      VectorLength(DistanceVector), VectorLength(RadiusVector), Point, Normal);
    if Result then
    begin
      if Point <> nil then
      begin
        SetVector(Point^, FMasterObject.AbsoluteToLocal(Point^));
        Point^ := VectorTransform(Point^, Matrix);
        SetVector(Point^, FParent.LocalToAbsolute(Point^));
      end;
      if Normal <> nil then
      begin
        SetVector(Normal^, FMasterObject.AbsoluteToLocal(Normal^));
        Normal^ := VectorTransform(Normal^, Matrix);
        SetVector(Normal^, FParent.LocalToAbsolute(Normal^));
      end;
    end;
  end
  else Result := False;
end;
{ @end $569740 }

{ @routine $569A74 TXLODProxyActor_OctreeRayCastIntersect }
function TXLODProxyActor.OctreeRayCastIntersect(const RayStart, RayVector: TVector; Point, Normal: PVector): Boolean;
var
  LocalStart, LocalDirection: TVector;
begin
  if FMasterObject <> nil then
  begin
    SetVector(LocalStart, FParent.AbsoluteToLocal(RayStart));
    SetVector(LocalStart, FMasterObject.LocalToAbsolute(LocalStart));
    SetVector(LocalDirection, FParent.AbsoluteToLocal(RayVector));
    SetVector(LocalDirection, FMasterObject.LocalToAbsolute(LocalDirection));
    NormalizeVector(LocalDirection);
    Result := FMasterObject.OctreeRayCastIntersect(FLOD, LocalStart, LocalDirection, Point, Normal);
    if Result then
    begin
      if Point <> nil then
      begin
        SetVector(Point^, FMasterObject.AbsoluteToLocal(Point^));
        SetVector(Point^, FParent.LocalToAbsolute(Point^));
      end;
      if Normal <> nil then
      begin
        SetVector(Normal^, FMasterObject.AbsoluteToLocal(Normal^));
        SetVector(Normal^, FParent.LocalToAbsolute(Normal^));
      end;
    end;
  end
  else Result := False;
end;
{ @end $569A74 }

{ @routine $569BAC TXLODProxyActor_GetExtents }
procedure TXLODProxyActor.GetExtents(var Minimum, Maximum: TAffineVector);
begin
  if FMasterObject <> nil then FMasterObject.GetActor(FLOD).GetExtents(Minimum, Maximum)
  else
  begin
    SetVector(Minimum, -0.5, -0.5, -0.5);
    SetVector(Maximum, 0.5, 0.5, 0.5);
  end;
end;
{ @end $569BAC }

function TXLODProxyActor.GetMinExtent: TAffineVector;
begin
  if FMasterObject <> nil then Result := FMasterObject.GetLOD(FLOD, FPreviousLOD).GetMinExtent
  else SetVector(Result, -0.5, -0.5, -0.5);
end;

{ @routine $569C0C TXLODProxyActor_GetMaxExtent }
function TXLODProxyActor.GetMaxExtent: TAffineVector;
begin
  if FMasterObject <> nil then Result := FMasterObject.GetLOD(FLOD, FPreviousLOD).GetMaxExtent
  else SetVector(Result, 0.5, 0.5, 0.5);
end;
{ @end $569C0C }

{ @routine $569C54 TXLODProxyActor_Notification }
procedure TXLODProxyActor.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FMasterObject) then FMasterObject := nil;
end;
{ @end $569C54 }

{ @routine $569C6C TXLODProxyActor_SwitchToAnimation }
procedure TXLODProxyActor.SwitchToAnimation(const Name: AnsiString; Blend: Boolean);
begin
  SwitchToAnimation(FMasterObject.Animations.FindIndex(Name), Blend);
end;
{ @end $569C6C }

{ @routine $569C98 TXLODProxyActor_DoClampBlendAnimation }
procedure TXLODProxyActor.DoClampBlendAnimation;
begin
  if FTransitionFrame > -1 then
  begin
    if FTransitionFrame = FCurrentFrame then
    begin
      FTransitionFrame := -1;
      if FMasterObject.FSpatialData = Self then FMasterObject.CurrentFrameBlend := FTransitionFrame;
    end
    else
    begin
      if (FEndFrame - FTransitionFrame > AnimationEndFrame - FCurrentFrame) and
        (AnimationEndFrame - FCurrentFrame > 0) then
      begin
        FEndFrame := ClampValue((AnimationEndFrame - FCurrentFrame) + FTransitionFrame,
          FTransitionFrame, FEndFrame);
        if FMasterObject.FSpatialData = Self then FMasterObject.EndFrameBlend := FEndFrame;
      end;
    end;
  end;
end;
{ @end $569C98 }

{ @routine $569D28 TXLODProxyActor_DoBlendAnimationLessEnd }
procedure TXLODProxyActor.DoBlendAnimationLessEnd;
var
  MaxBlend, MinBlend, Remaining: Integer;
begin
  if FMasterObject.FSpatialData = Self then
    with FMasterObject do
    begin
      Self.FTransitionFrame := CurrentFrameBlend;
      Self.FCurrentFrame := CurrentFrame;
    end;
  if (FCurrentFrame < AnimationEndFrame) and (FTransitionFrame = -1) and
    (AnimationEndFrame <> AnimationStartFrame) then
  begin
    if FMaxFrameBlend < 1 then
    begin
      FTransitionFrame := FCurrentFrame;
      FStartFrame := FCurrentFrame;
      FEndFrame := AnimationEndFrame;
    end
    else
    begin
      if AnimationEndFrame - AnimationStartFrame < FMaxFrameBlend then
        MaxBlend := AnimationEndFrame - AnimationStartFrame
      else MaxBlend := FMaxFrameBlend;
      if (FMinFrameBlend > MaxBlend) or (FMinFrameBlend < 0) then MinBlend := MaxBlend
      else MinBlend := FMinFrameBlend;
      FEndFrame := ClampValue(FCurrentFrame + MaxBlend, FCurrentFrame, AnimationEndFrame);
      Remaining := FEndFrame - FCurrentFrame;
      if Remaining < MinBlend then
      begin
        if not FDeferredFrameBlend and (Remaining <= MinBlend * 0.5) then
          FTransitionFrame := AnimationStartFrame
        else FTransitionFrame := FCurrentFrame - (MinBlend - Remaining);
        FStartFrame := FTransitionFrame;
        FEndFrame := MinBlend + FTransitionFrame;
      end
      else
      begin
        FTransitionFrame := FCurrentFrame;
        FStartFrame := FCurrentFrame;
      end;
    end;
    if FMasterObject.FSpatialData = Self then
      with FMasterObject do
      begin
        CurrentFrameBlend := Self.FTransitionFrame;
        StartFrameBlend := Self.FStartFrame;
        EndFrameBlend := Self.FEndFrame;
      end;
  end;
end;
{ @end $569D28 }

{ @routine $569EB0 TXLODProxyActor_DoBlendAnimation }
procedure TXLODProxyActor.DoBlendAnimation;
var
  MaxBlend, MinBlend, Remaining: Integer;
begin
  if FMasterObject.FSpatialData = Self then
    with FMasterObject do
    begin
      Self.FTransitionFrame := CurrentFrameBlend;
      Self.FCurrentFrame := CurrentFrame;
    end;
  if (FTransitionFrame = -1) and (AnimationStartFrame <> AnimationEndFrame) then
  begin
    if FMaxFrameBlend < 1 then
    begin
      FTransitionFrame := FCurrentFrame;
      FStartFrame := FCurrentFrame;
      FEndFrame := AnimationEndFrame;
    end
    else
    begin
      if AnimationEndFrame - AnimationStartFrame < FMaxFrameBlend then
        MaxBlend := AnimationEndFrame - AnimationStartFrame
      else MaxBlend := FMaxFrameBlend;
      if (FMinFrameBlend > MaxBlend) or (FMinFrameBlend < 0) then MinBlend := MaxBlend
      else MinBlend := FMinFrameBlend;
      FEndFrame := ClampValue(FCurrentFrame + MaxBlend, FCurrentFrame, AnimationEndFrame);
      Remaining := FEndFrame - FCurrentFrame;
      if Remaining < MinBlend then
      begin
        if not FDeferredFrameBlend and (Remaining <= MinBlend * 0.5) then
          FTransitionFrame := AnimationStartFrame
        else FTransitionFrame := FCurrentFrame - (MinBlend - Remaining);
        FStartFrame := FTransitionFrame;
        FEndFrame := MinBlend + FTransitionFrame;
      end
      else
      begin
        FTransitionFrame := FCurrentFrame;
        FStartFrame := FCurrentFrame;
      end;
    end;
    if FMasterObject.FSpatialData = Self then
      with FMasterObject do
      begin
        CurrentFrameBlend := Self.FTransitionFrame;
        StartFrameBlend := Self.FStartFrame;
        EndFrameBlend := Self.FEndFrame;
      end;
  end;
end;
{ @end $569EB0 }

{ @routine $56A038 TXLODProxyActor_DoRandomCurrentFrame }
procedure TXLODProxyActor.DoRandomCurrentFrame(Delta: Single);
begin
  if FLastFrame <> -1 then
    FLastFrame := FPendingStartFrame + OSWGeometry.Round((FPendingEndFrame - FPendingStartFrame) * Delta)
  else
  begin
    FCurrentFrame := AnimationStartFrame + OSWGeometry.Round((AnimationEndFrame - AnimationStartFrame) * Delta);
    DoClampBlendAnimation;
  end;
end;
{ @end $56A038 }

{ @routine $56A0B0 TXLODProxyActor_DoSynchronize }
procedure TXLODProxyActor.DoSynchronize(Source: TXLODProxyActor);
begin
  AnimationStartFrame := Source.AnimationStartFrame;
  AnimationEndFrame := Source.AnimationEndFrame;
  FCurrentFrame := Source.FCurrentFrame;
  FFrameDelta := Source.FFrameDelta;
  FAnimationMode := Source.FAnimationMode;
  FTransitionFrame := Source.FTransitionFrame;
  FStartFrame := Source.FStartFrame;
  FEndFrame := Source.FEndFrame;
  FIntervalFactor := Source.FIntervalFactor;
  FMaxFrameBlend := Source.FMaxFrameBlend;
  FMinFrameBlend := Source.FMinFrameBlend;
  FDeferredFrameBlend := Source.FDeferredFrameBlend;
  FLastFrame := Source.FLastFrame;
  FPendingStartFrame := Source.FPendingStartFrame;
  FPendingEndFrame := Source.FPendingEndFrame;
end;
{ @end $56A0B0 }

{ @routine $56A168 TXLODProxyActor_SetAnimationIndex }
procedure TXLODProxyActor.SwitchToAnimation(Index: Integer; Blend: Boolean); // @identity SetAnimationIndex
var
  PreviousActor, GroupActor: TXLODActor;
  LibItem: TXLODActorLibItem;
  Animation: TXAnimation;
  Group: Integer;
begin
  if (Index >= 0) and (Index < FMasterObject.Animations.Count) then
  begin
    if FMasterObject.AAGroup >= 0 then
    begin
      Group := FMasterObject.Animations.GetItems(Index).AAGroup;
      if (Group <> FMasterObject.AAGroup) and (Cardinal(Group) < FMasterObject.AAGroups.Count) then
      begin
        GroupActor := TXLODActor(FMasterObject.AAGroups[Group]);
        if GroupActor <> nil then
        begin
          PreviousActor := FMasterObject;
          FMasterObject := GroupActor;
          FMasterObject.FSpatialData := PreviousActor.FSpatialData;
          Blend := False;
          FTransitionFrame := -1;
          LibItem := TXLODActorLibItem(FMasterObject.LibItemOwner);
          if not LibItem.GetLODActorLoaded then LibItem.SetLODActorLoaded(True);
          if FMasterObject.FSpatialData = Self then
          begin
            FMasterObject.AnimationMode := FAnimationMode;
            FMasterObject.CurrentFrameBlend := FTransitionFrame;
          end;
          if FMasterObject.GetActorCount - 1 < FLOD then FLOD := 0;
          if Assigned(FOnMasterChanged) then FOnMasterChanged(Self, PreviousActor);
        end;
      end;
    end;
    Animation := FMasterObject.Animations.GetItems(Index);
    if FDeferredFrameBlend and (FTransitionFrame <> -1) then
    begin
      FPendingStartFrame := Animation.StartFrame;
      FPendingEndFrame := Animation.EndFrame;
      FLastFrame := Animation.StartFrame;
    end
    else
    begin
      if Blend then DoBlendAnimation;
      AnimationStartFrame := Animation.StartFrame;
      AnimationEndFrame := Animation.EndFrame;
      FCurrentFrame := Animation.StartFrame;
      DoClampBlendAnimation;
    end;
    if FMasterObject.FSpatialData = Self then
      with FMasterObject do
      begin
        DirectCurrentFrame := Self.FCurrentFrame;
        DirectStartFrame := Self.AnimationStartFrame;
        DirectEndFrame := Self.AnimationEndFrame;
      end;
    CurrentAnimationIndex := Index;
  end;
end;
{ @end $56A168 }

{ @routine $56A364 TXLODProxyActor_SwitchAAGroup }
function TXLODProxyActor.SwitchAAGroup(Group: Integer): Boolean;
var
  PreviousActor, GroupActor: TXLODActor;
  LibItem: TXLODActorLibItem;
begin
  if (FMasterObject.AAGroup >= 0) and (Group <> FMasterObject.AAGroup) and
    (Cardinal(Group) < FMasterObject.AAGroups.Count) then
  begin
    GroupActor := TXLODActor(FMasterObject.AAGroups[Group]);
    if GroupActor <> nil then
    begin
      Result := True;
      PreviousActor := FMasterObject;
      FMasterObject := GroupActor;
      FTransitionFrame := -1;
      LibItem := TXLODActorLibItem(FMasterObject.LibItemOwner);
      if not LibItem.GetLODActorLoaded then LibItem.SetLODActorLoaded(True);
      if FMasterObject.FSpatialData = Self then
      begin
        FMasterObject.DirectStartFrame := AnimationStartFrame;
        FMasterObject.DirectEndFrame := AnimationEndFrame;
        FMasterObject.DirectCurrentFrame := FCurrentFrame;
        FMasterObject.CurrentFrameBlend := FTransitionFrame;
        FMasterObject.CurrentFrameDelta := FFrameDelta;
        FMasterObject.AnimationMode := FAnimationMode;
      end;
      if FMasterObject.GetActorCount - 1 < FLOD then FLOD := 0;
      if Assigned(FOnMasterChanged) then FOnMasterChanged(Self, PreviousActor);
    end
    else Result := False;
  end
  else Result := False;
end;
{ @end $56A364 }

procedure TXLODProxyActor.SetLODActorFields(ActorIndex, LODIndex: Integer);
begin
  FLOD := ActorIndex;
  FPreviousLOD := LODIndex;
end;

{ @routine $56A49C TXLODProxyActor_GetFrameBlendFields }
procedure TXLODProxyActor.GetFrameBlendFields(var Frame, FirstFrame, LastFrame: Integer);
begin
  if FMasterObject.FSpatialData = Self then
    with FMasterObject do
    begin
      Frame := CurrentFrameBlend;
      FirstFrame := StartFrameBlend;
      LastFrame := EndFrameBlend;
    end
  else
  begin
    Frame := FTransitionFrame;
    FirstFrame := FStartFrame;
    LastFrame := FEndFrame;
  end;
end;
{ @end $56A49C }

{ @routine $56A4EC TXLODProxyActor_SetFrameBlendFields }
procedure TXLODProxyActor.SetFrameBlendFields(Frame, FirstFrame, LastFrame: Integer);
begin
  FTransitionFrame := Frame;
  FStartFrame := FirstFrame;
  FEndFrame := LastFrame;
  if FMasterObject.FSpatialData = Self then
    with FMasterObject do
    begin
      CurrentFrameBlend := Frame;
      StartFrameBlend := FirstFrame;
      EndFrameBlend := LastFrame;
    end;
end;
{ @end $56A4EC }

function TXLODProxyActor.NextFrameIndex: Integer;
begin
  case FAnimationMode of
    aamLoop, aamBounceForward:
      begin
        Result := FCurrentFrame + 1;
        if Result > AnimationEndFrame then
        begin
          Result := AnimationStartFrame + (Result - AnimationEndFrame - 1);
          if Result > AnimationEndFrame then Result := AnimationEndFrame;
        end;
      end;
    aamNone, aamPlayOnce:
      begin
        Result := FCurrentFrame + 1;
        if Result > AnimationEndFrame then Result := AnimationEndFrame;
      end;
    aamBounceBackward, aamLoopBackward:
      begin
        Result := FCurrentFrame - 1;
        if Result < AnimationStartFrame then
        begin
          Result := AnimationEndFrame - (AnimationStartFrame - Result - 1);
          if Result < AnimationStartFrame then Result := AnimationStartFrame;
        end;
      end;
  else
    Result := FCurrentFrame;
  end;
end;

procedure TXLODProxyActor.NextFrame(Steps: Integer);
var
  Remaining: Integer;
begin
  Remaining := Steps;
  if (FTransitionFrame > -1) and (Remaining > 0) then
  begin
    FTransitionFrame := FTransitionFrame + Remaining;
    if FTransitionFrame > FEndFrame then FTransitionFrame := -1;
  end;
  while Remaining > 0 do
  begin
    FCurrentFrame := NextFrameIndex;
    Remaining := Remaining - 1;
  end;
end;

procedure TXLODProxyActor.PrevFrame(Steps: Integer);
var
  Frame: Integer;
begin
  Frame := FCurrentFrame - Steps;
  if Frame < AnimationStartFrame then
  begin
    Frame := AnimationEndFrame - (AnimationStartFrame - Frame);
    if Frame < AnimationStartFrame then Frame := AnimationStartFrame;
  end;
  FCurrentFrame := Frame;
end;

{ @routine $56A530 TXLODProxyActor_FrameCount }
function TXLODProxyActor.FrameCount: Integer;
begin
  case FMasterObject.FActorType of
    aarMorph: Result := FMasterObject.GetMeshObjectsByIndex(FLOD, FPreviousLOD).MorphTargetCount *
      FMasterObject.GetLOD(FLOD, FPreviousLOD).ScaleFrames;
    aarTransform: Result := FMasterObject.FRootFrame.SkeletonCount;
    aarNone: Result := 0;
  else
    Result := 0;
  end;
end;
{ @end $56A530 }

{ @routine $56A5A0 TXLODProxyActor_GetFrameAnimationName }
function TXLODProxyActor.GetFrameAnimationName: AnsiString;
begin
  if (CurrentAnimationIndex >= 0) and (CurrentAnimationIndex < FMasterObject.Animations.Count) then
    Result := FMasterObject.Animations.GetItems(CurrentAnimationIndex).Name
  else Result := '';
end;
{ @end $56A5A0 }

{ @routine $56A5F4 TXLODProxyActor_SetFrameAnimationName }
procedure TXLODProxyActor.SetFrameAnimationName(const Name: AnsiString);
begin
  SwitchToAnimation(Name, False);
end;
{ @end $56A5F4 }

{ @routine $56A5FC TXLODProxyActor_SetFrameAnimationIndex }
procedure TXLODProxyActor.SetFrameAnimationIndex(Index: Integer);
begin
  SwitchToAnimation(Index, False);
end;
{ @end $56A5FC }

{ @routine $56A604 TXLODProxyActor_GetCurrentFramePosition }
function TXLODProxyActor.GetCurrentFramePosition: Single;
begin
  Result := (FCurrentFrame - AnimationStartFrame) / (AnimationEndFrame - AnimationStartFrame);
end;
{ @end $56A604 }

{ @routine $56A63C TXLODProxyActor_SetCurrentFramePosition }
procedure TXLODProxyActor.SetCurrentFramePosition(Value: Single);
var
  FrameSpan: Integer;
begin
  FrameSpan := AnimationEndFrame - AnimationStartFrame;
  FCurrentFrame := AnimationStartFrame + OSWGeometry.Trunc(FrameSpan * Value - 1) mod FrameSpan + 1;
  FFrameDelta := 0;
end;
{ @end $56A63C }

{ @routine $56A690 TXLODProxyActor_SetProgress }
procedure TXLODProxyActor.SetProgress(const Times: TProgressTimes);
begin
  FProgressTimes := Times;
  FLastProgressTime := Times.NewTime;
end;
{ @end $56A690 }

// @unit-initialization $56A6E4
// @unit-finalization $56A6B4
initialization
end.
