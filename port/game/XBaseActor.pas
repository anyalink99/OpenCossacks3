unit XBaseActor;

{$I oc3.inc}

{ Port of the native unit XBaseActor (0x00551218..0x005539A0): the animation ranges of an actor
  (TXAnimation / TXAnimations, loaded from 'AAF' text files) and the animated mesh TXBaseActor (morph,
  skeleton and transformation-frame animation, frame blending, per-frame display list compilation).
  Field layouts follow the game RTTI (FieldTable, PropInfo field accessors) and the installed code; the
  32-bit offsets of the game are kept as comments. Virtual overrides of slots that the ancestor introduces
  without a known name carry the name Sub_<VA of the introducing implementation>; routines without a
  known name carry Sub_<own VA>. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWScene, OSWTexture,
  OSWVectorFileObjects;

type
  TXAnimation = class(TCollectionItem)
  public { private in the native class; read by XDScriptGameObject }
    FName: String;                               { 0C }
    FStartFrame: Integer;                        { 10 }
    FEndFrame: Integer;                          { 14 }
    FAAGroup: Integer;                           { 18 }
    procedure SetStartFrame(Value: Integer);
    procedure SetEndFrame(Value: Integer);
    procedure SetAsString(const Value: String);
    function GetAsString: String;
  protected
    function GetDisplayName: String; override;
  public
    constructor Create(Collection: TCollection); override;
    procedure Assign(Source: TPersistent); override;
  published
    property Name: String read FName write FName;
    property StartFrame: Integer read FStartFrame write SetStartFrame;
    property EndFrame: Integer read FEndFrame write SetEndFrame;
    property AAGroup: Integer read FAAGroup write FAAGroup;
    property AsString: String read GetAsString write SetAsString;
  end;

  TXAnimations = class(TCollection)
  private
    FFileName: String;                           { 18 }
  public
    constructor Create;
    { 0x0055157C: typed item access }
    function Sub_0055157C(Index: Integer): TXAnimation;
    { 0x00551590: adds an item }
    function Sub_00551590: TXAnimation;
    { 0x005515A8: the first item whose name matches (SameText), or nil }
    function Sub_005515A8(const AName: String): TXAnimation;
    { 0x005515FC: the index of that item, or -1 }
    function Sub_005515FC(const AName: String): Integer;
    { 0x00551610: reads an 'AAF' list (header, count, one AsString line per item) }
    procedure Sub_00551610(Stream: TStream);
    { 0x005516BC: loads an 'AAF' file and remembers its name }
    procedure Sub_005516BC(const AFileName: String);
  published
    property FileName: String read FFileName write FFileName;
  end;

  TXActorOption = (aoNone, aoRenderOptimize);
  TXActorOptions = set of TXActorOption;
  TXBaseActorRenderOptimizeOption = (baroCompileFrameOnRequest);
  TXBaseActorRenderOptimizeOptions = set of TXBaseActorRenderOptimizeOption;

  TXBaseActor = class(TOSWBaseMesh)
  public { private in the native class; read by XDScriptGameObject }
    FFieldDC: Pointer;                           { DC not used by this unit }
    FHandleList: TPersistentObjectList;          { E0 }
  public { XAnimation copies the frame ranges of the proxy (0x86F030) }
    FStartFrame: Integer;                        { E4 }
    FEndFrame: Integer;                          { E8 }
    FReference: TActorAnimationReference;        { EC }
    FCurrentFrame: Integer;                      { F0 }
    FCurrentFrameDelta: Single;                  { F4 }
    FFrameInterpolation: TActorFrameInterpolation; { F8 }
    FInterval: Integer;                          { FC }
    FOrignInterval: Integer;                     { 100 }
    FAnimationMode: TActorAnimationMode;         { 104 }
    FOnFrameChanged: TNotifyEvent;               { 108 }
    FOnEndFrameReached: TNotifyEvent;            { 110 }
    FOnStartFrameReached: TNotifyEvent;          { 118 }
    FAnimations: TXAnimations;                   { 120 }
    FCurrentFrameBlend: Integer;                 { 124 }
    FStartFrameBlend: Integer;                   { 128 }
    FEndFrameBlend: Integer;                     { 12C }
  public { private in the native class; read by XDScriptGameObject }
    FOptions: TXActorOptions;                    { 130 }
    FMaterialIndex: Integer;                     { 134 }
    FOnMaterialChanged: TNotifyEvent;            { 138 }
    FRenderOptimizeOptions: TXBaseActorRenderOptimizeOptions; { 140 }
    FTransformationFrameList: TSkeletonFrame;    { 144 }
    FGotColors: Boolean;                         { 148 }
    FScaleFrames: Integer;                       { 14C }
    FIdentityTLFFrame: Integer;                  { 150 }
    procedure SetCurrentFrame(Value: Integer);
    procedure SetStartFrame(Value: Integer);
    procedure SetEndFrame(Value: Integer);
    procedure SetAnimations(Value: TXAnimations);
    function IsStoredAnimations: Boolean;
    procedure SetOptions(Value: TXActorOptions);
    procedure SetMaterialName(const Value: String);
    function GetMaterialName: String;
    procedure SetMaterialIndex(Value: Integer);
    procedure SetRenderOptimizeOptions(Value: TXBaseActorRenderOptimizeOptions);
    function GetIdentityTLFFrame: Integer;
    function ScaledFrame(Frame, First, Last: Integer): Integer;
    procedure InheritedBuildList(var rci: TRenderContextInfo);
  protected
    function GetHandleList: TPersistentObjectList; virtual;                 { slot E4 }
    procedure SetHandleList(Value: TPersistentObjectList); virtual;         { slot E8 }
    { 0x00551788 (slot EC): sets the animation state to its defaults }
    procedure Sub_00551788; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;   { slot 30 }
    procedure Sub_004C99A8; override;                                       { slot 40 }
    function Sub_004C9928(var rci: TRenderContextInfo): Cardinal; override;  { slot 4C }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;          { slot 90 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); override; { slot 98 }
    procedure Sub_00509C08; override;                                       { slot B4 }
    procedure Sub_00509C6C(var rci: TRenderContextInfo); override;          { slot B8, 0x552478 (empty) }
    procedure Sub_00509468(const AFileName: String; AStream: TStream); override;  { slot D0 LoadFromStream }
    { 0x00551BA0: the next frame of the blend range }
    function Sub_00551BA0: Integer;
    { 0x00551BD8: the next frame of the play range for the animation mode }
    function Sub_00551BD8: Integer;
    { 0x00551C58: advances the animation by Steps frames }
    procedure Sub_00551C58(Steps: Integer);
    { 0x00552380: renders the mesh objects at the current (scaled) morph frame }
    procedure Sub_00552380(var rci: TRenderContextInfo);
    { 0x00552450: forgets the material index }
    procedure Sub_00552450;
    { 0x0055247C: the number of frames of the reference }
    function Sub_0055247C: Integer;
    { 0x005524C0: advances the frame delta by the elapsed time }
    procedure Sub_005524C0(const ProgressTime: TProgressTimes);
    { 0x005525A4: copies the animation state of another actor }
    procedure Sub_005525A4(ReferenceActor: TXBaseActor);
    { 0x0055272C: the number of materials of the material library }
    function Sub_0055272C: Integer;
    { 0x00552E8C: the interpolated transformation matrix between two frames }
    procedure Sub_00552E8C(Frame1, Frame2: Integer; Lerp: Single; var M: TMatrix);
    { 0x005530DC: the local matrix of a frame }
    function Sub_005530DC(Index: Integer): TMatrix;
    { 0x00553104: the position of a frame }
    function Sub_00553104(Index: Integer): TVector;
    { 0x00553138: the rotation matrix of a frame }
    function Sub_00553138(Index: Integer): TMatrix;
    { 0x00553344: multiplies the interpolated (and blended) transformation matrix }
    procedure Sub_00553344;
    { 0x00553484: multiplies the local matrix of the current (blended) frame }
    procedure Sub_00553484;
    { 0x00553610: renders the actor }
    procedure Sub_00553610(var rci: TRenderContextInfo);
    { 0x0055385C: renders the actor with the current library material }
    procedure Sub_0055385C(var rci: TRenderContextInfo);
  published
    property StartFrame: Integer read FStartFrame write SetStartFrame default 0;
    property EndFrame: Integer read FEndFrame write SetEndFrame default 0;
    property DirectStartFrame: Integer read FStartFrame write FStartFrame;
    property DirectEndFrame: Integer read FEndFrame write FEndFrame;
    property Reference: TActorAnimationReference read FReference write FReference default aarMorph;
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
    property Animations: TXAnimations read FAnimations write SetAnimations stored IsStoredAnimations;
    property AutoCentering;
    property MaterialLibrary;
    property LightmapLibrary;
    property UseMeshMaterials;
    property NormalsOrientation;
    property MaterialName: String read GetMaterialName write SetMaterialName;
    property MaterialIndex: Integer read FMaterialIndex write SetMaterialIndex;
    property OnMaterialChanged: TNotifyEvent read FOnMaterialChanged write FOnMaterialChanged;
    property RenderOptimizeOptions: TXBaseActorRenderOptimizeOptions read FRenderOptimizeOptions write SetRenderOptimizeOptions;
    property HandleList: TPersistentObjectList read GetHandleList write SetHandleList;
    property TransformationFrameList: TSkeletonFrame read FTransformationFrameList;
    property GotColors: Boolean read FGotColors write FGotColors;
    property ScaleFrames: Integer read FScaleFrames write FScaleFrames;
    property IdentityTLFFrame: Integer read GetIdentityTLFFrame;
  end;

const
  { 0x008F61F0 / 0x008F61F8: the option names (read by other units) }
  G008F61F0: array[TXActorOption] of AnsiString = ('aoNone', 'aoRenderOptimize');
  G008F61F8: array[TXBaseActorRenderOptimizeOption] of AnsiString = ('baroCompileFrameOnRequest');

var
  { 0x008F61FC: triangles rendered by actors }
  G008F61FC: Integer;
  { 0x008F6200: actors rendered }
  G008F6200: Integer;
  { 0x008F6204: blended local-matrix frames }
  G008F6204: Integer;
  { 0x008F6208: blended transformation frames }
  G008F6208: Integer;

{ 0x00553A60: reads the Boolean flag 0x008F6210 of OSWFileOSM (its setter is OSWFileOSM 0x00553A68) }
function Sub_00553A60: Boolean;

var
  { 0x008F6210: Boolean of OSWFileOSM (setter 0x553A68). PORT: move to OSWFileOSM once that unit is ported }
  G008F6210: Boolean;

implementation

uses
  D7StrFloat, StrUtils, OSWOpenGL, OSWGeometry, OSWVectorLists, OSWContext, OSWState, OSWApplicationFileIO,
  OSWUtils, XDateTimeManager, OSWFileOSM;

const
  cNullAffineVector: TAffineVector = (0, 0, 0);                  { 0x008F4A98 }
  cIdentityQuaternion: TQuaternion = (ImagPart: (0, 0, 0); RealPart: 1); { 0x008F4BC4 }
  cIdentityHmgMatrix: TMatrix = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)); { 0x008F4B44 }

