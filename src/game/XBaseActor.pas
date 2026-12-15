unit XBaseActor;

interface

uses Classes, OSWVectorFileObjects, OSWGeometry, OSWMisc, OSWScene, OSWState, OSWPersistentClasses, OSWTexture;

type
  TXBaseActorRenderOptimizeOption = (baroCompileFrameOnRequest); // @size $01
  TXBaseActorRenderOptimizeOptions = set of TXBaseActorRenderOptimizeOption; // @size $01
  TXActorOption = (aoNone, aoRenderOptimize); // @size $01
  TXActorOptions = set of TXActorOption; // @size $01

  TXAnimation = class(TCollectionItem) // @size $1C
  public
    FName: AnsiString; // @offset $0C
    FStartFrame: Integer; // @offset $10
    FEndFrame: Integer; // @offset $14
    FAAGroup: Integer; // @offset $18
    procedure SetStartFrame(Value: Integer); // @addr $551320
    procedure SetEndFrame(Value: Integer); // @addr $55133C
    procedure SetAsString(const Value: AnsiString); // @addr $551358
    function GetAsString: AnsiString; // @addr $5514D4
    procedure Assign(Source: TPersistent); override; // @addr $551254 @slot $08
    function GetDisplayName: AnsiString; override; // @addr $55129C @slot $0C
    constructor Create(Collection: TCollection); override; // @addr $551218 @slot $1C
  published
    property Name: AnsiString read FName write FName;
    property StartFrame: Integer read FStartFrame write SetStartFrame;
    property EndFrame: Integer read FEndFrame write SetEndFrame;
    property AAGroup: Integer read FAAGroup write FAAGroup;
    property AsString: AnsiString read GetAsString write SetAsString;
  end;

  TXAnimations = class(TCollection) // @size $1C
  public
    procedure DeleteFrame(Frame: Integer); // @unbound
  public
    FFileName: AnsiString; // @offset $18
    constructor Create; // @addr $551540
    function GetItems(Index: Integer): TXAnimation; // @addr $55157C
    function Add: TXAnimation; // @addr $551590
    function FindName(const Name: AnsiString): TXAnimation; // @addr $5515A8
    function FindIndex(const Name: AnsiString): Integer; // @addr $5515FC
    procedure LoadFromStream(Stream: TStream); // @addr $551610
    procedure LoadFromFile(const Path: AnsiString); // @addr $5516BC
  published
    property FileName: AnsiString read FFileName write FFileName;
  public
    function FindFrame(Frame: Integer): TXAnimation; overload; // @unbound
    function FindFrame(First, Last: Integer): TXAnimation; overload; // @unbound
    function FindItemID(ID: Integer): TXAnimation; // @unbound
    procedure SetItems(Index: Integer; Value: TXAnimation); // @unbound
    procedure SetToStrings(Strings: TStrings); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

  TXBaseActor = class(TOSWBaseMesh) // @size $154
  public
    FFrameHandles: TPersistentObjectList; // @offset $E0
    FStartFrame: Integer; // @offset $E4
    FEndFrame: Integer; // @offset $E8
    FActorType: TActorAnimationReference; // @offset $EC
    FCurrentFrame: Integer; // @offset $F0
    FCurrentFrameDelta: Single; // @offset $F4
    FFrameInterpolation: TActorFrameInterpolation; // @offset $F8
    FInterval: Integer; // @offset $FC
    FOrignInterval: Integer; // @offset $100
    FAnimationMode: TActorAnimationMode; // @offset $104
    FOnFrameChanged: TNotifyEvent; // @offset $108
    FOnEndFrameReached: TNotifyEvent; // @offset $110
    FOnStartFrameReached: TNotifyEvent; // @offset $118
    FAnimations: TXAnimations; // @offset $120
    FCurrentFrameBlend: Integer; // @offset $124
    FStartFrameBlend: Integer; // @offset $128
    FEndFrameBlend: Integer; // @offset $12C
    FOptions: TXActorOptions; // @offset $130
    FMaterialIndex: Integer; // @offset $134
    FOnMaterialChanged: TNotifyEvent; // @offset $138
    FRenderOptimizeOptions: TXBaseActorRenderOptimizeOptions; // @offset $140
    FRootFrame: TSkeletonFrame; // @offset $144
    FGotColors: Boolean; // @offset $148
    FScaleFrames: Integer; // @offset $14C
    FIdentityTLFFrame: Integer; // @offset $150
    destructor Destroy; override;// @addr $551888
    procedure SetCurrentFrame(Value: Integer); // @addr $5519E4
    procedure SetStartFrame(Value: Integer); // @addr $551AAC
    procedure SetEndFrame(Value: Integer); // @addr $551B00
    procedure SetAnimations(Value: TXAnimations); // @addr $551B40
    function StoreAnimations: Boolean; // @addr $551B54
    procedure SetOptions(const Value: TXActorOptions); // @addr $551B78
    function NextFrameBlendIndex: Integer; // @addr $551BA0
    function NextFrameIndex: Integer; // @addr $551BD8
    procedure NextFrame(Steps: Integer); // @addr $551C58
    procedure PrepareMaterial; // @addr $552450
    function FrameCount: Integer; // @addr $55247C
    procedure DoProgressFrameAnimation(const Times: TProgressTimes); // @addr $5524C0
    procedure Synchronize(Source: TXBaseActor); // @addr $5525A4
    function GetTransformationFrameListPosition(Frame: Integer): TVector; // @addr $553104 @ida "void __usercall $name(void *Self@<eax>, int Frame@<edx>, float *Result@<ecx>);"
    function GetTransformationFrameListRotMat(Frame: Integer): TMatrix; // @addr $553138 @ida "void __usercall $name(void *Self@<eax>, int Frame@<edx>, float *Result@<ecx>);"
    function GetTransformationFrameListMatrix(Frame: Integer): TMatrix; overload; // @addr $5530DC @ida "void __usercall $name(void *Self@<eax>, int Frame@<edx>, float *Result@<ecx>);"
    function GetMaterialName: AnsiString; // @addr $552688
    function MaterialCount: Integer; // @addr $55272C
    procedure SetRenderOptimizeOptions(const Value: TXBaseActorRenderOptimizeOptions); // @addr $552E5C
    function GetTransformationFrameListMatrix(Frame, NextFrame: Integer; Delta: Single): TMatrix; overload; // @addr $552E8C @ida "void __userpurge $name(void *Self@<eax>, int Frame@<edx>, int NextFrame@<ecx>, float *Result@<^0>, float Delta@<^4>);" @identity InterpolatedTransformationFrameListMatrix
    function GetIdentityTLFFrame: Integer; // @addr $5532AC
    procedure BuildListMorphTarget(var RCI: TRenderContextInfo); // @addr $552380
    procedure Assign(Source: TPersistent); override; // @addr $5518CC @slot $08
    constructor Create(AOwner: TComponent); override; // @addr $55171C @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $552568 @slot $30
    procedure DestroyHandle; override; // @addr $552DFC @slot $40
    function GetHandle(var RCI: TRenderContextInfo): Cardinal; override; // @addr $552B54 @slot $4C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $551D8C @slot $90
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $553854 @slot $98
    procedure PrepareMesh; override; // @addr $5523FC @slot $B4
    procedure PrepareBuildList(var RCI: TRenderContextInfo); override; // @addr $552478 @slot $B8
    function GetHandleList: TPersistentObjectList; virtual; // @addr $55392C @slot $E4
    procedure SetHandleList(Value: TPersistentObjectList); virtual; // @addr $553934 @slot $E8
    procedure PrepareProperties; virtual; // @addr $551788 @slot $EC
    procedure LoadFromStream(const FileName: AnsiString; Stream: TStream); override; // @addr $552570 @slot $D0
    procedure SetMaterialName(const Name: AnsiString); // @addr $55265C
    procedure SetMaterialIndex(Value: Integer); // @addr $5526A4
    procedure LerpTransformationFrameListMatrix; // @addr $553344
    procedure TransformationFrameListMatrix; // @addr $553484
    procedure DoRenderMesh(var RCI: TRenderContextInfo); // @addr $553610
    procedure DoBaseRender(var RCI: TRenderContextInfo); // @addr $55385C
  published
    property StartFrame: Integer read FStartFrame write SetStartFrame default 0;
    property EndFrame: Integer read FEndFrame write SetEndFrame default 0;
    property DirectStartFrame: Integer read FStartFrame write FStartFrame;
    property DirectEndFrame: Integer read FEndFrame write FEndFrame;
    property Reference: TActorAnimationReference read FActorType write FActorType default aarMorph;
    property CurrentFrame: Integer read FCurrentFrame write SetCurrentFrame default 0;
    property DirectCurrentFrame: Integer read FCurrentFrame write FCurrentFrame;
    property CurrentFrameDelta: Single read FCurrentFrameDelta write FCurrentFrameDelta;
    property FrameInterpolation: TActorFrameInterpolation read FFrameInterpolation write FFrameInterpolation default afpLinear;
    property CurrentFrameBlend: Integer read FCurrentFrameBlend write FCurrentFrameBlend;
    property StartFrameBlend: Integer read FStartFrameBlend write FStartFrameBlend;
    property EndFrameBlend: Integer read FEndFrameBlend write FEndFrameBlend;
    property AnimationMode: TActorAnimationMode read FAnimationMode write FAnimationMode default aamNone;
    property Interval: Integer read FInterval write FInterval;
    property OrignInterval: Integer read FOrignInterval write FOrignInterval;
    property Options: TXActorOptions read FOptions write SetOptions default [];
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property Animations: TXAnimations read FAnimations write SetAnimations stored StoreAnimations;
    property AutoCentering;
    property MaterialLibrary;
    property LightmapLibrary;
    property UseMeshMaterials;
    property NormalsOrientation;
    property MaterialName: AnsiString read GetMaterialName write SetMaterialName;
    property MaterialIndex: Integer read FMaterialIndex write SetMaterialIndex;
    property OnMaterialChanged: TNotifyEvent read FOnMaterialChanged write FOnMaterialChanged;
    property RenderOptimizeOptions: TXBaseActorRenderOptimizeOptions read FRenderOptimizeOptions write SetRenderOptimizeOptions;
    property HandleList: TPersistentObjectList read GetHandleList write SetHandleList;
    property TransformationFrameList: TSkeletonFrame read FRootFrame;
    property GotColors: Boolean read FGotColors write FGotColors;
    property ScaleFrames: Integer read FScaleFrames write FScaleFrames;
    property IdentityTLFFrame: Integer read GetIdentityTLFFrame;
  public
    procedure SwitchToAnimation(const Name: AnsiString; Smooth: Boolean); overload; // @unbound
    procedure SwitchToAnimation(Index: Integer; Smooth: Boolean); overload; // @unbound
    procedure SwitchToAnimation(Animation: TXAnimation; Smooth: Boolean); overload; // @unbound
    function CurrentAnimation: AnsiString; // @unbound
    procedure FastNextFrame(Steps: Integer); // @unbound
    procedure PrevFrame(Steps: Integer); // @unbound
    procedure SetReference(Value: TActorAnimationReference); // @unbound
    procedure DoFastProgressFrameAnimation(const Times: TProgressTimes); // @unbound
    procedure DoRenderMeshMaterials(var RCI: TRenderContextInfo); // @unbound
    procedure BuildHandleList(var RCI: TRenderContextInfo); // @unbound
  end;