function StateCache(var rci: TRenderContextInfo): TOSWStateCache; inline;
begin
  Result := TOSWStateCache(rci.GLStates);
end;

function ListHandleOf(List: TPersistentObjectList; Index: Integer): TOSWListHandle; inline;
begin
  Result := TOSWListHandle(List.Sub_0089DF30(Index));
end;

{ ---------------------------------- TXAnimation ---------------------------------- }

constructor TXAnimation.Create(Collection: TCollection);
begin
  FAAGroup := -1;
  inherited Create(Collection);
end;

procedure TXAnimation.Assign(Source: TPersistent);
begin
  if Source is TXAnimation then
  begin
    FName := TXAnimation(Source).FName;
    FStartFrame := TXAnimation(Source).FStartFrame;
    FEndFrame := TXAnimation(Source).FEndFrame;
    FAAGroup := TXAnimation(Source).FAAGroup;
  end
  else
    inherited Assign(Source);
end;

function TXAnimation.GetDisplayName: String;
begin
  Result := Format('%d - %s (%d) [%d - %d]', [Index, FName, FAAGroup, FStartFrame, FEndFrame]);
end;

procedure TXAnimation.SetStartFrame(Value: Integer);
begin
  if Value < 0 then
    FStartFrame := 0
  else
    FStartFrame := Value;
  if FStartFrame > FEndFrame then
    FEndFrame := FStartFrame;