const
  cTXActorOption: array[TXActorOption] of AnsiString = ('aoNone', 'aoRenderOptimize'); // @addr $8F61F0 @indirect $8FBA34
  cTXBaseActorRenderOptimizeOption: array[TXBaseActorRenderOptimizeOption] of AnsiString = ('baroCompileFrameOnRequest'); // @addr $8F61F8 @indirect $8FC950

var
  vMeshesTriangleCount: Integer = 0; // @addr $8F61FC @indirect $8FBB2C
  vMeshesRenderCount: Integer = 0; // @addr $8F6200
  vTransformMeshesBlendCount: Integer = 0; // @addr $8F6204 @indirect $8FC394
  vTransformMeshesLerpBlendCount: Integer = 0; // @addr $8F6208 @indirect $8FCD78

implementation

uses OSWUtils, SysUtils, StrUtils, XDateTimeManager, OSWOpenGL, OSWXOpenGL, OSWContext, OSWApplicationFileIO, OSWFileMD2, OSWFile3DS;

{ @routine $551218 TXAnimation_Create }
constructor TXAnimation.Create(Collection: TCollection);
begin
  AAGroup := -1;
  inherited Create(Collection);
end;
{ @end $551218 }

{ @routine $551254 TXAnimation_Assign }
procedure TXAnimation.Assign(Source: TPersistent);
begin
  if Source is TXAnimation then
  begin
    Name := TXAnimation(Source).Name;
    FStartFrame := TXAnimation(Source).StartFrame;
    FEndFrame := TXAnimation(Source).EndFrame;
    AAGroup := TXAnimation(Source).AAGroup;
  end
  else inherited Assign(Source);
end;
{ @end $551254 }

{ @routine $55129C TXAnimation_GetDisplayName }
function TXAnimation.GetDisplayName: AnsiString;
begin
  Result := Format('%d - %s (%d) [%d - %d]', [Index, Name, AAGroup, StartFrame, EndFrame]);
end;
{ @end $55129C }

{ @routine $551320 TXAnimation_SetStartFrame }
procedure TXAnimation.SetStartFrame(Value: Integer);
begin
  if Value < 0 then FStartFrame := 0 else FStartFrame := Value;
  if StartFrame > EndFrame then FEndFrame := StartFrame;
end;
{ @end $551320 }

{ @routine $55133C TXAnimation_SetEndFrame }
procedure TXAnimation.SetEndFrame(Value: Integer);
begin
  if Value < 0 then FEndFrame := 0 else FEndFrame := Value;
  if StartFrame > EndFrame then FStartFrame := EndFrame;
end;
{ @end $55133C }

{ @routine $551358 TXAnimation_SetAsString }
procedure TXAnimation.SetAsString(const Value: AnsiString);
var
  Last, First: Integer;
  GroupText: AnsiString;
begin
  try
    First := 1;
    if Value[First] = '"' then First := 2;
    Last := PosEx(',', Value, First);
    if Value[Last-1] = '"' then Name := Copy(Value, First, Last - First - 1)
    else Name := Copy(Value, First, Last - First);
    First := Last + 1;
    Last := PosEx(',', Value, First);
    FStartFrame := StrToInt(Copy(Value, First, Last - First));
    First := Last + 1;
    Last := PosEx(',', Value, First);
    if Last = 0 then Last := Length(Value);
    FEndFrame := StrToInt(Copy(Value, First, Last - First));
    First := Last + 1;
    if First <= Length(Value) then
    begin
      GroupText := Copy(Value, First, Length(Value));
      AAGroup := StrToIntDef(GroupText, -1);
    end
    else AAGroup := -1;
  finally
  end;
end;
{ @end $551358 }

{ @routine $5514D4 TXAnimation_GetAsString }
function TXAnimation.GetAsString: AnsiString;
begin
  Result := Format('"%s",%d,%d,%d', [Name, StartFrame, EndFrame, AAGroup]);
end;
{ @end $5514D4 }

{ @routine $551540 TXAnimations_Create }
constructor TXAnimations.Create;
begin
  inherited Create(TXAnimation);
end;
{ @end $551540 }

procedure TXAnimations.SetItems(Index: Integer; Value: TXAnimation);
begin
  inherited SetItem(Index, Value);
end;