end;

procedure TXAnimation.SetEndFrame(Value: Integer);
begin
  if Value < 0 then
    FEndFrame := 0
  else
    FEndFrame := Value;
  if FEndFrame < FStartFrame then
    FStartFrame := FEndFrame;
end;

procedure TXAnimation.SetAsString(const Value: String);
var
  P, Q: Integer;
begin
  { '"name",start,end[,aagroup]' }
  P := 1;
  if Value[P] = '"' then
    P := 2;
  Q := PosEx(',', Value, P);
  if Value[Q - 1] = '"' then
    FName := Copy(Value, P, Q - P - 1)
  else
    FName := Copy(Value, P, Q - P);
  P := Q + 1;
  Q := PosEx(',', Value, P);
  FStartFrame := D7StrToInt(Copy(Value, P, Q - P));
  P := Q + 1;
  Q := PosEx(',', Value, P);
  if Q = 0 then
    Q := Length(Value);
  FEndFrame := D7StrToInt(Copy(Value, P, Q - P));
  P := Q + 1;
  if P <= Length(Value) then
    FAAGroup := D7StrToIntDef(Copy(Value, P, Length(Value)), -1)
  else
    FAAGroup := -1;
end;

function TXAnimation.GetAsString: String;
begin
  Result := Format('"%s",%d,%d,%d', [FName, FStartFrame, FEndFrame, FAAGroup]);
end;

{ ---------------------------------- TXAnimations ---------------------------------- }

constructor TXAnimations.Create;
begin
  inherited Create(TXAnimation);
end;

function TXAnimations.Sub_0055157C(Index: Integer): TXAnimation;
begin
  Result := TXAnimation(inherited Items[Index]);
end;

function TXAnimations.Sub_00551590: TXAnimation;
begin
  Result := inherited Add as TXAnimation;
end;

function TXAnimations.Sub_005515A8(const AName: String): TXAnimation;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_0055157C(I).FName, AName) then
    begin
      Result := Sub_0055157C(I);
      Break;
    end;
end;

function TXAnimations.Sub_005515FC(const AName: String): Integer;
var
  A: TXAnimation;
begin
  A := Sub_005515A8(AName);
  if A <> nil then
    Result := A.Index
  else
    Result := -1;
end;

procedure TXAnimations.Sub_00551610(Stream: TStream);
var
  I: Integer;
  Line: String;
begin
  Clear;
  { the header is compared with 'AAF' and the result is not used }
  SameText(OSWUtils.Sub_0089A22C(Stream), 'AAF');
  for I := 0 to D7StrToInt(OSWUtils.Sub_0089A22C(Stream)) - 1 do
  begin
    Line := OSWUtils.Sub_0089A22C(Stream);
    Sub_00551590.AsString := Line;
  end;
end;

procedure TXAnimations.Sub_005516BC(const AFileName: String);
var
  Stream: TStream;
begin
  Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_00551610(Stream);
    FFileName := AFileName;
  finally
    Stream.Free;
  end;
end;

{ ---------------------------------- TXBaseActor ---------------------------------- }

constructor TXBaseActor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw];
  Visible := False;
  FTransformationFrameList := TSkeletonFrame.Create;
  Sub_00551788;
end;

procedure TXBaseActor.Sub_00551788;
begin
  FStartFrame := 0;
  FEndFrame := 0;
  FReference := aarNone;
  FCurrentFrame := 0;
  FCurrentFrameDelta := 0;
  FFrameInterpolation := afpNone;
  FInterval := 100;
  FOrignInterval := 100;
  FAnimationMode := aamNone;
  FOnFrameChanged := nil;
  FOnEndFrameReached := nil;
  FOnStartFrameReached := nil;
  FAnimations := nil;
  FCurrentFrameBlend := -1;
  FStartFrameBlend := -1;
  FEndFrameBlend := -1;
  FOptions := [];
  FMaterialIndex := -1;
  FOnMaterialChanged := nil;
  FRenderOptimizeOptions := [];
  UseMeshMaterials := False;
  FTransformationFrameList.TransformMode := TSkeletonFrameTransform(1);
  FGotColors := False;
  FScaleFrames := 1;
  FIdentityTLFFrame := -1;
end;

destructor TXBaseActor.Destroy;
begin
  Sub_004C99A8;
  FHandleList.Free;
  FTransformationFrameList.Destroy;
  inherited Destroy;
end;

procedure TXBaseActor.Assign(Source: TPersistent);
var
  Src: TXBaseActor;
begin
  inherited Assign(Source);
  if Source is TXBaseActor then
  begin
    Src := TXBaseActor(Source);
    FAnimations := Src.FAnimations;
    FAnimationMode := Src.FAnimationMode;
    FOptions := Src.FOptions;
    FOnFrameChanged := Src.FOnFrameChanged;
    FOnEndFrameReached := Src.FOnEndFrameReached;
    FOnStartFrameReached := Src.FOnStartFrameReached;
    Material.MaterialLibrary := Src.Material.MaterialLibrary;
    MaterialLibrary := Src.MaterialLibrary;
    FOnMaterialChanged := Src.FOnMaterialChanged;
    FRenderOptimizeOptions := Src.FRenderOptimizeOptions;
    FTransformationFrameList := Src.FTransformationFrameList;
    FGotColors := Src.FGotColors;
    FScaleFrames := Src.FScaleFrames;
    FIdentityTLFFrame := Src.FIdentityTLFFrame;
    Sub_005525A4(Src);
  end;
end;

procedure TXBaseActor.SetCurrentFrame(Value: Integer);
begin
  if Value <> FCurrentFrame then
  begin
    if (Value > Sub_0055247C - 1) and (Sub_0055247C > 0) then
      FCurrentFrame := Sub_0055247C - 1
    else if Value < 0 then
      FCurrentFrame := 0
    else
      FCurrentFrame := Value;
    FCurrentFrameDelta := 0;
    case FAnimationMode of
      aamPlayOnce:
        if FCurrentFrame = FEndFrame then
          FAnimationMode := aamNone;
      aamBounceForward:
        if FCurrentFrame = FEndFrame then
          FAnimationMode := aamBounceBackward;
      aamBounceBackward:
        if FCurrentFrame = FStartFrame then
          FAnimationMode := aamBounceForward;
    end;
    if Assigned(FOnFrameChanged) then
      FOnFrameChanged(Self);
  end;
end;

procedure TXBaseActor.SetStartFrame(Value: Integer);
begin
  if (Value >= 0) and (Value < Sub_0055247C) and (Value <> FStartFrame) then
    FStartFrame := Value;
  if FStartFrame > FEndFrame then
    FEndFrame := FStartFrame;
  if FStartFrame > FCurrentFrame then
    SetCurrentFrame(FStartFrame);
end;

procedure TXBaseActor.SetEndFrame(Value: Integer);
begin
  if (Value >= 0) and (Value < Sub_0055247C) and (Value <> FEndFrame) then
    FEndFrame := Value;
  if FEndFrame < FCurrentFrame then
    SetCurrentFrame(FEndFrame);
end;

procedure TXBaseActor.SetAnimations(Value: TXAnimations);
begin
  FAnimations := Value;
  FCurrentFrameBlend := -1;
end;

function TXBaseActor.IsStoredAnimations: Boolean;
begin
  if FAnimations <> nil then
    Result := FAnimations.Count > 0
  else
    Result := False;
end;

procedure TXBaseActor.SetOptions(Value: TXActorOptions);
begin
  if Value <> FOptions then
  begin
    FOptions := Value;
    Sub_004CB85C;
  end;
end;

function TXBaseActor.Sub_00551BA0: Integer;
begin
  if Ord(FAnimationMode) < Ord(aamBounceBackward) then
  begin
    Result := FCurrentFrameBlend + 1;
    if Result > FEndFrameBlend then
      Result := FEndFrameBlend;
  end
  else
  begin
    Result := FCurrentFrameBlend - 1;
    if Result < FStartFrameBlend then
      Result := FStartFrameBlend;
  end;
end;

function TXBaseActor.Sub_00551BD8: Integer;
var
  Delta: Integer;
begin
  case FAnimationMode of
    aamNone, aamPlayOnce:
      begin
        Result := FCurrentFrame + 1;
        if Result > FEndFrame then
          Result := FEndFrame;
      end;
    aamLoop, aamBounceForward:
      begin
        Result := FCurrentFrame + 1;
        if Result > FEndFrame then
        begin
          Result := Result - FEndFrame - 1 + FStartFrame;
          if FEndFrame < Result then
            Result := FEndFrame;
        end;
      end;
    aamBounceBackward, aamLoopBackward:
      begin
        Result := FCurrentFrame - 1;
        if Result < FStartFrame then
        begin
          Delta := FStartFrame - Result - 1;
          Result := FEndFrame - Delta;
          if FStartFrame > Result then
            Result := FStartFrame;
        end;
      end;
  else
    Result := FCurrentFrame;
  end;
end;

procedure TXBaseActor.Sub_00551C58(Steps: Integer);
var
  N: Integer;
begin
  N := Steps;
  if FCurrentFrameBlend > -1 then
  begin
    if Ord(FAnimationMode) < Ord(aamBounceBackward) then
    begin
      Inc(FCurrentFrameBlend, N);
      if FCurrentFrameBlend > FEndFrameBlend then
        FCurrentFrameBlend := -1;
    end
    else
    begin
      Dec(FCurrentFrameBlend, N);
      if FCurrentFrameBlend < FStartFrameBlend then
        FCurrentFrameBlend := -1;
    end;
  end;
  while N > 0 do
  begin
    SetCurrentFrame(Sub_00551BD8);
    Dec(N);
    if Assigned(FOnEndFrameReached) and (FCurrentFrame = FEndFrame) then
      FOnEndFrameReached(Self)
    else if Assigned(FOnStartFrameReached) and (FCurrentFrame = FStartFrame) then
      FOnStartFrameReached(Self);
  end;
end;

{ The frame index of the morph / handle lists: Frame div ScaleFrames clamped to the scaled play range
  (no clamping when the frames are not scaled). }
function TXBaseActor.ScaledFrame(Frame, First, Last: Integer): Integer;
var
  S, Lo, Hi: Integer;
begin
  S := FScaleFrames;
  if S = 1 then
    Result := Frame
  else
  begin
    Lo := (S - 1 + First) div S;
    Hi := (Last - (S - 1)) div S;
    Result := Frame div S;
    if Result > Hi then
      Result := Hi
    else if Result < Lo then
      Result := Lo;
  end;
end;

procedure TXBaseActor.InheritedBuildList(var rci: TRenderContextInfo);
begin
  inherited Sub_004C9A0C(rci);
end;

procedure TXBaseActor.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  S, V, V2, W, E, Lo2, Hi2: Integer;
  T: Single;