{ @routine $55157C TXAnimations_GetItems }
function TXAnimations.GetItems(Index: Integer): TXAnimation;
begin
  Result := TXAnimation(inherited GetItem(Index));
end;
{ @end $55157C }

{ @routine $551590 TXAnimations_Add }
function TXAnimations.Add: TXAnimation;
begin
  Result := inherited Add as TXAnimation;
end;
{ @end $551590 }

function TXAnimations.FindItemID(ID: Integer): TXAnimation;
begin
  Result := inherited FindItemID(ID) as TXAnimation;
end;

{ @routine $5515A8 TXAnimations_FindName }
function TXAnimations.FindName(const Name: AnsiString): TXAnimation;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).Name, Name) then
    begin
      Result := GetItems(I);
      Exit;
    end;
end;
{ @end $5515A8 }

{ @routine $5515FC TXAnimations_FindIndex }
function TXAnimations.FindIndex(const Name: AnsiString): Integer;
var Item: TXAnimation;
begin
  Item := FindName(Name);
  if Item <> nil then Result := Item.Index else Result := -1;
end;
{ @end $5515FC }

function TXAnimations.FindFrame(Frame: Integer): TXAnimation;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    with GetItems(I) do
      if (StartFrame <= Frame) and (EndFrame >= Frame) then
      begin
        Result := GetItems(I);
        Break;
      end;
end;

function TXAnimations.FindFrame(First, Last: Integer): TXAnimation;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    with GetItems(I) do
      if (StartFrame = First) and (EndFrame = Last) then
      begin
        Result := GetItems(I);
        Break;
      end;
end;

procedure TXAnimations.SetToStrings(Strings: TStrings);
var I: Integer;
begin
  Strings.BeginUpdate;
  Strings.Clear;
  for I := 0 to Count - 1 do
    Strings.Add(GetItems(I).Name);
  Strings.EndUpdate;
end;

procedure TXAnimations.SaveToStream(Stream: TStream);
var I: Integer;
begin
  WriteCRLFString(Stream, 'AAF');
  WriteCRLFString(Stream, IntToStr(Count));
  for I := 0 to Count - 1 do
    WriteCRLFString(Stream, GetItems(I).AsString);
end;

{ @routine $551610 TXAnimations_LoadFromStream }
procedure TXAnimations.LoadFromStream(Stream: TStream);
var
  I: Integer;
begin
  Clear;
  if SameText(ReadCRLFString(Stream), 'AAF') then;
  for I := 0 to StrToInt(ReadCRLFString(Stream)) - 1 do
    Add.SetAsString(ReadCRLFString(Stream));
end;
{ @end $551610 }

procedure TXAnimations.SaveToFile(const Path: AnsiString);
var Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $5516BC TXAnimations_LoadFromFile }
procedure TXAnimations.LoadFromFile(const Path: AnsiString);
var Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromStream(Stream);
    FileName := Path;
  finally
    Stream.Free;
  end;
end;
{ @end $5516BC }

procedure TXAnimations.DeleteFrame(Frame: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    with GetItems(I) do
    begin
      if FStartFrame >= Frame then Dec(FStartFrame);
      if FEndFrame >= Frame then Dec(FEndFrame);
    end;
end;

{ @routine $55171C TXBaseActor_Create }
constructor TXBaseActor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw];
  SetVisible(False);
  FRootFrame := TSkeletonFrame.Create;
  PrepareProperties;
end;
{ @end $55171C }

{ @routine $551788 TXBaseActor_PrepareProperties }
procedure TXBaseActor.PrepareProperties;
begin
  FStartFrame := 0;
  FEndFrame := 0;
  FActorType := aarNone;
  FCurrentFrame := 0;
  CurrentFrameDelta := 0;
  FFrameInterpolation := afpNone;
  FInterval := 100;
  FOrignInterval := 100;
  FAnimationMode := aamNone;
  OnFrameChanged := nil;
  OnEndFrameReached := nil;
  OnStartFrameReached := nil;
  FAnimations := nil;
  CurrentFrameBlend := -1;
  StartFrameBlend := -1;
  EndFrameBlend := -1;
  FOptions := [];
  FMaterialIndex := -1;
  OnMaterialChanged := nil;
  FRenderOptimizeOptions := [];
  SetUseMeshMaterials(False);
  FRootFrame.TransformMode := sftQuaternion;
  GotColors := False;
  ScaleFrames := 1;
  FIdentityTLFFrame := -1;
end;
{ @end $551788 }

{ @routine $551888 TXBaseActor_Destroy }
destructor TXBaseActor.Destroy;
begin
  DestroyHandle;
  FFrameHandles.Free;
  FRootFrame.Destroy;
  inherited Destroy;
end;
{ @end $551888 }

{ @routine $5518CC TXBaseActor_Assign }
procedure TXBaseActor.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXBaseActor then
  begin
    FAnimations := TXBaseActor(Source).Animations;
    FAnimationMode := TXBaseActor(Source).AnimationMode;
    FOptions := TXBaseActor(Source).Options;
    OnFrameChanged := TXBaseActor(Source).OnFrameChanged;
    OnEndFrameReached := TXBaseActor(Source).OnEndFrameReached;
    OnStartFrameReached := TXBaseActor(Source).OnStartFrameReached;
    Material.SetMaterialLibrary(TXBaseActor(Source).Material.MaterialLibrary);
    SetMaterialLibrary(TXBaseActor(Source).MaterialLibrary);
    OnMaterialChanged := TXBaseActor(Source).OnMaterialChanged;
    FRenderOptimizeOptions := TXBaseActor(Source).RenderOptimizeOptions;
    FRootFrame := TXBaseActor(Source).FRootFrame;
    GotColors := TXBaseActor(Source).GotColors;
    ScaleFrames := TXBaseActor(Source).ScaleFrames;
    FIdentityTLFFrame := TXBaseActor(Source).FIdentityTLFFrame;
    Synchronize(TXBaseActor(Source));
  end;
end;
{ @end $5518CC }

{ @routine $5519E4 TXBaseActor_SetCurrentFrame }
procedure TXBaseActor.SetCurrentFrame(Value: Integer);
begin
  if Value <> FCurrentFrame then
  begin
    if (Value > FrameCount - 1) and (FrameCount > 0) then FCurrentFrame := FrameCount - 1
    else if Value < 0 then FCurrentFrame := 0
    else FCurrentFrame := Value;
    CurrentFrameDelta := 0;
    case FAnimationMode of
      aamPlayOnce: if FCurrentFrame = FEndFrame then FAnimationMode := aamNone;
      aamBounceForward: if FCurrentFrame = FEndFrame then FAnimationMode := aamBounceBackward;
      aamBounceBackward: if FCurrentFrame = FStartFrame then FAnimationMode := aamBounceForward;
    end;
    if Assigned(OnFrameChanged) then OnFrameChanged(Self);
  end;
end;
{ @end $5519E4 }

{ @routine $551AAC TXBaseActor_SetStartFrame }
procedure TXBaseActor.SetStartFrame(Value: Integer);
begin
  if (Value >= 0) and (Value < FrameCount) and (Value <> FStartFrame) then FStartFrame := Value;
  if FEndFrame < FStartFrame then FEndFrame := FStartFrame;
  if FCurrentFrame < FStartFrame then SetCurrentFrame(FStartFrame);
end;
{ @end $551AAC }

{ @routine $551B00 TXBaseActor_SetEndFrame }
procedure TXBaseActor.SetEndFrame(Value: Integer);
begin
  if (Value >= 0) and (Value < FrameCount) and (Value <> FEndFrame) then FEndFrame := Value;
  if FCurrentFrame > FEndFrame then SetCurrentFrame(FEndFrame);
end;
{ @end $551B00 }

procedure TXBaseActor.SetReference(Value: TActorAnimationReference);
begin
  if Value <> FActorType then
  begin
    FActorType := Value;
    SetStartFrame(FStartFrame);
    SetEndFrame(FEndFrame);
    SetCurrentFrame(FCurrentFrame);
    StructureChanged;
  end;