begin
  if FReference <> aarMorph then
  begin
    Sub_00509C98.Sub_004FADDC(rci);
    Exit;
  end;
  case FFrameInterpolation of
    afpNone:
      begin
        V := ScaledFrame(FCurrentFrame, FStartFrame, FEndFrame);
        Sub_00509C98.Sub_004FB024(V);
        Sub_00509C98.Sub_004FADDC(rci);
      end;
    afpLinear:
      begin
        V := ScaledFrame(FCurrentFrame, FStartFrame, FEndFrame);
        V2 := ScaledFrame(Sub_00551BD8, FStartFrame, FEndFrame);
        if (V2 = V) or rci.ignoreMaterials then
          Sub_00509C98.Sub_004FB024(V)
        else
          Sub_00509C98.Sub_004FB068(V, V2, FCurrentFrameDelta);
        Sub_00509C98.Sub_004FADDC(rci);
      end;
    afpSkin:
      if FCurrentFrameBlend > -1 then
      begin
        S := FScaleFrames;
        V := ScaledFrame(FCurrentFrame, FStartFrame, FEndFrame);
        Lo2 := (S - 1 + FStartFrameBlend) div S;
        Hi2 := (FEndFrameBlend - (S - 1)) div S;
        W := ScaledFrame(FCurrentFrameBlend, FStartFrameBlend, FEndFrameBlend);
        T := OSWGeometry.Sub_004A6E64((Hi2 - (W + FCurrentFrameDelta)) / (Hi2 - Lo2), 0, 1);
        TSkinnedMeshObject(Sub_00509C98.Sub_004FB2F0(0)).Sub_004FC21C(W, V, T, rci);
      end
      else
      begin
        V := ScaledFrame(FCurrentFrame, FStartFrame, FEndFrame);
        TSkinnedMeshObject(Sub_00509C98.Sub_004FB2F0(0)).Sub_004FC164(V, rci);
      end;
    afpLSkin:
      if FCurrentFrameBlend > -1 then
      begin
        S := FScaleFrames;
        V := ScaledFrame(FCurrentFrame, FStartFrame, FEndFrame);
        V2 := ScaledFrame(Sub_00551BD8, FStartFrame, FEndFrame);
        Lo2 := (S - 1 + FStartFrameBlend) div S;
        Hi2 := (FEndFrameBlend - (S - 1)) div S;
        W := ScaledFrame(FCurrentFrameBlend, FStartFrameBlend, FEndFrameBlend);
        E := ScaledFrame(Sub_00551BA0, FStartFrameBlend, FEndFrameBlend);
        T := OSWGeometry.Sub_004A6E64((Hi2 - (W + FCurrentFrameDelta)) / (Hi2 - Lo2), 0, 1);
        if V2 = V then
          TSkinnedMeshObject(Sub_00509C98.Sub_004FB2F0(0)).Sub_004FC21C(W, V, T, rci)
        else
          TSkinnedMeshObject(Sub_00509C98.Sub_004FB2F0(0)).Sub_004FC2E4(W, E, V, V2, FCurrentFrameDelta, T, rci);
      end
      else
      begin
        V := ScaledFrame(FCurrentFrame, FStartFrame, FEndFrame);
        V2 := ScaledFrame(Sub_00551BD8, FStartFrame, FEndFrame);
        if (V2 = V) or rci.ignoreMaterials then
          TSkinnedMeshObject(Sub_00509C98.Sub_004FB2F0(0)).Sub_004FC164(V, rci)
        else
          TSkinnedMeshObject(Sub_00509C98.Sub_004FB2F0(0)).Sub_004FC1B4(V, V2, FCurrentFrameDelta, rci);
      end;
  end;
end;

procedure TXBaseActor.Sub_00552380(var rci: TRenderContextInfo);
var
  V: Integer;
begin
  if FReference = aarMorph then
    V := ScaledFrame(FCurrentFrame, FStartFrame, FEndFrame)
  else
    V := 0;
  Sub_00509C98.Sub_004FAE10(rci, V);
end;

procedure TXBaseActor.Sub_00509C08;
begin
  FStartFrame := 0;
  FEndFrame := Sub_0055247C - 1;
  FCurrentFrame := 0;
  FCurrentFrameBlend := -1;
  if Assigned(FOnFrameChanged) then
    FOnFrameChanged(Self);
  Sub_00552450;
  inherited Sub_00509C08;
end;

procedure TXBaseActor.Sub_00552450;
begin
  FMaterialIndex := -1;
  if Assigned(FOnMaterialChanged) then
    FOnMaterialChanged(Self);
end;

{ 0x552478: ret (does not call the inherited PrepareBuildList) }
procedure TXBaseActor.Sub_00509C6C(var rci: TRenderContextInfo);
begin
end;

function TXBaseActor.Sub_0055247C: Integer;
begin
  case FReference of
    aarMorph:
      Result := Sub_00509C98.Sub_004FB0C0 * FScaleFrames;
    aarSkeleton, aarNone:
      Result := 0;
    aarTransform:
      Result := FTransformationFrameList.Sub_004F8010;
  else
    Result := 0;
  end;
end;

procedure TXBaseActor.Sub_005524C0(const ProgressTime: TProgressTimes);
var
  Rest: Single;
begin
  if (FAnimationMode <> aamNone) and (FInterval > 0) and (FStartFrame <> FEndFrame)
    and (Sub_0055247C > 1) then
  begin
    FCurrentFrameDelta := FCurrentFrameDelta
      + XDateTimeManager.Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime * 1000 / FInterval;
    if FCurrentFrameDelta > 1 then
    begin
      Rest := Frac(FCurrentFrameDelta);
      Sub_00551C58(Trunc(FCurrentFrameDelta));
      FCurrentFrameDelta := Rest;
    end;
  end;
end;

procedure TXBaseActor.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  Sub_005524C0(ProgressTime);
end;

procedure TXBaseActor.Sub_00509468(const AFileName: String; AStream: TStream);
begin
  if OSWApplicationFileIO.Sub_004C3618(AFileName) then
  begin
    if FAnimations <> nil then
      FAnimations.Clear;
    inherited Sub_00509468(AFileName, AStream);
  end;
end;

procedure TXBaseActor.Sub_005525A4(ReferenceActor: TXBaseActor);
begin
  if ReferenceActor <> nil then
  begin
    if ReferenceActor.FStartFrame < Sub_0055247C then
      FStartFrame := ReferenceActor.FStartFrame;
    if ReferenceActor.FEndFrame < Sub_0055247C then
      FEndFrame := ReferenceActor.FEndFrame;
    FReference := ReferenceActor.FReference;
    if ReferenceActor.FCurrentFrame < Sub_0055247C then
      FCurrentFrame := ReferenceActor.FCurrentFrame;
    FCurrentFrameDelta := ReferenceActor.FCurrentFrameDelta;
    FAnimationMode := ReferenceActor.FAnimationMode;
    FFrameInterpolation := ReferenceActor.FFrameInterpolation;
    FCurrentFrameBlend := ReferenceActor.FCurrentFrameBlend;
    FStartFrameBlend := ReferenceActor.FStartFrameBlend;
    FEndFrameBlend := ReferenceActor.FEndFrameBlend;
  end;
end;

procedure TXBaseActor.SetMaterialName(const Value: String);
var
  Lib: TOSWMaterialLibrary;
begin
  Lib := Material.MaterialLibrary;
  if Lib <> nil then
    SetMaterialIndex(Lib.Materials.Sub_004F0DB4(Value));
end;

function TXBaseActor.GetMaterialName: String;
begin
  Result := Material.LibMaterialName;
end;

procedure TXBaseActor.SetMaterialIndex(Value: Integer);
var
  M: TOSWMaterial;
begin
  if (Value <> FMaterialIndex) and (Material.MaterialLibrary <> nil) then
  begin
    if Value > Sub_0055272C - 1 then
      FMaterialIndex := Sub_0055272C - 1
    else if Value < 0 then
      FMaterialIndex := 0
    else
      FMaterialIndex := Value;
    M := Material;
    M.LibMaterial := M.MaterialLibrary.Materials.Sub_004F0BE4(FMaterialIndex);
    if Assigned(FOnMaterialChanged) then
      FOnMaterialChanged(Self);
  end;
end;

function TXBaseActor.Sub_0055272C: Integer;
var
  Lib: TOSWMaterialLibrary;
begin
  Lib := Material.MaterialLibrary;
  if Lib <> nil then
    Result := Lib.Materials.Count
  else
    Result := 0;
end;

function TXBaseActor.Sub_004C9928(var rci: TRenderContextInfo): Cardinal;
var
  HL: TPersistentObjectList;
  Frame: Integer;
  MO: TMeshObjectList;
  FirstFrame, LastFrame: Integer;

  procedure UpdateMorphTargets(FrameIndex: Integer);
  var
    I: Integer;
  begin
    if MO.Field20 = 0 then
      for I := 0 to MO.Count - 1 do
        if MO.Sub_004FB2F0(I) is TMorphableMeshObject then
        begin
          TMorphableMeshObject(MO.Sub_004FB2F0(I)).MorphTargets.Sub_004FB73C(FrameIndex).Sub_004F74E0;
          TMorphableMeshObject(MO.Sub_004FB2F0(I)).MorphTargets.Sub_004FB73C(FrameIndex).Sub_004F74BC;
        end;
  end;

  { 0x00552748: compiles the display list of the current frame }
  procedure Sub_00552748(var rci: TRenderContextInfo);
  begin
    if ListHandleOf(HL, Frame).Handle = 0 then
    begin
      ListHandleOf(HL, Frame).AllocateHandle;
      if ListHandleOf(HL, Frame).Handle = 0 then
        Exit;
    end;
    glNewList(ListHandleOf(HL, Frame).Handle, GL_COMPILE);
    try
      Sub_004C9A0C(rci);
      UpdateMorphTargets(Frame);
    finally
      glEndList;
    end;
  end;

  { 0x00552870: compiles the display lists of every frame of every animation range (morph animation
    without interpolation) }
  procedure Sub_00552870(var rci: TRenderContextInfo);
  var
    I, K, F: Integer;
  begin
    if (FFrameInterpolation = afpNone) and (FReference = aarMorph) and (FAnimations <> nil)
      and (FAnimations.Count > 0) then
    begin
      for I := 0 to FAnimations.Count - 1 do
      begin
        FirstFrame := (FAnimations.Sub_0055157C(I).StartFrame + (FScaleFrames - 1)) div FScaleFrames;
        LastFrame := (FAnimations.Sub_0055157C(I).EndFrame - (FScaleFrames - 1)) div FScaleFrames;
        for K := FAnimations.Sub_0055157C(I).StartFrame to FAnimations.Sub_0055157C(I).EndFrame do
          if MO.Sub_004FB0C0 > K div FScaleFrames then
          begin
            F := K div FScaleFrames;
            if F > LastFrame then
              F := LastFrame
            else if F < FirstFrame then
              F := FirstFrame;
            if ListHandleOf(HL, F) = nil then
              HL.Sub_0089E030(F, TOSWListHandle.Create);
            if ListHandleOf(HL, F).Handle = 0 then
            begin
              ListHandleOf(HL, F).AllocateHandle;
              if ListHandleOf(HL, F).Handle <> 0 then
              begin
                glNewList(ListHandleOf(HL, F).Handle, GL_COMPILE);
                MO.Sub_004FB024(F);
                InheritedBuildList(rci);
                UpdateMorphTargets(F);
                glEndList;
              end;
            end;
          end;
      end;
    end
    else
      Sub_00552748(rci);
  end;

begin
  if (baroCompileFrameOnRequest in FRenderOptimizeOptions) and (FReference = aarTransform) then
  begin
    if GetHandleList = nil then
      SetHandleList(TPersistentObjectList.Create);
    HL := GetHandleList;
    MO := Sub_00509C98;
    if HL.Count = 0 then
      HL.Sub_0089E0F0(1);
    if ListHandleOf(HL, 0) = nil then
      HL.Sub_0089E030(0, TOSWListHandle.Create);
    if ListHandleOf(HL, 0).Handle = 0 then
    begin
      ListHandleOf(HL, 0).AllocateHandle;
      if ListHandleOf(HL, 0).Handle <> 0 then
      begin
        glNewList(ListHandleOf(HL, 0).Handle, GL_COMPILE);
        try
          Sub_004C9A0C(rci);
        finally
          glEndList;
        end;
      end;
    end;
    Result := ListHandleOf(HL, 0).Handle;
  end
  else if baroCompileFrameOnRequest in FRenderOptimizeOptions then
  begin
    if GetHandleList = nil then
      SetHandleList(TPersistentObjectList.Create);
    HL := GetHandleList;
    MO := Sub_00509C98;
    if MO.Sub_004FB0C0 > HL.Count then
      HL.Sub_0089E0F0(MO.Sub_004FB0C0);
    Frame := FCurrentFrame div FScaleFrames;
    FirstFrame := (FStartFrame + (FScaleFrames - 1)) div FScaleFrames;
    LastFrame := (FEndFrame - (FScaleFrames - 1)) div FScaleFrames;
    if Frame > LastFrame then
      Frame := LastFrame
    else if Frame < FirstFrame then
      Frame := FirstFrame;
    if ListHandleOf(HL, Frame) = nil then
      HL.Sub_0089E030(Frame, TOSWListHandle.Create);
    if ListHandleOf(HL, Frame).Handle = 0 then
    begin
      Sub_00552870(rci);
      if ListHandleOf(HL, Frame).Handle = 0 then
        Sub_00552748(rci);
    end;
    Result := ListHandleOf(HL, Frame).Handle;
  end
  else
    Result := inherited Sub_004C9928(rci);