end;

{ @routine $551B40 TXBaseActor_SetAnimations }
procedure TXBaseActor.SetAnimations(Value: TXAnimations);
begin
  FAnimations := Value;
  CurrentFrameBlend := -1;
end;
{ @end $551B40 }

{ @routine $551B54 TXBaseActor_StoreAnimations }
function TXBaseActor.StoreAnimations: Boolean;
begin
  if Assigned(Animations) then Result := Animations.Count > 0 else Result := False;
end;
{ @end $551B54 }

{ @routine $551B78 TXBaseActor_SetOptions }
procedure TXBaseActor.SetOptions(const Value: TXActorOptions);
begin
  if Value <> FOptions then
  begin
    FOptions := Value;
    StructureChanged;
  end;
end;
{ @end $551B78 }

{ @routine $551BA0 TXBaseActor_NextFrameBlendIndex }
function TXBaseActor.NextFrameBlendIndex: Integer;
begin
  case FAnimationMode of
    aamLoop, aamBounceForward, aamNone, aamPlayOnce:
      begin
        Result := CurrentFrameBlend + 1;
        if Result > EndFrameBlend then Result := EndFrameBlend;
      end;
  else
    Result := CurrentFrameBlend - 1;
    if Result < StartFrameBlend then Result := StartFrameBlend;
  end;
end;
{ @end $551BA0 }

{ @routine $551BD8 TXBaseActor_NextFrameIndex }
function TXBaseActor.NextFrameIndex: Integer;
begin
  case FAnimationMode of
    aamLoop, aamBounceForward:
      begin
        Result := FCurrentFrame + 1;
        if Result > FEndFrame then
        begin
          Result := FStartFrame + (Result - FEndFrame - 1);
          if Result > FEndFrame then Result := FEndFrame;
        end;
      end;
    aamNone, aamPlayOnce:
      begin
        Result := FCurrentFrame + 1;
        if Result > FEndFrame then Result := FEndFrame;
      end;
    aamBounceBackward, aamLoopBackward:
      begin
        Result := FCurrentFrame - 1;
        if Result < FStartFrame then
        begin
          Result := FEndFrame - (FStartFrame - Result - 1);
          if Result < FStartFrame then Result := FStartFrame;
        end;
      end;
  else Result := FCurrentFrame;
  end;
end;
{ @end $551BD8 }

procedure TXBaseActor.FastNextFrame(Steps: Integer);
var Advance: Integer;
begin
  if FCurrentFrameBlend > -1 then FCurrentFrameBlend := -1;
  case FAnimationMode of
    aamLoop, aamBounceForward:
      while Steps > 0 do
      begin
        Advance := FEndFrame - FCurrentFrame;
        if Advance > Steps then Advance := Steps;
        Steps := Steps - Advance;
        FCurrentFrame := FCurrentFrame + Advance;
        if FCurrentFrame = FEndFrame then
        begin
          FCurrentFrame := FStartFrame;
          if Assigned(OnEndFrameReached) then OnEndFrameReached(Self);
          if Assigned(OnStartFrameReached) then OnStartFrameReached(Self);
          if FCurrentFrame = FEndFrame then Break;
        end;
      end;
    aamNone, aamPlayOnce:
      begin
        FCurrentFrame := FCurrentFrame + Steps;
        if FCurrentFrame > FEndFrame then
        begin
          SetCurrentFrame(FEndFrame);
          if Assigned(OnEndFrameReached) then OnEndFrameReached(Self);
        end;
      end;
    aamBounceBackward, aamLoopBackward:
      while Steps > 0 do
      begin
        Advance := FCurrentFrame - FStartFrame;
        if Advance > Steps then Advance := Steps;
        Steps := Steps - Advance;
        FCurrentFrame := FCurrentFrame - Advance;
        if FCurrentFrame = FStartFrame then
        begin
          FCurrentFrame := FEndFrame;
          if Assigned(OnStartFrameReached) then OnStartFrameReached(Self);
          if Assigned(OnEndFrameReached) then OnEndFrameReached(Self);
          if FCurrentFrame = FStartFrame then Break;
        end;
      end;
  end;
end;

{ @routine $551C58 TXBaseActor_NextFrame }
procedure TXBaseActor.NextFrame(Steps: Integer);
var Remaining: Integer;
begin
  Remaining := Steps;
  if CurrentFrameBlend > -1 then
  begin
    case FAnimationMode of
      aamLoop, aamBounceForward, aamNone, aamPlayOnce:
        begin
          FCurrentFrameBlend := FCurrentFrameBlend + Remaining;
          if CurrentFrameBlend > EndFrameBlend then CurrentFrameBlend := -1;
        end;
    else
      FCurrentFrameBlend := FCurrentFrameBlend - Remaining;
      if CurrentFrameBlend < StartFrameBlend then CurrentFrameBlend := -1;
    end;
    while Remaining > 0 do
    begin
      SetCurrentFrame(NextFrameIndex);
      Remaining := Remaining - 1;
      if Assigned(OnEndFrameReached) and (FCurrentFrame = FEndFrame) then OnEndFrameReached(Self)
      else if Assigned(OnStartFrameReached) and (FCurrentFrame = FStartFrame) then OnStartFrameReached(Self);
    end;
  end
  else
    while Remaining > 0 do
    begin
      SetCurrentFrame(NextFrameIndex);
      Remaining := Remaining - 1;
      if Assigned(OnEndFrameReached) and (FCurrentFrame = FEndFrame) then OnEndFrameReached(Self)
      else if Assigned(OnStartFrameReached) and (FCurrentFrame = FStartFrame) then OnStartFrameReached(Self);
    end;
end;
{ @end $551C58 }

procedure TXBaseActor.PrevFrame(Steps: Integer);
var Frame: Integer;
begin
  Frame := CurrentFrame - Steps;
  if Frame < StartFrame then
  begin
    Frame := EndFrame - (StartFrame - Frame);
    if Frame < StartFrame then Frame := StartFrame;
  end;
  SetCurrentFrame(Frame);
end;

{ @routine $551D8C TXBaseActor_BuildList }
procedure TXBaseActor.BuildList(var RCI: TRenderContextInfo);
var
  Frame, Following, First, Last, FollowingBlend, BlendFrame, BlendFirst, BlendLast: Integer;
  Weight: Single;