end;

procedure TXBaseActor.Sub_004C99A8;
var
  I: Integer;
begin
  if FHandleList <> nil then
    for I := 0 to FHandleList.Count - 1 do
      if FHandleList.Sub_0089DF30(I) <> nil then
      begin
        FHandleList.Sub_0089DF30(I).Destroy;
        FHandleList.Sub_0089E030(I, nil);
      end;
  inherited Sub_004C99A8;
end;

procedure TXBaseActor.SetRenderOptimizeOptions(Value: TXBaseActorRenderOptimizeOptions);
begin
  if Value <> FRenderOptimizeOptions then
  begin
    FRenderOptimizeOptions := Value;
    Sub_004C99A8;
    Sub_004CB85C;
  end;
end;

procedure TXBaseActor.Sub_00552E8C(Frame1, Frame2: Integer; Lerp: Single; var M: TMatrix);
var
  V, R: TAffineVector;
  S, C: Single;
  Rot, Tmp: TMatrix;
  Q: TQuaternion;
begin
  case Ord(FTransformationFrameList.TransformMode) of
    0:
      begin
        V := OSWGeometry.Sub_004A2C00(FTransformationFrameList.Position.Sub_004A9D98(Frame1),
          FTransformationFrameList.Position.Sub_004A9D98(Frame2), Lerp);
        R := OSWGeometry.Sub_004A2E78(FTransformationFrameList.Rotation.Sub_004A9D98(Frame1),
          FTransformationFrameList.Rotation.Sub_004A9D98(Frame2), Lerp);
        if R[0] <> 0 then
        begin
          OSWGeometry.Sub_004A6634(R[0], S, C);
          M := OSWGeometry.Sub_004A3E68(S, C);
        end
        else
          M := cIdentityHmgMatrix;
        if R[1] <> 0 then
        begin
          OSWGeometry.Sub_004A6634(R[1], S, C);
          Rot := OSWGeometry.Sub_004A3EAC(S, C);
          Tmp := OSWGeometry.Sub_004A405C(M, Rot);
          M := Tmp;
        end;
        if R[2] <> 0 then
        begin
          OSWGeometry.Sub_004A6634(R[2], S, C);
          Rot := OSWGeometry.Sub_004A3EF0(S, C);
          Tmp := OSWGeometry.Sub_004A405C(M, Rot);
          M := Tmp;
        end;
        M[3][0] := V[0];
        M[3][1] := V[1];
        M[3][2] := V[2];
      end;
    1:
      begin
        V := OSWGeometry.Sub_004A2C00(FTransformationFrameList.Position.Sub_004A9D98(Frame1),
          FTransformationFrameList.Position.Sub_004A9D98(Frame2), Lerp);
        Q := OSWGeometry.Sub_004A6FA4(FTransformationFrameList.Quaternion.Sub_004AA9D0(Frame1),
          FTransformationFrameList.Quaternion.Sub_004AA9D0(Frame2), Lerp);
        M := OSWGeometry.Sub_004A5F08(Q);
        M[3][0] := V[0];
        M[3][1] := V[1];
        M[3][2] := V[2];
        M[3][3] := 1;
      end;
  end;
end;

function TXBaseActor.Sub_005530DC(Index: Integer): TMatrix;
begin
  Result := FTransformationFrameList.Sub_004F7CC8^[Index];
end;

function TXBaseActor.Sub_00553104(Index: Integer): TVector;
var
  V: TAffineVector;
begin
  V := FTransformationFrameList.Position.Sub_004A9D98(Index);
  Result[0] := V[0];
  Result[1] := V[1];
  Result[2] := V[2];
  Result[3] := 0;
end;

function TXBaseActor.Sub_00553138(Index: Integer): TMatrix;
var
  R: TAffineVector;
  S, C: Single;
  M, Rot: TMatrix;
  Q: TQuaternion;
begin
  case Ord(FTransformationFrameList.TransformMode) of
    0:
      begin
        R := FTransformationFrameList.Rotation.Sub_004A9D98(Index);
        if R[0] <> 0 then
        begin
          OSWGeometry.Sub_004A6634(R[0], S, C);
          M := OSWGeometry.Sub_004A3E68(S, C);
        end
        else
          M := cIdentityHmgMatrix;
        if R[1] <> 0 then
        begin
          OSWGeometry.Sub_004A6634(R[1], S, C);
          Rot := OSWGeometry.Sub_004A3EAC(S, C);
          M := OSWGeometry.Sub_004A405C(M, Rot);
        end;
        if R[2] <> 0 then
        begin
          OSWGeometry.Sub_004A6634(R[2], S, C);
          Rot := OSWGeometry.Sub_004A3EF0(S, C);
          M := OSWGeometry.Sub_004A405C(M, Rot);
        end;
        Result := M;
      end;
    1:
      begin
        Q := FTransformationFrameList.Quaternion.Sub_004AA9D0(Index);
        M := OSWGeometry.Sub_004A5F08(Q);
        M[3][3] := 1;
        Result := M;
      end;
  end;
end;

function TXBaseActor.GetIdentityTLFFrame: Integer;
begin
  if (FTransformationFrameList.Sub_004F8010 > 0) and (FIdentityTLFFrame = -1) then
  begin
    FIdentityTLFFrame := FTransformationFrameList.Sub_004F8010;
    case Ord(FTransformationFrameList.TransformMode) of
      0:
        begin
          FTransformationFrameList.Position.Sub_004A9C10(cNullAffineVector);
          FTransformationFrameList.Rotation.Sub_004A9C10(cNullAffineVector);
        end;
      1:
        begin
          FTransformationFrameList.Position.Sub_004A9C10(cNullAffineVector);
          FTransformationFrameList.Quaternion.Sub_004AA958(cIdentityQuaternion);
        end;
    end;
    FTransformationFrameList.Sub_004F7FD4;
  end;
  Result := FIdentityTLFFrame;
end;

procedure TXBaseActor.Sub_00553344;
var
  X, Y, S, Lo, Hi, W, E: Integer;
  T: Single;
  M1, M2, M3: TMatrix;
begin
  X := FCurrentFrame div FScaleFrames;
  Y := Sub_00551BD8 div FScaleFrames;
  if FCurrentFrameBlend > -1 then
  begin
    S := FScaleFrames;
    Lo := (S - 1 + FStartFrameBlend) div S;
    Hi := (FEndFrameBlend - (S - 1)) div S;
    W := FCurrentFrameBlend div S;
    E := Sub_00551BA0 div FScaleFrames;
    T := OSWGeometry.Sub_004A6E64((Hi - (W + FCurrentFrameDelta)) / (Hi - Lo), 0, 1);
    Sub_00552E8C(X, Y, FCurrentFrameDelta, M1);
    Sub_00552E8C(W, E, FCurrentFrameDelta, M2);
    M3 := OSWGeometry.Sub_004A2C34(M1, M2, T);
    Inc(G008F6208);
  end
  else
    Sub_00552E8C(X, Y, FCurrentFrameDelta, M3);
  glMultMatrixf(@M3);
end;

procedure TXBaseActor.Sub_00553484;
var
  A, Lo, Hi, K: Integer;
  T: Single;
  M: TMatrix;
begin
  if FCurrentFrameBlend > -1 then
  begin
    A := FCurrentFrame div FScaleFrames;
    Lo := (FScaleFrames - 1 + FStartFrameBlend) div FScaleFrames;
    Hi := (FEndFrameBlend - (FScaleFrames - 1)) div FScaleFrames;
    K := FCurrentFrameBlend div FScaleFrames;
    T := OSWGeometry.Sub_004A6E64((Hi - (K + FCurrentFrameDelta)) / (Hi - Lo), 0, 1);
    M := OSWGeometry.Sub_004A2C34(FTransformationFrameList.Sub_004F7CC8^[A],
      FTransformationFrameList.Sub_004F7CC8^[K], T);
    glMultMatrixf(@M);
    Inc(G008F6204);
  end
  else
    glMultMatrixf(@FTransformationFrameList.Sub_004F7CC8^[FCurrentFrame div FScaleFrames]);
end;

procedure TXBaseActor.Sub_00553610(var rci: TRenderContextInfo);
var
  ColorMaterialWasEnabled: Boolean;

  { 0x00553588: colours through glColorMaterial }
  procedure Sub_00553588;
  begin
    ColorMaterialWasEnabled := StateCache(rci).Sub_StateEnabled(stColorMaterial);
    StateCache(rci).Sub_0088F0F0(stColorMaterial);
    StateCache(rci).Sub_0088FC8C(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
  end;

  { 0x005535D0: restores the colour material state }
  procedure Sub_005535D0;
  begin
    if ColorMaterialWasEnabled then
      StateCache(rci).Sub_0088F0F0(stColorMaterial)
    else
      StateCache(rci).Sub_0088F148(stColorMaterial);
    StateCache(rci).Sub_0088F7BC;
  end;

  procedure RenderCompiled;
  begin
    if Sub_00509C98.Field20 = 1 then
      Sub_00552380(rci)
    else
      glCallList(Sub_004C9928(rci));
  end;

begin
  if rci.ignoreMaterials then
  begin
    if FReference = aarTransform then
    begin
      glPushMatrix;
      Sub_00553484;
      RenderCompiled;
      glPopMatrix;
    end
    else if (aoRenderOptimize in FOptions) and (FFrameInterpolation = afpNone) then
      RenderCompiled
    else
      Sub_004C9A0C(rci);
  end
  else if FReference = aarTransform then
  begin
    glPushMatrix;
    if (FFrameInterpolation = afpNone) or (FAnimationMode = aamNone) then
      Sub_00553484
    else
      Sub_00553344;
    if FGotColors then
    begin
      Sub_00553588;
      RenderCompiled;
      Sub_005535D0;
    end
    else
      RenderCompiled;
    glPopMatrix;
  end
  else if FGotColors then
  begin
    if (aoRenderOptimize in FOptions) and (FFrameInterpolation = afpNone) then
    begin
      Sub_00553588;
      RenderCompiled;
      Sub_005535D0;
    end
    else
      Sub_004C9A0C(rci);
  end
  else if (aoRenderOptimize in FOptions) and (FFrameInterpolation = afpNone) then
    RenderCompiled
  else
    Sub_004C9A0C(rci);
  Inc(G008F61FC, Sub_00509C98.Sub_004FB530);
  Inc(G008F6200);
end;

procedure TXBaseActor.Sub_004CBF58(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean);
begin
  { the actor renders through Sub_0055385C only }
end;

procedure TXBaseActor.Sub_0055385C(var rci: TRenderContextInfo);
var
  TextureWasEnabled: Boolean;
begin
  if rci.currentLibMaterial <> nil then
    if not rci.ignoreMaterials then
    begin
      if FGotColors then
        rci.currentLibMaterial.Material.Sub_004EF468(rci);
      Sub_00553610(rci);
    end
    else if Tag <> 100 then
    begin
      if Ord(rci.currentLibMaterial.Material.BlendingMode) in [3, 4] then
      begin
        if ((Tag = 200) or (Tag = 300)) and (Sub_00509C98.Field20 = 2) then
        begin
          TextureWasEnabled := StateCache(rci).Sub_StateEnabled(stTexture2D);
          StateCache(rci).Sub_0088F148(stTexture2D);
          Sub_00553610(rci);
          if TextureWasEnabled then
            StateCache(rci).Sub_0088F0F0(stTexture2D);
        end
        else
        begin
          rci.ignoreMaterials := False;
          Sub_00553610(rci);
          rci.ignoreMaterials := True;
        end;
      end
      else
        Sub_00553610(rci);
    end;
end;

function TXBaseActor.GetHandleList: TPersistentObjectList;
begin
  Result := FHandleList;
end;

procedure TXBaseActor.SetHandleList(Value: TPersistentObjectList);
begin
  FHandleList := Value;
end;

function Sub_00553A60: Boolean;
begin
  Result := G008F6210;
end;

{ The unit initialization and finalization of the game only count the unit init counter (and finalize
  the option name strings). }

end.