begin
  if FActorType = aarMorph then
    case FFrameInterpolation of
      afpNone:
        begin
          if ScaleFrames = 1 then
          begin
            Frame := FCurrentFrame;
          end
          else
          begin
            Frame := FCurrentFrame div ScaleFrames;
            First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
            Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
            if Frame > Last then Frame := Last
            else if Frame < First then Frame := First;
          end;
          GetMeshObjects.MorphTo(Frame);
          GetMeshObjects.BuildList(RCI);
        end;
      afpLinear:
        begin
          if ScaleFrames = 1 then
          begin
            Frame := FCurrentFrame;
            Following := NextFrameIndex;
          end
          else
          begin
            First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
            Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
            Frame := FCurrentFrame div ScaleFrames;
            if Frame > Last then Frame := Last
            else if Frame < First then Frame := First;
            Following := NextFrameIndex div ScaleFrames;
            if Following > Last then Following := Last
            else if Following < First then Following := First;
          end;
          if (Frame = Following) or RCI.IgnoreMaterials then
            GetMeshObjects.MorphTo(Frame)
          else GetMeshObjects.Lerp(Frame, Following, CurrentFrameDelta);
          GetMeshObjects.BuildList(RCI);
        end;
      afpSkin:
        begin
          if CurrentFrameBlend > -1 then
          begin
            if ScaleFrames = 1 then
            begin
              Frame := FCurrentFrame;
              BlendFrame := CurrentFrameBlend;
              BlendFirst := StartFrameBlend;
              BlendLast := EndFrameBlend;
            end
            else
            begin
              First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
              Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
              Frame := FCurrentFrame div ScaleFrames;
              if Frame > Last then Frame := Last
              else if Frame < First then Frame := First;
              BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
              BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
              BlendFrame := CurrentFrameBlend div ScaleFrames;
              if BlendFrame > BlendLast then BlendFrame := BlendLast
              else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
            end;
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1);
            TSkinnedMeshObject(GetMeshObjects.GetMeshObject(0)).BuildListBlendExt(BlendFrame, Frame, Weight, RCI);
          end
          else
          begin
            if ScaleFrames = 1 then
            begin
              Frame := FCurrentFrame;
            end
            else
            begin
              First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
              Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
              Frame := FCurrentFrame div ScaleFrames;
              if Frame > Last then Frame := Last
              else if Frame < First then Frame := First;
            end;
            TSkinnedMeshObject(GetMeshObjects.GetMeshObject(0)).BuildListExt(Frame, RCI);
          end;
        end;
      afpLSkin:
        begin
          if CurrentFrameBlend > -1 then
          begin
            if ScaleFrames = 1 then
            begin
              Frame := FCurrentFrame;
              Following := NextFrameIndex;
              BlendFrame := CurrentFrameBlend;
              FollowingBlend := NextFrameBlendIndex;
              BlendFirst := StartFrameBlend;
              BlendLast := EndFrameBlend;
            end
            else
            begin
              First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
              Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
              Frame := FCurrentFrame div ScaleFrames;
              if Frame > Last then Frame := Last
              else if Frame < First then Frame := First;
              Following := NextFrameIndex div ScaleFrames;
              if Following > Last then Following := Last
              else if Following < First then Following := First;
              BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
              BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
              BlendFrame := CurrentFrameBlend div ScaleFrames;
              if BlendFrame > BlendLast then BlendFrame := BlendLast
              else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
              FollowingBlend := NextFrameBlendIndex div ScaleFrames;
              if FollowingBlend > BlendLast then FollowingBlend := BlendLast
              else if FollowingBlend < BlendFirst then FollowingBlend := BlendFirst;
            end;
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1);
            if Frame = Following then
              TSkinnedMeshObject(GetMeshObjects.GetMeshObject(0)).BuildListBlendExt(BlendFrame, Frame, Weight, RCI)
            else TSkinnedMeshObject(GetMeshObjects.GetMeshObject(0)).BuildListLerpBlendExt(BlendFrame, FollowingBlend, Frame, Following, CurrentFrameDelta, Weight, RCI);
          end
          else
          begin
            if ScaleFrames = 1 then
            begin
              Frame := FCurrentFrame;
              Following := NextFrameIndex;
            end
            else
            begin
              First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
              Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
              Frame := FCurrentFrame div ScaleFrames;
              if Frame > Last then Frame := Last
              else if Frame < First then Frame := First;
              Following := NextFrameIndex div ScaleFrames;
              if Following > Last then Following := Last
              else if Following < First then Following := First;
            end;
            if (Frame = Following) or RCI.IgnoreMaterials then
              TSkinnedMeshObject(GetMeshObjects.GetMeshObject(0)).BuildListExt(Frame, RCI)
            else TSkinnedMeshObject(GetMeshObjects.GetMeshObject(0)).BuildListLerpExt(Frame, Following, CurrentFrameDelta, RCI);
          end;
        end;
    end
  else GetMeshObjects.BuildList(RCI);
end;
{ @end $551D8C }

{ @routine $552380 TXBaseActor_BuildListMorphTarget }
procedure TXBaseActor.BuildListMorphTarget(var RCI: TRenderContextInfo);
var Frame, First, Last: Integer;
begin
  if FActorType = aarMorph then
  begin
    if ScaleFrames = 1 then
    begin
      Frame := FCurrentFrame;
    end
    else
    begin
      First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
      Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
      Frame := FCurrentFrame div ScaleFrames;
      if Frame > Last then Frame := Last
      else if Frame < First then Frame := First;
    end;
  end
  else Frame := 0;
  GetMeshObjects.BuildListMorphTarget(RCI, Frame);
end;
{ @end $552380 }

{ @routine $5523FC TXBaseActor_PrepareMesh }
procedure TXBaseActor.PrepareMesh;
begin
  FStartFrame := 0;
  FEndFrame := FrameCount - 1;
  FCurrentFrame := 0;
  CurrentFrameBlend := -1;
  if Assigned(OnFrameChanged) then OnFrameChanged(Self);
  PrepareMaterial;
  inherited PrepareMesh;
end;
{ @end $5523FC }

{ @routine $552450 TXBaseActor_PrepareMaterial }
procedure TXBaseActor.PrepareMaterial;
begin
  FMaterialIndex := -1;
  if Assigned(OnMaterialChanged) then OnMaterialChanged(Self);
end;
{ @end $552450 }

{ @routine $552478 TXBaseActor_PrepareBuildList }
procedure TXBaseActor.PrepareBuildList(var RCI: TRenderContextInfo);
begin
end;
{ @end $552478 }

{ @routine $55247C TXBaseActor_FrameCount }
function TXBaseActor.FrameCount: Integer;
begin
  case FActorType of
    aarMorph: Result := GetMeshObjects.MorphTargetCount * ScaleFrames;
      aarTransform: Result := FRootFrame.SkeletonCount;
    aarNone: Result := 0;
  else Result := 0;
  end;
end;
{ @end $55247C }

procedure TXBaseActor.DoFastProgressFrameAnimation(const Times: TProgressTimes);
var Remainder: Single;
begin
  if (FAnimationMode <> aamNone) and (FInterval > 0) and (FStartFrame <> FEndFrame) and (FrameCount > 1) then
  begin
    CurrentFrameDelta := CurrentFrameDelta + ActiveManager.GetCurrentIntervalFactor * (Times.DeltaTime * 1000) / FInterval;
    if CurrentFrameDelta > 1 then
    begin
      Remainder := OSWGeometry.Frac(CurrentFrameDelta);
      FastNextFrame(OSWGeometry.Trunc(CurrentFrameDelta));
      CurrentFrameDelta := Remainder;
    end;
  end;
end;

{ @routine $5524C0 TXBaseActor_DoProgressFrameAnimation }
procedure TXBaseActor.DoProgressFrameAnimation(const Times: TProgressTimes);
var Remainder: Single;
begin
  if (FAnimationMode <> aamNone) and (FInterval > 0) and (FStartFrame <> FEndFrame) and (FrameCount > 1) then
  begin
    CurrentFrameDelta := CurrentFrameDelta + Times.DeltaTime * ActiveManager.GetCurrentIntervalFactor * 1000 / FInterval;
    if CurrentFrameDelta > 1 then
    begin
      Remainder := Frac(CurrentFrameDelta);
      NextFrame(OSWGeometry.Trunc(CurrentFrameDelta));
      CurrentFrameDelta := Remainder;
    end;
  end;
end;
{ @end $5524C0 }

{ @routine $552568 TXBaseActor_DoProgress }
procedure TXBaseActor.DoProgress(const Times: TProgressTimes);
begin
  DoProgressFrameAnimation(Times);
end;
{ @end $552568 }

{ @routine $552570 TXBaseActor_LoadFromStream }
procedure TXBaseActor.LoadFromStream(const FileName: AnsiString; Stream: TStream);
begin
  if FileStreamExists(FileName) then
  begin
    if Assigned(Animations) then Animations.Clear;
    inherited LoadFromStream(FileName, Stream);
  end;
end;
{ @end $552570 }

procedure TXBaseActor.SwitchToAnimation(const Name: AnsiString; Smooth: Boolean);
begin
  if Assigned(Animations) then SwitchToAnimation(Animations.FindName(Name), Smooth);
end;

procedure TXBaseActor.SwitchToAnimation(Index: Integer; Smooth: Boolean);
begin
  if Assigned(Animations) and (Index >= 0) and (Index < Animations.Count) then
    SwitchToAnimation(Animations.GetItems(Index), Smooth);
end;

procedure TXBaseActor.SwitchToAnimation(Animation: TXAnimation; Smooth: Boolean);
begin
  if Assigned(Animation) then
  begin
    if Smooth then
    begin
      FCurrentFrameBlend := FCurrentFrame;
      FStartFrameBlend := FCurrentFrame;
      FEndFrameBlend := FEndFrame;
    end;
    FStartFrame := Animation.StartFrame;
    FEndFrame := Animation.EndFrame;
    FCurrentFrame := FStartFrame;
  end;
end;

function TXBaseActor.CurrentAnimation: AnsiString;
var Animation: TXAnimation;
begin
  Result := '';
  if Assigned(Animations) then
  begin
    Animation := Animations.FindFrame(CurrentFrame);
    if Assigned(Animation) then Result := Animation.Name;
  end;
end;

{ @routine $5525A4 TXBaseActor_Synchronize }
procedure TXBaseActor.Synchronize(Source: TXBaseActor);
begin
  if Assigned(Source) then
  begin
    if Source.StartFrame < FrameCount then FStartFrame := Source.StartFrame;
    if Source.EndFrame < FrameCount then FEndFrame := Source.EndFrame;
    FActorType := Source.FActorType;
    if Source.CurrentFrame < FrameCount then FCurrentFrame := Source.CurrentFrame;
    CurrentFrameDelta := Source.CurrentFrameDelta;
    FAnimationMode := Source.AnimationMode;
    FFrameInterpolation := Source.FrameInterpolation;
    CurrentFrameBlend := Source.CurrentFrameBlend;
    StartFrameBlend := Source.StartFrameBlend;
    EndFrameBlend := Source.EndFrameBlend;
  end;
end;
{ @end $5525A4 }

{ @routine $55265C TXBaseActor_SetMaterialName }
procedure TXBaseActor.SetMaterialName(const Name: AnsiString);
begin
  if Assigned(Material.MaterialLibrary) then SetMaterialIndex(Material.MaterialLibrary.Materials.GetIndexMaterialByName(Name));
end;
{ @end $55265C }

{ @routine $552688 TXBaseActor_GetMaterialName }
function TXBaseActor.GetMaterialName: AnsiString;
begin
  Result := Material.LibMaterialName;
end;
{ @end $552688 }

{ @routine $5526A4 TXBaseActor_SetMaterialIndex }
procedure TXBaseActor.SetMaterialIndex(Value: Integer);
begin
  if (Value <> FMaterialIndex) and Assigned(Material.MaterialLibrary) then
  begin
    if Value > MaterialCount - 1 then FMaterialIndex := MaterialCount - 1
    else if Value < 0 then FMaterialIndex := 0
    else FMaterialIndex := Value;
    Material.SetCurrentLibMaterial(Material.MaterialLibrary.Materials.GetItems(FMaterialIndex));
    if Assigned(OnMaterialChanged) then OnMaterialChanged(Self);
  end;
end;
{ @end $5526A4 }

{ @routine $55272C TXBaseActor_MaterialCount }
function TXBaseActor.MaterialCount: Integer;
begin
  if Assigned(Material.MaterialLibrary) then Result := Material.MaterialLibrary.Materials.Count else Result := 0;
end;
{ @end $55272C }

procedure TXBaseActor.BuildHandleList(var RCI: TRenderContextInfo);
begin
end;

{ @routine $552B54 TXBaseActor_GetHandle }
function TXBaseActor.GetHandle(var RCI: TRenderContextInfo): Cardinal;
var
  Handles: TPersistentObjectList;
  Meshes: TMeshObjectList;
  Frame: Integer;
  First, Last: Integer;

  // @nested $552748 DoBuild
  procedure DoBuild(var Context: TRenderContextInfo); // @addr $552748 @ida "void __userpurge $name(void *Context@<eax>, void *Frame@<^0>);"
  var J: Integer;
  begin
    if TOSWListHandle(Handles[Frame]).Handle = 0 then
    begin
      TOSWListHandle(Handles[Frame]).AllocateHandle;
      if TOSWListHandle(Handles[Frame]).Handle = 0 then Exit;
    end;
    glNewList(TOSWListHandle(Handles[Frame]).Handle, $1300);
    try
      BuildList(Context);
      if Meshes.MeshMode = 0 then
        for J := 0 to Meshes.Count - 1 do
          if Meshes.GetMeshObject(J) is TMorphableMeshObject then
          begin
            TMorphableMeshObject(Meshes.GetMeshObject(J)).MorphTargets.GetMeshMorphTarget(Frame).CalculateExtents;
            TMorphableMeshObject(Meshes.GetMeshObject(J)).MorphTargets.GetMeshMorphTarget(Frame).Clear;
          end;
    finally
      glEndList;
    end;
  end;

  // @nested $552870 DoFullBuild
  procedure DoFullBuild(var Context: TRenderContextInfo); // @addr $552870 @ida "void __userpurge $name(void *Context@<eax>, void *Frame@<^0>);"
  var I, J, F, Scaled: Integer;
  begin
    if (FFrameInterpolation = afpNone) and (FActorType = aarMorph) and Assigned(Animations) and (Animations.Count > 0) then
    begin
      for I := 0 to Animations.Count - 1 do
      begin
        First := (Animations.GetItems(I).StartFrame + (ScaleFrames - 1)) div ScaleFrames;
        Last := (Animations.GetItems(I).EndFrame - (ScaleFrames - 1)) div ScaleFrames;
        for F := Animations.GetItems(I).StartFrame to Animations.GetItems(I).EndFrame do
          if F div ScaleFrames < Meshes.MorphTargetCount then
          begin
            Scaled := F div ScaleFrames;
            if Scaled > Last then Scaled := Last
            else if Scaled < First then Scaled := First;
            if not Assigned(Handles[Scaled]) then Handles[Scaled] := TOSWListHandle.Create;
            if TOSWListHandle(Handles[Scaled]).Handle = 0 then
            begin
              TOSWListHandle(Handles[Scaled]).AllocateHandle;
              if TOSWListHandle(Handles[Scaled]).Handle = 0 then Continue;
              glNewList(TOSWListHandle(Handles[Scaled]).Handle, $1300);
              Meshes.MorphTo(Scaled);
              inherited BuildList(Context);
              if Meshes.MeshMode = 0 then
                for J := 0 to Meshes.Count - 1 do
                  if Meshes.GetMeshObject(J) is TMorphableMeshObject then
                  begin
                    TMorphableMeshObject(Meshes.GetMeshObject(J)).MorphTargets.GetMeshMorphTarget(Scaled).CalculateExtents;
                    TMorphableMeshObject(Meshes.GetMeshObject(J)).MorphTargets.GetMeshMorphTarget(Scaled).Clear;
                  end;
              glEndList;
            end;
          end;
      end;
    end
    else DoBuild(Context);
  end;

begin
  if (baroCompileFrameOnRequest in FRenderOptimizeOptions) and (FActorType = aarTransform) then
  begin
    if (GetHandleList = nil) then SetHandleList(TPersistentObjectList.Create);
    Handles := GetHandleList;
    Meshes := GetMeshObjects;
    if Handles.Count = 0 then Handles.Count := 1;
    if not Assigned(Handles[0]) then Handles[0] := TOSWListHandle.Create;
    if TOSWListHandle(Handles[0]).Handle = 0 then
    begin
      TOSWListHandle(Handles[0]).AllocateHandle;
      if TOSWListHandle(Handles[0]).Handle <> 0 then
      begin
        glNewList(TOSWListHandle(Handles[0]).Handle, $1300);
        try
          BuildList(RCI);
        finally
          glEndList;
        end;
      end;
    end;
    Result := TOSWListHandle(Handles[0]).Handle;
  end
  else if baroCompileFrameOnRequest in FRenderOptimizeOptions then
  begin
    if (GetHandleList = nil) then SetHandleList(TPersistentObjectList.Create);
    Handles := GetHandleList;
    Meshes := GetMeshObjects;
    if Handles.Count < Meshes.MorphTargetCount then Handles.Count := Meshes.MorphTargetCount;
    Frame := FCurrentFrame div ScaleFrames;
    First := (FStartFrame + (ScaleFrames - 1)) div ScaleFrames;
    Last := (FEndFrame - (ScaleFrames - 1)) div ScaleFrames;
    if Frame > Last then Frame := Last
    else if Frame < First then Frame := First;
    if not Assigned(Handles[Frame]) then Handles[Frame] := TOSWListHandle.Create;
    if TOSWListHandle(Handles[Frame]).Handle = 0 then
    begin
      DoFullBuild(RCI);
      if TOSWListHandle(Handles[Frame]).Handle = 0 then DoBuild(RCI);
    end;
    Result := TOSWListHandle(Handles[Frame]).Handle;
  end
  else Result := inherited GetHandle(RCI);
end;
{ @end $552B54 }

{ @routine $552DFC TXBaseActor_DestroyHandle }
procedure TXBaseActor.DestroyHandle;
var I: Integer;
begin
  if Assigned(FFrameHandles) then
    for I := 0 to FFrameHandles.Count - 1 do
      if Assigned(FFrameHandles.Get(I)) then
      begin
        TObject(FFrameHandles.Get(I)).Destroy;
        FFrameHandles.Put(I, nil);
      end;
  inherited DestroyHandle;
end;
{ @end $552DFC }

{ @routine $552E5C TXBaseActor_SetRenderOptimizeOptions }
procedure TXBaseActor.SetRenderOptimizeOptions(const Value: TXBaseActorRenderOptimizeOptions);
begin
  if Value <> FRenderOptimizeOptions then
  begin
    FRenderOptimizeOptions := Value;
    DestroyHandle;
    StructureChanged;
  end;
end;
{ @end $552E5C }

{ @routine $552E8C TXBaseActor_InterpolatedTransformationFrameListMatrix }
function TXBaseActor.GetTransformationFrameListMatrix(Frame, NextFrame: Integer; Delta: Single): TMatrix; // @identity InterpolatedTransformationFrameListMatrix
var
  Position, Angles: TAffineVector;
  Q: TQuaternion;
  Sine, Cosine: Single;
  Axis: TMatrix;
begin
  case FRootFrame.TransformMode of
    sftRotation:
      begin
        Position := VectorLerp(FRootFrame.Positions.Get(Frame), FRootFrame.Positions.Get(NextFrame), Delta);
        Angles := VectorAngleLerp(FRootFrame.Rotations.Get(Frame), FRootFrame.Rotations.Get(NextFrame), Delta);
        if Angles[0] <> 0 then
        begin
          OSWGeometry.SinCos(Angles[0], Sine, Cosine);
          Result := CreateRotationMatrixX(Sine, Cosine);
        end
        else Result := IdentityHmgMatrix;
        if Angles[1] <> 0 then
        begin
          OSWGeometry.SinCos(Angles[1], Sine, Cosine);
          Axis := CreateRotationMatrixY(Sine, Cosine);
          Result := MatrixMultiply(Result, Axis);
        end;
        if Angles[2] <> 0 then
        begin
          OSWGeometry.SinCos(Angles[2], Sine, Cosine);
          Axis := CreateRotationMatrixZ(Sine, Cosine);
          Result := MatrixMultiply(Result, Axis);
        end;
        Result[3,0] := Position[0];
        Result[3,1] := Position[1];
        Result[3,2] := Position[2];
      end;
    sftQuaternion:
      begin
        Position := VectorLerp(FRootFrame.Positions.Get(Frame), FRootFrame.Positions.Get(NextFrame), Delta);
        Q := QuaternionSlerp(FRootFrame.Quaternions.Get(Frame), FRootFrame.Quaternions.Get(NextFrame), Delta);
        Result := QuaternionToMatrix(Q);
        Result[3,0] := Position[0];
        Result[3,1] := Position[1];
        Result[3,2] := Position[2];
        Result[3,3] := 1;
      end;
  end;
end;
{ @end $552E8C }

{ @routine $5530DC TXBaseActor_GetTransformationFrameListMatrix }
function TXBaseActor.GetTransformationFrameListMatrix(Frame: Integer): TMatrix;
begin
  Result := FRootFrame.LocalMatrixList^[Frame];
end;
{ @end $5530DC }

{ @routine $553104 TXBaseActor_GetTransformationFrameListPosition }
function TXBaseActor.GetTransformationFrameListPosition(Frame: Integer): TVector;
begin
  SetVector(Result, FRootFrame.Positions.Get(Frame), 0);
end;
{ @end $553104 }

{ @routine $553138 TXBaseActor_GetTransformationFrameListRotMat }
function TXBaseActor.GetTransformationFrameListRotMat(Frame: Integer): TMatrix;
var
  Angles: TAffineVector;
  Q: TQuaternion;
  Sine, Cosine: Single;
  M, Axis: TMatrix;
begin
  case FRootFrame.TransformMode of
    sftRotation:
      begin
        Angles := FRootFrame.Rotations.Get(Frame);
        if Angles[0] <> 0 then
        begin
          OSWGeometry.SinCos(Angles[0], Sine, Cosine);
          M := CreateRotationMatrixX(Sine, Cosine);
        end
        else M := IdentityHmgMatrix;
        if Angles[1] <> 0 then
        begin
          OSWGeometry.SinCos(Angles[1], Sine, Cosine);
          Axis := CreateRotationMatrixY(Sine, Cosine);
          M := MatrixMultiply(M, Axis);
        end;
        if Angles[2] <> 0 then
        begin
          OSWGeometry.SinCos(Angles[2], Sine, Cosine);
          Axis := CreateRotationMatrixZ(Sine, Cosine);
          M := MatrixMultiply(M, Axis);
        end;
        Result := M;
      end;
    sftQuaternion:
      begin
        Q := FRootFrame.Quaternions.Get(Frame);
        M := QuaternionToMatrix(Q);
        M[3,3] := 1;
        Result := M;
      end;
  end;
end;
{ @end $553138 }

{ @routine $5532AC TXBaseActor_GetIdentityTLFFrame }
function TXBaseActor.GetIdentityTLFFrame: Integer;
begin
  if (FRootFrame.SkeletonCount > 0) and (FIdentityTLFFrame = -1) then
  begin
    FIdentityTLFFrame := FRootFrame.SkeletonCount;
    case FRootFrame.TransformMode of
      sftRotation:
        begin
          FRootFrame.Positions.Add(NullVector);
          FRootFrame.Rotations.Add(NullVector);
        end;
      sftQuaternion:
        begin
          FRootFrame.Positions.Add(NullVector);
          FRootFrame.Quaternions.Add(IdentityQuaternion);
        end;
    end;
    FRootFrame.FlushLocalMatrixList;
  end;
  Result := FIdentityTLFFrame;
end;
{ @end $5532AC }

{ @routine $553344 TXBaseActor_LerpTransformationFrameListMatrix }
procedure TXBaseActor.LerpTransformationFrameListMatrix;
var
  A, B, M: TMatrix;
  Following, Frame, BlendFrame, NextBlend, BlendFirst, BlendLast: Integer;
  Weight: Single;
begin
  Frame := FCurrentFrame div ScaleFrames;
  Following := NextFrameIndex div ScaleFrames;
  if CurrentFrameBlend > -1 then
  begin
    BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
    BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
    BlendFrame := CurrentFrameBlend div ScaleFrames;
    NextBlend := NextFrameBlendIndex div ScaleFrames;
    Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1);
    A := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
    B := GetTransformationFrameListMatrix(BlendFrame, NextBlend, CurrentFrameDelta);
    MatrixLerp(A, B, Weight, M);
    vTransformMeshesLerpBlendCount := vTransformMeshesLerpBlendCount + 1;
  end
  else M := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
  glMultMatrixf(@M);
end;
{ @end $553344 }

{ @routine $553484 TXBaseActor_TransformationFrameListMatrix }
procedure TXBaseActor.TransformationFrameListMatrix;
var
  Frame, BlendFrame, BlendFirst, BlendLast: Integer;
  A, B: PMatrix;
  M: TMatrix;
  Weight: Single;
begin
  if CurrentFrameBlend > -1 then
  begin
    Frame := FCurrentFrame div ScaleFrames;
    BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
    BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
    BlendFrame := CurrentFrameBlend div ScaleFrames;
    Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1);
    A := @FRootFrame.LocalMatrixList^[Frame];
    B := @FRootFrame.LocalMatrixList^[BlendFrame];
    MatrixLerp(A^, B^, Weight, M);
    glMultMatrixf(@M);
    vTransformMeshesBlendCount := vTransformMeshesBlendCount + 1;
  end
  else glMultMatrixf(@FRootFrame.LocalMatrixList^[FCurrentFrame div ScaleFrames]);
end;
{ @end $553484 }

{ @routine $553610 TXBaseActor_DoRenderMesh }
procedure TXBaseActor.DoRenderMesh(var RCI: TRenderContextInfo);
var ColorMaterialWasEnabled: Boolean;

  // @nested $553588 ApplyColorMaterial
  procedure ApplyColorMaterial; // @addr $553588 @ida "void __cdecl $name(void *Frame);"
  begin
    ColorMaterialWasEnabled := stColorMaterial in RCI.States.EnabledStates;
    RCI.States.SetGLState(stColorMaterial);
    RCI.States.SetGLColorMaterial($0408, $1602);
  end;

  // @nested $5535D0 UnApplyColorMaterial
  procedure UnApplyColorMaterial; // @addr $5535D0 @ida "void __cdecl $name(void *Frame);"
  begin
    if ColorMaterialWasEnabled then RCI.States.SetGLState(stColorMaterial)
    else RCI.States.UnSetGLState(stColorMaterial);
    RCI.States.ResetGLMaterialColors;
  end;

begin
  if RCI.IgnoreMaterials then
  begin
    if FActorType = aarTransform then
    begin
      glPushMatrix;
      TransformationFrameListMatrix;
      if GetMeshObjects.MeshMode = 1 then BuildListMorphTarget(RCI)
      else glCallList(GetHandle(RCI));
      glPopMatrix;
    end
    else if (aoRenderOptimize in FOptions) and (FFrameInterpolation = afpNone) then
    begin
      if GetMeshObjects.MeshMode = 1 then BuildListMorphTarget(RCI)
      else glCallList(GetHandle(RCI));
    end
    else BuildList(RCI);
  end
  else if FActorType = aarTransform then
  begin
    glPushMatrix;
    if (FFrameInterpolation = afpNone) or (FAnimationMode = aamNone) then TransformationFrameListMatrix
    else LerpTransformationFrameListMatrix;
    if GotColors then
    begin
      ApplyColorMaterial;
      if GetMeshObjects.MeshMode = 1 then BuildListMorphTarget(RCI)
      else glCallList(GetHandle(RCI));
      UnApplyColorMaterial;
    end
    else
    begin
      if GetMeshObjects.MeshMode = 1 then BuildListMorphTarget(RCI)
      else glCallList(GetHandle(RCI));
    end;
    glPopMatrix;
  end
  else if GotColors then
  begin
    if (aoRenderOptimize in FOptions) and (FFrameInterpolation = afpNone) then
    begin
      ApplyColorMaterial;
      if GetMeshObjects.MeshMode = 1 then BuildListMorphTarget(RCI)
      else glCallList(GetHandle(RCI));
      UnApplyColorMaterial;
    end
    else BuildList(RCI);
  end
  else if (aoRenderOptimize in FOptions) and (FFrameInterpolation = afpNone) then
  begin
    if GetMeshObjects.MeshMode = 1 then BuildListMorphTarget(RCI)
    else glCallList(GetHandle(RCI));
  end
  else BuildList(RCI);
  vMeshesTriangleCount := vMeshesTriangleCount + GetMeshObjects.TriangleCount;
  Inc(vMeshesRenderCount);
end;
{ @end $553610 }

procedure TXBaseActor.DoRenderMeshMaterials(var RCI: TRenderContextInfo);
begin
  if Assigned(LightmapLibrary) then xglForbidSecondTextureUnit;
  case NormalsOrientation of
    mnoDefault: ;
    mnoInvert: RCI.States.InvertGLFrontFace;
  end;
  if not RCI.IgnoreMaterials then
  begin
    if UseMeshMaterials and Assigned(MaterialLibrary) then
    begin
      RCI.MaterialLibrary := MaterialLibrary;
      if not FMaterialCachePrepared then PrepareMaterialLibraryCache;
    end
    else RCI.MaterialLibrary := nil;
    if Assigned(LightmapLibrary) then RCI.LightmapLibrary := LightmapLibrary
    else RCI.LightmapLibrary := nil;
    if RCI.Amalgamating or (not ListHandleAllocated and not (osDirectDraw in ObjectStyle)) then
      PrepareBuildList(RCI);
    Material.Apply(RCI);
    repeat
      DoRenderMesh(RCI);
    until not Material.UnApply(RCI);
    RCI.MaterialLibrary := nil;
  end
  else DoRenderMesh(RCI);
  if NormalsOrientation <> mnoDefault then RCI.States.InvertGLFrontFace;
  if Assigned(LightmapLibrary) then xglAllowSecondTextureUnit;
end;

{ @routine $553854 TXBaseActor_DoRender }
procedure TXBaseActor.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
end;
{ @end $553854 }

{ @routine $55385C TXBaseActor_DoBaseRender }
procedure TXBaseActor.DoBaseRender(var RCI: TRenderContextInfo);
var Enabled: Boolean;
begin
  if Assigned(RCI.CurrentLibMaterial) then
  begin
    if not RCI.IgnoreMaterials then
    begin
      if GotColors then TOSWLibMaterial(RCI.CurrentLibMaterial).Material.ApplyFaceProperties(RCI);
      DoRenderMesh(RCI);
    end
    else if Tag <> 100 then
    begin
      if (TOSWLibMaterial(RCI.CurrentLibMaterial).Material.BlendingMode = bmAlphaTest50) or
         (TOSWLibMaterial(RCI.CurrentLibMaterial).Material.BlendingMode = bmAlphaTest100) then
      begin
        if ((Tag = 200) or (Tag = 300)) and (GetMeshObjects.MeshMode = 2) then
        begin
          Enabled := stTexture2D in RCI.States.EnabledStates;
          RCI.States.UnSetGLState(stTexture2D);
          DoRenderMesh(RCI);
          if Enabled then RCI.States.SetGLState(stTexture2D);
        end
        else
        begin
          RCI.IgnoreMaterials := False;
          DoRenderMesh(RCI);
          RCI.IgnoreMaterials := True;
        end;
      end
      else DoRenderMesh(RCI);
    end;
  end;
end;
{ @end $55385C }

{ @routine $55392C TXBaseActor_GetHandleList }
function TXBaseActor.GetHandleList: TPersistentObjectList;
begin
  Result := FFrameHandles;
end;
{ @end $55392C }

{ @routine $553934 TXBaseActor_SetHandleList }
procedure TXBaseActor.SetHandleList(Value: TPersistentObjectList);
begin
  FFrameHandles := Value;
end;
{ @end $553934 }

// @unit-initialization $553998
// @unit-finalization $55393C
initialization
end.
