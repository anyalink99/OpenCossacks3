unit XRecordManager;

interface

uses XLan, OSWSerializer, XLanManager, XRecordPackage, Classes, OSWPersistentClasses, XLanCommands, XPlayer, XGameObject, OSWGeometry, XGroup, XStateMachine{$IFDEF FPC}{$IFNDEF LINUX}, XReplayScrubber{$ENDIF}{$ENDIF};

type
  TXRecordGameMode = (rgmEdit, rgmReplay, rgmSingle, rgmLan); // @size $01
  TXRecordMode = (rmFrameBegin, rmFrameEnd); // @size $01
  TXRecordManagerAction = (rmaCustomPackage, rmaGroupFormation, rmaGroupPosition, rmaGroupApply,
    rmaGroupApplyEx, rmaGroupGrid, rmaGroupStretchBrush, rmaGameObjectPoint, rmaSynchronization,
    rmaPlayerPackage, rmaGroupAddTrack, rmaGroupClearTrack, rmaGroupDeleteTrack); // @size $01
  TXRecordManagerObject = (rmoNone, rmoGroup, rmoGameObject, rmoPlayer, rmoGui, rmoMap); // @size $01
  TXRecordManagerCustAction = (rmcaBegin, rmcaEnd); // @size $01
  TXRecordManagerSynchAction = (rmsaNone, rmsaState, rmsaStackInt, rmsaStackFloat,
    rmsaStackString, rmsaRegisterInt, rmsaRegisterFloat, rmsaRegisterString); // @size $01

  TXRecordManager = class;
  TXRecordTickNotify = procedure(Sender: TXRecordManager; RecordedTime: Double;
    PackageIndex: Integer) of object;
  TXRecordBeforeActionNotify = procedure(Sender: TXRecordManager; Packet: TXPackage;
    Action: TXRecordManagerAction; var AllowExecute: Boolean) of object;

  TXRecordManager = class(TXLanManager) // @size $14C
  public
    procedure DoLanClientConnect(Info: TXLanClientInfoBase); override; // @addr $735E74 @slot $00
    destructor Destroy; override; // @addr $731FDC
  public
    FReplayPass: TXRecordMode; // @offset $F0
    FGameMode: TXRecordGameMode; // @offset $F1
    FWriter: TXPackageWriter; // @offset $F4
    FQueuedPackages: TPersistentObjectList; // @offset $F8
    FRecordPackages: TPersistentObjectList; // @offset $FC
    FRecordPackagesCursor: Integer; // @offset $100
    FRecordedTime: Double; // @offset $108
    FPlaybackTime: Double; // @offset $110
    FCustomWriter: TXPackageWriter; // @offset $118
    FCustomMachine: TXStateMachine; // @offset $11C
    FCustomOwner: TObject; // @offset $120
    FCustomOwnerKind: TXRecordManagerObject; // @offset $124
    FCustomReader: TXPackage; // @offset $128
    FRecordedAnimationSeed: Integer; // @offset $12C
    FRecordEnabled: Boolean; // @offset $130
    FRecordGroupEnabled: Boolean; // @offset $131
    FRecordInitializeEnabled: Boolean; // @offset $132
    FSendDataThreadEnabled: Boolean; // @offset $133
    FParserSelectRecordManager: TOSWParserStruct; // @offset $134
    FDestructionQueue: TPersistentObjectList; // @offset $138
    FOptimizedPackage: Integer; // @offset $13C
    FPackedMinimum: Single; // @offset $140
    FPackedMaximum: Single; // @offset $144
    FScriptChecksum: AnsiString; // @offset $148
    FOnTickRecorded: TXRecordTickNotify;
    FOnBeforeActionExecute: TXRecordBeforeActionNotify;
    {$IFDEF FPC}{$IFNDEF LINUX}
    FReplayPaused: Boolean;
    FReplaySpeed: Single;
    FReplayTotalTime: Double;
    FReplayScrubber: TReplayScrubber;
    FReplayLastSnapTime: Double;
    FReplayLastSnapWallTick: QWord;
    FReplayInitialSnapDone: Boolean;
    FReplayManualSnapRequested: Boolean;
    FReplayFastDynamicSnapshot: Boolean;
    FReplaySeeking: Boolean;
    FReplaySeekTarget: Double;
    FReplaySkipPackagesSave: Boolean;
    FReplayRestoringSnapshot: Boolean;
    FReplaySnapshotIntervalSec: Double;
    {$ENDIF}{$ENDIF}
    procedure DoLanClientDisconnect(Info: TXLanClientInfoBase); override; // @addr $735F44 @slot $04
    procedure DoLanError(Info: TXLanClientInfoBase); override; // @addr $7360EC @slot $08
    procedure DoLanTerminated(Tag: Integer); override; // @addr $7361B4 @slot $0C
    procedure DoLanClientInfoChanged(Info: TXLanClientInfoBase); override; // @addr $736018 @slot $10
    procedure DoOnChangeServersList; override; // @addr $736284 @slot $18
    procedure DoLanOnParserReceive(Info: TXLanClientInfoBase); override; // @addr $736350 @slot $1C
    procedure DoLanOnCommand(Event: TLanEvent); override; // @addr $73667C @slot $20
    function GetChecksum: AnsiString; override; // @addr $736748 @slot $34
    constructor Create(Project: TObject); override; // @addr $731E9C @slot $38
    procedure PublicSrvSendChecksum; override; // @addr $7367D8 @slot $3C
    procedure DoLanOnReady; override; // @addr $736424 @slot $40
    procedure DoLanOnGenerate; override; // @addr $7364E8 @slot $44
    procedure DoLanOnLoaded(Info: TXLanClientInfoBase); override; // @addr $7365B0 @slot $48
    procedure ActionRecordEndCustomPackage; // @addr $7337DC
    procedure ActionRecordEndSynch; // @addr $733B68
    procedure ActionRecordSynchRegisterFloat(const index: Integer); // @addr $733D50
    procedure ActionRecordSynchRegisterInt(const index: Integer); // @addr $733E7C
    procedure ActionRecordSynchRegisterString(const index: Integer); // @addr $733FB0
    procedure Initialize; // @addr $735BF0
    function GetRecordPackagesTotalSize: Integer; // @addr $7367A0
    function CanProgress: Boolean; // @addr $7323EC
    procedure SetGameMode(Value: TXRecordGameMode); // @addr $735B64
    procedure BeginInitialize; // @addr $735B6C
    procedure EndInitialize; // @addr $735BE0
    procedure SaveToStream(Stream: TStream); // @addr $735D44
    procedure LoadFromStream(Stream: TStream); // @addr $735C04
    procedure ActionWriteGameObject(Writer: TXPackageWriter; GameObject: TXGameObject); // @addr $734134
    procedure ActionWritePlayer(Writer: TXPackageWriter; Player: TXPlayer); // @addr $734178
    procedure ActionWriteGroup(Writer: TXPackageWriter; Group: TXGroup); // @addr $7341A4
    function ActionReadGameObject(Packet: TXPackage; var GameObject: TXGameObject): Integer; // @addr $7341E4
    function ActionReadPlayer(Packet: TXPackage; var Player: TXPlayer): Boolean; // @addr $734220
    function ActionRecordGameObjectTrackPoint(GameObject: TXGameObject): Boolean; // @addr $733230
    function ActionRecordGroupFormation(Group: TXGroup): Boolean; // @addr $733124
    function ActionRecordGroupDeleteTrack(Group: TXGroup; Index: Integer): Boolean; // @addr $732978
    function ActionRecordGroupApply(Group: TXGroup): Boolean; // @addr $732A2C
    function ActionRecordGroupApplyExt(Group: TXGroup): Boolean; // @addr $732BDC
    function ActionRecordGroupPosition(Group: TXGroup; const Target: TAffineVector): Boolean; // @addr $7324DC
    function ActionRecordGroupGrid(Group: TXGroup): Boolean; // @addr $732D8C
    function ActionRecordGroupStretchBrush(Group: TXGroup): Boolean; // @addr $732EF8
    procedure ClearRequestToDestroy; // @addr $731E90
    procedure DoRequestToDestroy; // @addr $731E84
    procedure RequestToDestroy(GameObject: TXGameObject); // @addr $731E5C
    function ActionReadGroup(Packet: TXPackage; var Group: TXGroup; var Player: TXPlayer): Boolean; // @addr $734250
    function ActionExecuteGroupApply(Packet: TXPackage): Boolean; // @addr $734450
    function ActionExecuteGroupApplyExt(Packet: TXPackage): Boolean; // @addr $734594
    function ActionExecuteGroupFormation(Packet: TXPackage): Boolean; // @addr $7346D8
    function ActionExecuteGroupGrid(Packet: TXPackage): Boolean; // @addr $734778
    function ActionExecuteGroupDeleteTrack(Packet: TXPackage): Boolean; // @addr $734BC0
    function ActionExecuteGameObjectTrackPoint(Packet: TXPackage): Boolean; // @addr $7342F0
    function ActionExecuteGroupPosition(Packet: TXPackage): Boolean; // @addr $73486C
    function ActionExecuteGroupAddTrack(Packet: TXPackage): Boolean; // @addr $734B68
    function ActionExecuteGroupClearTrack(Packet: TXPackage): Boolean; // @addr $734B94
    function ActionExecuteGroupStretchBrush(Packet: TXPackage): Boolean; // @addr $734BFC
    function ActionExecutePackageSynchPlayer(Packet: TXPackage): Boolean; // @addr $73503C
    function ActionExecuteSynchronization(Packet: TXPackage): Boolean; // @addr $7352B0
    function ActionExecuteCustomPackage(Packet: TXPackage): Boolean; // @addr $7359F0
    function ActionExecutePackage(Packet: TXPackage): Boolean; // @addr $734DF0
    procedure BeginFrame; // @addr $732040
    function ActionRecordBeginSynch(Machine: TXStateMachine): Boolean; // @addr $733828
    function ActionRecordGroupAddTrack(Group: TXGroup): Boolean; // @addr $732850
    function ActionRecordGroupClearTrack(Group: TXGroup): Boolean; // @addr $7328E4
    procedure ActionRecordSynchStackInt(const Index: Integer; ChangedOnly: Boolean); // @addr $733BB4
    procedure ActionRecordSynchStackFloat(const Index: Integer; ChangedOnly: Boolean); // @addr $733C28
    procedure ActionRecordSynchStackString(const Index: Integer; ChangedOnly: Boolean); // @addr $733CA0
    procedure ActionRecordSynchState(Index: Integer); // @addr $7340E4
    function ActionRecordExecuteStript(Machine: TXStateMachine; Index: Integer): Boolean; // @addr $732414
    function StorePackage(Packet: TXPackageWriter): Boolean; // @addr $735E30
    procedure ActionRecordSynchPlayer; // @addr $7333AC
    procedure EndFrame; // @addr $732078
    procedure DoLanFramePackage(Packet: TXPackageWriter); override; // @addr $735E68 @slot $4C
    function GetRecordPackage(Index: Integer): TXPackageWriter; // @addr $736774
    function ActionRecordBeginCustomPackage(Machine: TXStateMachine; const Index: Integer): Boolean; // @addr $733590
    {$IFDEF FPC}{$IFNDEF LINUX}
    function IsReplayActive: Boolean;
    function GetReplayCurrentTime: Double;
    function GetReplayTotalTime: Double;
    function GetReplaySnapshotCount: Integer;
    function GetReplaySnapshotMemoryMB: Single;
    function GetLastReplayStateHash: QWord;
    procedure SetReplaySpeed(NewSpeed: Single);
    procedure ToggleReplayPause;
    procedure StepReplaySpeedUp;
    procedure StepReplaySpeedDown;
    procedure EnsureReplayScrubber;
    procedure ResetReplayScrubberState;
    procedure RequestManualReplaySnapshot;
    procedure CaptureReplaySnapshotNow(Pinned: Boolean = False);
    function RestoreReplaySnapshotIndex(SnapIndex: Integer): Boolean;
    procedure RequestReplaySeek(TargetSeconds: Double);
    procedure CancelReplaySeek;
    property ReplayFastDynamicSnapshot: Boolean read FReplayFastDynamicSnapshot;
    {$ENDIF}{$ENDIF}
    property OnTickRecorded: TXRecordTickNotify read FOnTickRecorded write FOnTickRecorded;
    property OnBeforeActionExecute: TXRecordBeforeActionNotify read FOnBeforeActionExecute write FOnBeforeActionExecute;
  end;

var
  cDefOptimizedPackage: Integer = 1; // @addr $8FA514 @indirect $8FCA70
  cDefOptimizedMinFloat: Single = -512; // @addr $8FA518 @indirect $8FC53C
  cDefOptimizedMaxFloat: Single = 512; // @addr $8FA51C @indirect $8FC490

implementation

uses {$IFDEF OC3_REPLAY_AUDIT}XReplayAudit, {$ENDIF}{$IFDEF EDITOR}Controls, {$ENDIF}XTypes, XAnimation, XDScriptMisc, XProject, XMath, debug, XGameObjectsGrid, SysUtils, XGui, XDateTimeManager, XWallConstructor, XCastleCollection, OSWMisc, XSpacePartition, OSWApplicationFileIO{$IFDEF FPC}{$IFNDEF LINUX}, XPortSettings{$ENDIF}{$ENDIF};

{ @routine $731E5C TXRecordManager_RequestToDestroy }
procedure TXRecordManager.RequestToDestroy(GameObject: TXGameObject);
begin
  if FDestructionQueue.IndexOf(GameObject) = -1 then
    FDestructionQueue.Add(GameObject);
end;
{ @end $731E5C }

{ @routine $731E84 TXRecordManager_DoRequestToDestroy }
procedure TXRecordManager.DoRequestToDestroy;
begin
  FDestructionQueue.Clean;
end;
{ @end $731E84 }

{ @routine $731E90 TXRecordManager_ClearRequestToDestroy }
procedure TXRecordManager.ClearRequestToDestroy;
begin
  FDestructionQueue.Clear;
end;
{ @end $731E90 }

{ @routine $731E9C TXRecordManager_Create }
constructor TXRecordManager.Create(Project: TObject);
begin
  inherited Create(Project);
  FWriter := CreatePackage;
  FWriter.MakePackage(1200);
  FQueuedPackages := TPersistentObjectList.Create;
  FQueuedPackages.ReleaseStorageOnClear := False;
  FQueuedPackages.SetCapacity($8000);
  FQueuedPackages.GrowthDelta := 4096;
  FRecordPackages := TPersistentObjectList.Create;
  FRecordPackages.ReleaseStorageOnClear := False;
  FRecordPackages.SetCapacity($8000);
  FRecordPackages.GrowthDelta := 4096;
  FRecordedAnimationSeed := AnimationRandomKey;
  FParserSelectRecordManager := TOSWParserStruct.Create(nil);
  FRecordedTime := 0;
  FRecordInitializeEnabled := True;
  FRecordGroupEnabled := True;
  FSendDataThreadEnabled := {$IFDEF LINUX}False{$ELSE}True{$ENDIF};
  FDestructionQueue := TPersistentObjectList.Create;
  FDestructionQueue.ReleaseStorageOnClear := False;
  FOptimizedPackage := cDefOptimizedPackage;
  FPackedMinimum := cDefOptimizedMinFloat;
  FPackedMaximum := cDefOptimizedMaxFloat;
  FScriptChecksum := '';
  FOnTickRecorded := nil;
  FOnBeforeActionExecute := nil;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FReplayPaused := False;
  FReplaySpeed := 1.0;
  FReplayTotalTime := 0.0;
  FReplayScrubber := nil;
  FReplayLastSnapTime := -1e9;
  FReplayLastSnapWallTick := 0;
  FReplayInitialSnapDone := False;
  FReplayManualSnapRequested := False;
  FReplayFastDynamicSnapshot := False;
  FReplaySeeking := False;
  FReplaySeekTarget := 0.0;
  FReplaySkipPackagesSave := False;
  FReplayRestoringSnapshot := False;
  FReplaySnapshotIntervalSec := 30.0;
  {$ENDIF}{$ENDIF}
end;
{ @end $731E9C }

{ @routine $731FDC TXRecordManager_Destroy }
destructor TXRecordManager.Destroy;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  FreeAndNil(FReplayScrubber);
  {$ENDIF}{$ENDIF}
  SendDataThreadTerminate;
  FRecordPackages.CleanFree;
  FQueuedPackages.CleanFree;
  FreePackage(FWriter);
  FParserSelectRecordManager.Free;
  FDestructionQueue.Free;
  inherited Destroy;
end;
{ @end $731FDC }

{ @routine $732040 TXRecordManager_BeginFrame }
procedure TXRecordManager.BeginFrame;
begin
  {$IFDEF LINUX}
  PublicCallAction;
  {$ENDIF}
  if not TXProject(FProject).FCadencer.FProgressPaused then
    FRecordedTime := TXProject(FProject).GetDateTimeManager.GetSpeedFactor *
      TXProject(FProject).FDeltaTime + FRecordedTime;
end;
{ @end $732040 }

{ @routine $732078 TXRecordManager_EndFrame }
procedure TXRecordManager.EndFrame;
label
  NextQueued, NextRecorded;
var
  I, ObjectCount: Integer;
  Packet: TXPackage;
  {$IFNDEF EDITOR}
  Pending: TPersistentObjectList;
  {$ELSE}
  State: TXDWSState;
  OriginalDebugger: Boolean;
  {$ENDIF}
  Obj: TXGameObject;
  UseNullIndex: Boolean;
  Space: TXSpacePartition;
  Objects: TPersistentObjectList;
  Breakpoints: TXBreakpoints;
  {$IFDEF FPC}{$IFNDEF LINUX}
  PortCfg: PPortSettings;
  NowWallTick, MinRealMs: QWord;
  {$ENDIF}{$ENDIF}
begin
  FRecordedAnimationSeed := AnimationRandomKey;
  if FGameMode = rgmLan then
  begin
    if FMode in [lmOpenServer, lmCloseServer] then
    begin
      for I := 0 to FQueuedPackages.Count - 1 do
      begin
        Packet := TXPackage(FQueuedPackages.Get(I));
        ActionExecutePackage(Packet);
        FreePackage(TXPackageWriter(Packet));
      end;
      FQueuedPackages.Clear;
      ActionRecordSynchPlayer;
      if FSendDataThreadEnabled then SendFramePackageThreaded(FWriter)
      else SendFramePackage(FWriter);
      FReplayPass := rmFrameEnd;
    end
    else
    begin
      if StorePackage(FWriter) then
      begin
        if FSendDataThreadEnabled then SendFramePackageThreaded(FWriter)
        else SendFramePackage(FWriter);
        FWriter := CreatePackage;
      end;
      FWriter.MakePackage(1200);
    NextQueued:
      FReplayPass := rmFrameEnd;
      {$IFDEF EDITOR}
      if FQueuedPackages.Count > 0 then
      {$ELSE}
      Pending := FQueuedPackages;
      if Pending.Count > 0 then
      {$ENDIF}
      begin
        Packet := TXPackage({$IFDEF EDITOR}FQueuedPackages[0]{$ELSE}Pending.Get(0){$ENDIF});
        FQueuedPackages.Delete(0);
        ActionExecutePackage(Packet);
        if not StorePackage(TXPackageWriter(Packet)) then
          FreePackage(TXPackageWriter(Packet));
      end;
    end;
    if StorePackage(FWriter) then
    begin
      FWriter := CreatePackage;
      FWriter.MakePackage(1200);
    end;
  end
  else if FGameMode = rgmSingle then
  begin
    ActionRecordSynchPlayer;
    if StorePackage(FWriter) then
    begin
      FWriter := CreatePackage;
      FWriter.MakePackage(1200);
    end;
    FReplayPass := rmFrameEnd;
  end
  else if FGameMode = rgmReplay then
  begin
  NextRecorded:
    FReplayPass := rmFrameEnd;
    if FRecordPackages.Count > FRecordPackagesCursor then
    begin
      Packet := TXPackage(FRecordPackages.Get(FRecordPackagesCursor));
      if FRecordedTime >= Packet.FRecordedTime then
      begin
        ActionExecutePackage(Packet);
        Inc(FRecordPackagesCursor);
      end;
    end;
  end;
  Space := TXProject(FProject).GetSpacePartition;
  Space.FUniqNullIndex := 0;
  Objects := Space.FUniqueObjects;
  UseNullIndex := Space.FUseUniqNullIndex;
  ObjectCount := Objects.Count;
  {$IFDEF EDITOR}
  try
  {$ENDIF}
    for I := ObjectCount - 1 downto 0 do
      if Objects.List^[I] = nil then
      begin
        if (I > 0) and UseNullIndex then Space.FUniqNullIndex := I;
      end
      else
      begin
        Obj := TXGameObject(Objects.List^[I]);
        if gotuTagStates in Obj.FStateChanges then
        begin
          AnimationSetRandomKey(FRecordedAnimationSeed + I);
          Obj.TagStatesChangedExecuteState;
          Obj.FPrevStatesTag := Obj.FStatesTagDirect;
          if gotuNeedToRecord in Obj.FStateChanges then
            Obj.FStateChanges := Obj.FStateChanges - [gotuTagStates]
          else
            Obj.FStateChanges := [];
        end;
      end;
  {$IFDEF EDITOR}
  except
    if Assigned(Obj) and (debug._Assert(Format('OnException: EndFrame: TagStatesChangedExecuteState(%d)',
      [Obj.FUniqueID])) = mrYes) then
    begin
      AnimationSetRandomKey(FRecordedAnimationSeed + I);
      if Obj.GetStateMachine <> nil then
        State := TXDWSState(Obj.GetStateMachine.GetStates(Obj.FObjectData.FStateMachine.GetTagChangedStateIndex))
      else
        State := nil;
      if Assigned(State) then
      begin
        OriginalDebugger := State.GetDebugger;
        State.SetDebugger(True);
        if State.FBreakpoints = nil then
        begin
          SetLength(Breakpoints, 1);
          Breakpoints[High(Breakpoints)] := 0;
          State.FBreakpoints := Breakpoints;
        end
        else
          Breakpoints := nil;
        try
          Obj.TagStatesChangedExecuteState;
        except
        end;
        Obj.FPrevStatesTag := Obj.FStatesTagDirect;
        if gotuNeedToRecord in Obj.FStateChanges then
          Obj.FStateChanges := Obj.FStateChanges - [gotuTagStates]
        else
          Obj.FStateChanges := [];
        State.SetDebugger(OriginalDebugger);
        if Breakpoints <> nil then State.FBreakpoints := nil;
      end;
    end;
  end;
  {$ENDIF}
  {$IFDEF OC3_REPLAY_AUDIT}
  if FGameMode = rgmReplay then ReplayAuditTick(Self);
  {$ENDIF}
  if FGameMode = rgmReplay then
  begin
    if FRecordPackages.Count > FRecordPackagesCursor then
    begin
      Packet := TXPackage(FRecordPackages.Get(FRecordPackagesCursor));
      if FRecordedTime >= Packet.FRecordedTime then goto NextRecorded;
    end;
  end
  else if FGameMode = rgmLan then
  begin
    if FMode = lmClient then
      if FQueuedPackages.Count > 0 then goto NextQueued;
    if (FMode <> lmNone) and TXProject(FProject).SMLCodeChanged then PublicSrvSendChecksum;
  end;
  DoRequestToDestroy;
  if Assigned(FOnTickRecorded) then
  begin
    if FGameMode = rgmReplay then
      FOnTickRecorded(Self, FRecordedTime, FRecordPackagesCursor - 1)
    else
      FOnTickRecorded(Self, FRecordedTime, FRecordPackages.Count - 1);
  end;
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsReplayActive and not FReplayRestoringSnapshot then
  begin
    PortCfg := GetPortSettings;
    if (PortCfg <> nil) and PortCfg^.ReplayScrubberEnabled then
    begin
      if PortCfg^.ReplaySnapshotIntervalSec >= 10 then
        FReplaySnapshotIntervalSec := PortCfg^.ReplaySnapshotIntervalSec;
      if not FReplayInitialSnapDone then
      begin
        { Always capture t=0 pinned anchor once so backward seek to start always works }
        FReplayInitialSnapDone := True;
        CaptureReplaySnapshotNow(True);
      end
      else if FReplayManualSnapRequested then
      begin
        FReplayManualSnapRequested := False;
        CaptureReplaySnapshotNow(True);
      end
      else if (not FReplaySeeking) and PortCfg^.ReplayAutoSnapshots then
      begin
        NowWallTick := SysUtils.GetTickCount64;
        if PortCfg^.ReplaySnapshotMinRealSec >= 5 then
          MinRealMs := QWord(PortCfg^.ReplaySnapshotMinRealSec) * 1000
        else
          MinRealMs := 5000;
        if (FReplaySnapshotIntervalSec >= 10.0) and
           ((FRecordedTime - FReplayLastSnapTime) >= FReplaySnapshotIntervalSec) and
           ((FReplayLastSnapWallTick = 0) or ((NowWallTick - FReplayLastSnapWallTick) >= MinRealMs)) then
          CaptureReplaySnapshotNow(False);
      end;
    end;
  end;
  {$ENDIF}{$ENDIF}
  FReplayPass := rmFrameBegin;
  {$IFDEF LINUX}
  PublicCallAction;
  {$ENDIF}
end;
{ @end $732078 }

{ @routine $7323EC TXRecordManager_CanProgress }
function TXRecordManager.CanProgress: Boolean;
begin
  case FGameMode of
    rgmLan: Result := FMode in [lmOpenServer, lmCloseServer];
    rgmReplay: Result := not FRecordEnabled;
  else
    Result := True;
  end;
end;
{ @end $7323EC }

{ @routine $732414 TXRecordManager_ActionRecordExecuteStript }
function TXRecordManager.ActionRecordExecuteStript(Machine: TXStateMachine; Index: Integer): Boolean;
var
  State: TXBaseState;
begin
  Result := True;
  if (FGameMode = rgmEdit) or not FRecordEnabled then Exit;
  State := Machine.GetStates(Index);
  if State = nil then Exit;
  if FGameMode = rgmReplay then
  begin
    Result := ((FReplayPass = rmFrameEnd) and (scLanServerRecord in State.FFlags)) or
      (scLanClientExecute in State.FFlags);
    Exit;
  end;
  if FGameMode = rgmLan then
  begin
    if FGameState <> lgsPlaying then
    begin
      Result := True;
      Exit;
    end;
    if FMode in [lmOpenServer, lmCloseServer] then
    begin
      if not (scLanServerRecord in State.FFlags) then Exit;
    end
    else if FReplayPass = rmFrameBegin then
    begin
      Result := scLanClientExecute in State.FFlags;
      if not (scLanClientRecord in State.FFlags) then Exit;
    end
    else if not (scLanServerRecord in State.FFlags) then Exit;
  end
  else if not (scLanServerRecord in State.FFlags) then Exit;
  if ActionRecordBeginSynch(Machine) then
  begin
    ActionRecordSynchState(Index);
    ActionRecordEndSynch;
  end;
end;
{ @end $732414 }

{ @routine $7324DC TXRecordManager_ActionRecordGroupPosition }
function TXRecordManager.ActionRecordGroupPosition(Group: TXGroup; const Target: TAffineVector): Boolean;
var
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode = rgmEdit) or not FRecordEnabled or not FRecordGroupEnabled then Exit;
  if FGameMode = rgmReplay then
    Result := FReplayPass = rmFrameEnd
  else
  begin
    if FGameMode = rgmLan then
    begin
      if FGameState <> lgsPlaying then
      begin
        Result := True;
        Exit;
      end;
      if not (FMode in [lmOpenServer, lmCloseServer]) then
      begin
        Result := FReplayPass = rmFrameEnd;
        Exit;
      end;
    end
    else
      {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
    if Group.FFormationChanged then
      ActionRecordGroupFormation(Group);
    Tag := rmaGroupPosition;
    FWriter.WriteBuffer(Tag, SizeOf(Tag));
    ActionWriteGroup(FWriter, Group);
    FWriter.WriteInt24(TXPlayer(Group.GetPlayer).FRandomSeed);
    if FOptimizedPackage > 0 then
    begin
      FWriter.WritePackedVector(Group.Position, FPackedMinimum, FPackedMaximum);
      FWriter.WritePackedVector(Group.Direction, FPackedMinimum, FPackedMaximum);
      FWriter.WritePackedVector(Group.TargetPosition, FPackedMinimum, FPackedMaximum);
      FWriter.WritePackedVector(Group.TargetDirection, FPackedMinimum, FPackedMaximum);
      FWriter.WritePackedFloat(Group.FAngle, FPackedMinimum, FPackedMaximum);
    end
    else
    begin
      FWriter.WriteVector(Group.Position);
      FWriter.WriteVector(Group.Direction);
      FWriter.WriteVector(Group.TargetPosition);
      FWriter.WriteVector(Group.TargetDirection);
      FWriter.WriteFloat(Group.FAngle);
    end;
    FWriter.BeginWriteBitFields;
    FWriter.WriteBit(Group.FDesignTime);
    FWriter.WriteBit(Group.FMakeCollectingPoints);
    FWriter.WriteBit(Group.FSmoothPointsStart);
    FWriter.WriteBit(Group.FSmoothPointsEnd);
    FWriter.WriteBit(Group.FUseArrowAngle);
    FWriter.WriteBit(Group.FCircular);
    FWriter.WriteBit(Group.CircularBuilded);
    FWriter.WriteBit(Group.FPermitWidthReflection);
    FWriter.WriteBit(Group.FPermitHeightReflection);
    FWriter.WriteBit(Group.FNearestPoint);
    FWriter.WriteBit(Group.FAdditingMode);
    FWriter.WriteBit(Group.FCCDirToPos);
    FWriter.WriteBit(Group.FExtPointsBuild);
    FWriter.EndWriteBitFields;
    if FOptimizedPackage > 0 then
    begin
      if Group.FExtPointsBuild then
      begin
        FWriter.WritePackedFloat(Group.FExtPointsAngle, FPackedMinimum, FPackedMaximum);
        FWriter.WritePackedFloat(Group.FExtPointsMinDist, FPackedMinimum, FPackedMaximum);
        FWriter.WritePackedFloat(Group.FExtPointsMaxDist, FPackedMinimum, FPackedMaximum);
      end;
      FWriter.WritePackedVector(Target, FPackedMinimum, FPackedMaximum);
    end
    else
    begin
      if Group.FExtPointsBuild then
      begin
        FWriter.WriteFloat(Group.FExtPointsAngle);
        FWriter.WriteFloat(Group.FExtPointsMinDist);
        FWriter.WriteFloat(Group.FExtPointsMaxDist);
      end;
      FWriter.WriteVector(Target);
    end;
  end;
end;
{ @end $7324DC }

{ @routine $732850 TXRecordManager_ActionRecordGroupAddTrack }
function TXRecordManager.ActionRecordGroupAddTrack(Group: TXGroup): Boolean;
var
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode <> rgmEdit) and FRecordEnabled and FRecordGroupEnabled then
  begin
    if FGameMode = rgmReplay then
      Result := FReplayPass = rmFrameEnd
    else
    begin
      if FGameMode = rgmLan then
      begin
        if FGameState <> lgsPlaying then
        begin
          Result := True;
          Exit;
        end;
        if not (FMode in [lmOpenServer, lmCloseServer]) then
        begin
          Result := FReplayPass = rmFrameEnd;
          Exit;
        end;
      end
      else
        {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
      Tag := rmaGroupAddTrack;
      FWriter.WriteBuffer(Tag, SizeOf(Tag));
      ActionWriteGroup(FWriter, Group);
    end;
  end;
end;
{ @end $732850 }

{ @routine $7328E4 TXRecordManager_ActionRecordGroupClearTrack }
function TXRecordManager.ActionRecordGroupClearTrack(Group: TXGroup): Boolean;
var
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode <> rgmEdit) and FRecordEnabled and FRecordGroupEnabled then
  begin
    if FGameMode = rgmReplay then
      Result := FReplayPass = rmFrameEnd
    else
    begin
      if FGameMode = rgmLan then
      begin
        if FGameState <> lgsPlaying then
        begin
          Result := True;
          Exit;
        end;
        if not (FMode in [lmOpenServer, lmCloseServer]) then
        begin
          Result := FReplayPass = rmFrameEnd;
          Exit;
        end;
      end
      else
        {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
      Tag := rmaGroupClearTrack;
      FWriter.WriteBuffer(Tag, SizeOf(Tag));
      ActionWriteGroup(FWriter, Group);
    end;
  end;
end;
{ @end $7328E4 }

{ @routine $732978 TXRecordManager_ActionRecordGroupDeleteTrack }
function TXRecordManager.ActionRecordGroupDeleteTrack(Group: TXGroup; Index: Integer): Boolean;
var
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode <> rgmEdit) and FRecordEnabled and FRecordGroupEnabled then
  begin
    if FGameMode = rgmReplay then
      Result := FReplayPass = rmFrameEnd
    else
    begin
      if FGameMode = rgmLan then
      begin
        if FGameState <> lgsPlaying then
        begin
          Result := True;
          Exit;
        end;
        if not (FMode in [lmOpenServer, lmCloseServer]) then
        begin
          Result := FReplayPass = rmFrameEnd;
          Exit;
        end;
      end
      else
        {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
      Tag := rmaGroupDeleteTrack;
      FWriter.WriteBuffer(Tag, SizeOf(Tag));
      ActionWriteGroup(FWriter, Group);
      FWriter.WriteSmallInt(Index);
    end;
  end;
end;
{ @end $732978 }

{ @routine $732A2C TXRecordManager_ActionRecordGroupApply }
function TXRecordManager.ActionRecordGroupApply(Group: TXGroup): Boolean;
var
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode = rgmEdit) or not FRecordEnabled or not FRecordGroupEnabled then Exit;
  if FGameMode = rgmReplay then
  begin
    Result := FReplayPass = rmFrameEnd;
    Exit;
  end;
  if FGameMode = rgmLan then
  begin
    if FGameState <> lgsPlaying then
    begin
      Result := True;
      Exit;
    end;
    if not (FMode in [lmOpenServer, lmCloseServer]) then
    begin
      Result := FReplayPass = rmFrameEnd;
      Exit;
    end;
  end
  else
    {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
  if Group.FFormationChanged then
    ActionRecordGroupFormation(Group);
  Tag := rmaGroupApply;
  FWriter.WriteBuffer(Tag, SizeOf(Tag));
  ActionWriteGroup(FWriter, Group);
  FWriter.WriteInt24(TXPlayer(Group.GetPlayer).FRandomSeed);
  if FOptimizedPackage > 0 then
  begin
    FWriter.WritePackedVector(Group.TargetPosition, FPackedMinimum, FPackedMaximum);
    FWriter.WritePackedVector(Group.TargetDirection, FPackedMinimum, FPackedMaximum);
    FWriter.WritePackedFloat(Group.FAngle, FPackedMinimum, FPackedMaximum);
  end
  else
  begin
    FWriter.WriteVector(Group.TargetPosition);
    FWriter.WriteVector(Group.TargetDirection);
    FWriter.WriteFloat(Group.FAngle);
  end;
  FWriter.BeginWriteBitFields;
  FWriter.WriteBit(Group.FDesignTime);
  FWriter.WriteBit(Group.FUseArrowAngle);
  FWriter.WriteBit(Group.FCircular);
  FWriter.WriteBit(Group.CircularBuilded);
  FWriter.EndWriteBitFields;
end;
{ @end $732A2C }

{ @routine $732BDC TXRecordManager_ActionRecordGroupApplyExt }
function TXRecordManager.ActionRecordGroupApplyExt(Group: TXGroup): Boolean;
var
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode = rgmEdit) or not FRecordEnabled or not FRecordGroupEnabled then Exit;
  if FGameMode = rgmReplay then
  begin
    Result := FReplayPass = rmFrameEnd;
    Exit;
  end;
  if FGameMode = rgmLan then
  begin
    if FGameState <> lgsPlaying then
    begin
      Result := True;
      Exit;
    end;
    if not (FMode in [lmOpenServer, lmCloseServer]) then
    begin
      Result := FReplayPass = rmFrameEnd;
      Exit;
    end;
  end
  else
    {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
  if Group.FFormationChanged then
    ActionRecordGroupFormation(Group);
  Tag := rmaGroupApplyEx;
  FWriter.WriteBuffer(Tag, SizeOf(Tag));
  ActionWriteGroup(FWriter, Group);
  FWriter.WriteInt24(TXPlayer(Group.GetPlayer).FRandomSeed);
  if FOptimizedPackage > 0 then
  begin
    FWriter.WritePackedVector(Group.TargetPosition, FPackedMinimum, FPackedMaximum);
    FWriter.WritePackedVector(Group.TargetDirection, FPackedMinimum, FPackedMaximum);
    FWriter.WritePackedFloat(Group.FAngle, FPackedMinimum, FPackedMaximum);
  end
  else
  begin
    FWriter.WriteVector(Group.TargetPosition);
    FWriter.WriteVector(Group.TargetDirection);
    FWriter.WriteFloat(Group.FAngle);
  end;
  FWriter.BeginWriteBitFields;
  FWriter.WriteBit(Group.FDesignTime);
  FWriter.WriteBit(Group.FUseArrowAngle);
  FWriter.WriteBit(Group.FCircular);
  FWriter.WriteBit(Group.CircularBuilded);
  FWriter.EndWriteBitFields;
end;
{ @end $732BDC }

{ @routine $732D8C TXRecordManager_ActionRecordGroupGrid }
function TXRecordManager.ActionRecordGroupGrid(Group: TXGroup): Boolean;
var
  RequestedFormation: TXGridFormat;
  Layout: Byte;
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode = rgmEdit) or not FRecordEnabled or not FRecordGroupEnabled then Exit;
  if FGameMode = rgmReplay then
  begin
    Result := FReplayPass = rmFrameEnd;
    Exit;
  end;
  if FGameMode = rgmLan then
  begin
    if FGameState <> lgsPlaying then
    begin
      Result := True;
      Exit;
    end;
    if not (FMode in [lmOpenServer, lmCloseServer]) then
    begin
      if FReplayPass = rmFrameBegin then
        Result := False
      else
      begin
        Result := True;
        Exit;
      end;
    end;
  end
  else
    {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
  Tag := rmaGroupGrid;
  FWriter.WriteBuffer(Tag, SizeOf(Tag));
  ActionWriteGroup(FWriter, Group);
  FWriter.WriteSmallInt(Group.GameObjectsGrid.Width);
  RequestedFormation := Group.GameObjectsGrid.RequestedFormation;
  FWriter.WriteBuffer(RequestedFormation, SizeOf(RequestedFormation));
  FWriter.WriteSmallInt(Group.GameObjectsGrid.MinimumColumns);
  FWriter.WriteSmallInt(Group.GameObjectsGrid.MaximumColumns);
  Layout := Byte(Group.GameObjectsGrid.LayoutChanges);
  FWriter.WriteBuffer(Layout, SizeOf(Layout));
  FWriter.BeginWriteBitFields;
  FWriter.WriteBit(Group.GameObjectsGrid.SortByPriority);
  FWriter.WriteBit(Group.GameObjectsGrid.FNeedsDefragmentation);
  FWriter.WriteBit(Group.GameObjectsGrid.ForceRebuild);
  FWriter.EndWriteBitFields;
end;
{ @end $732D8C }

{ @routine $732EF8 TXRecordManager_ActionRecordGroupStretchBrush }
function TXRecordManager.ActionRecordGroupStretchBrush(Group: TXGroup): Boolean;
var
  Tag: TXRecordManagerAction;
  Index: Integer;
begin
  Result := True;
  if (FGameMode = rgmEdit) or not FRecordEnabled or not FRecordGroupEnabled then Exit;
  if FGameMode = rgmReplay then
  begin
    Result := FReplayPass = rmFrameEnd;
    Exit;
  end;
  if FGameMode = rgmLan then
  begin
    if FGameState <> lgsPlaying then
    begin
      Result := True;
      Exit;
    end;
    if not (FMode in [lmOpenServer, lmCloseServer]) then
    begin
      Result := False;
      if FReplayPass <> rmFrameBegin then
        Exit;
    end;
  end
  else
    {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
  Tag := rmaGroupStretchBrush;
  FWriter.WriteBuffer(Tag, SizeOf(Tag));
  ActionWriteGroup(FWriter, Group);
  if FOptimizedPackage > 0 then
  begin
    FWriter.WritePackedFloat(Group.FStretchBrushGroupTargetAngle, FPackedMinimum, FPackedMaximum);
    FWriter.WritePackedVector(Group.FStretchBrushGroupTargetPosition, FPackedMinimum, FPackedMaximum);
  end
  else
  begin
    FWriter.WriteFloat(Group.FStretchBrushGroupTargetAngle);
    FWriter.WriteVector(Group.FStretchBrushGroupTargetPosition);
  end;
  FWriter.WriteSmallInt(Group.FStretchBrushGroupCols);
  FWriter.WriteBoolean(Group.FStretchBrushTrackMode);
  FWriter.WriteBoolean(Group.FStretchBrushGroupWallMode);
  if Group.FStretchBrushGroupWallMode then
  begin
    FWriter.WriteSmallInt(Group.GetCountGameObjects);
    for Index := 0 to Group.GetCountGameObjects - 1 do
      if not Assigned(Group.GetGameObject(Index).FMoveData.FTargetWallCell) then
        FWriter.WriteShortString('')
      else
      begin
        FWriter.WriteShortString(TXCastleWallCell(Group.GetGameObject(Index).FMoveData.FTargetWallCell).Wall.Block.FGameObjectCustomName);
        FWriter.WriteSmallInt(TXCastleWallCell(Group.GetGameObject(Index).FMoveData.FTargetWallCell).Column);
        FWriter.WriteSmallInt(TXCastleWallCell(Group.GetGameObject(Index).FMoveData.FTargetWallCell).Row);
      end;
  end;
end;
{ @end $732EF8 }

{ @routine $733124 TXRecordManager_ActionRecordGroupFormation }
function TXRecordManager.ActionRecordGroupFormation(Group: TXGroup): Boolean;
var
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if (FGameMode = rgmEdit) or not FRecordEnabled or not FRecordGroupEnabled then Exit;
  if FGameMode = rgmReplay then
  begin
    Result := FReplayPass = rmFrameEnd;
    Exit;
  end;
  if FGameMode = rgmLan then
  begin
    if FGameState <> lgsPlaying then
    begin
      Result := True;
      Exit;
    end;
    if not (FMode in [lmOpenServer, lmCloseServer]) then
    begin
      if FReplayPass = rmFrameBegin then
        Result := False
      else
      begin
        Result := True;
        Exit;
      end;
    end;
  end
  else
    {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
  Tag := rmaGroupFormation;
  FWriter.WriteBuffer(Tag, SizeOf(Tag));
  ActionWriteGroup(FWriter, Group);
  FWriter.WriteBoolean(Group.FRandomOffset);
  FWriter.WriteFloat(Group.MinX);
  FWriter.WriteFloat(Group.MinY);
  FWriter.WriteFloat(Group.FOffsetX);
  FWriter.WriteFloat(Group.FOffsetY);
  Group.FFormationChanged := False;
end;
{ @end $733124 }

{ @routine $733230 TXRecordManager_ActionRecordGameObjectTrackPoint }
function TXRecordManager.ActionRecordGameObjectTrackPoint(GameObject: TXGameObject): Boolean;
var
  Angle: Single;
  Tag: TXRecordManagerAction;
begin
  Result := True;
  if GameObject.FGroup = nil then Exit;
  if (FGameMode = rgmEdit) or not FRecordEnabled or not FRecordGroupEnabled then Exit;
  if FGameMode = rgmReplay then
  begin
    Result := FReplayPass = rmFrameEnd;
    Exit;
  end;
  if FGameMode = rgmLan then
  begin
    if FGameState <> lgsPlaying then
    begin
      Result := True;
      Exit;
    end;
    if not (FMode in [lmOpenServer, lmCloseServer]) then
    begin
      Result := FReplayPass = rmFrameEnd;
      Exit;
    end;
  end
  else
    {$IFNDEF UTILITY}debug.Assert(FGameMode = rgmSingle, ''){$ENDIF};
  Tag := rmaGameObjectPoint;
  FWriter.WriteBuffer(Tag, SizeOf(Tag));
  ActionWriteGameObject(FWriter, GameObject);
  Angle := AngleBySinCos(GameObject.FUp.FCoords[0], GameObject.FUp.FCoords[2]);
  if FOptimizedPackage > 0 then
    FWriter.WritePackedFloat(Angle, FPackedMinimum, FPackedMaximum)
  else
    FWriter.WriteFloat(Angle);
  FWriter.WriteByte(Byte(GameObject.FMoveData.FCurrentIndex));
  if FOptimizedPackage > 0 then
  begin
    FWriter.WritePackedFloat(GameObject.FPosition.FCoords[0], FPackedMinimum, FPackedMaximum);
    FWriter.WritePackedFloat(GameObject.FPosition.FCoords[2], FPackedMinimum, FPackedMaximum);
  end
  else
  begin
    FWriter.WriteFloat(GameObject.FPosition.FCoords[0]);
    FWriter.WriteFloat(GameObject.FPosition.FCoords[2]);
  end;
end;
{ @end $733230 }

{ @routine $7333AC TXRecordManager_ActionRecordSynchPlayer }
procedure TXRecordManager.ActionRecordSynchPlayer;
var
  Tag: TXRecordManagerAction;
  Flags: TXGameObjectTagUpdates;
  Count, CountPosition, I: Integer;
  Obj: TXGameObject;
  Objects: TPersistentObjectList;
begin
  if (FGameMode in [rgmEdit, rgmReplay]) or not FRecordEnabled then Exit;
  Count := 0;
  CountPosition := 0;
  Objects := TXProject(FProject).GetSpacePartition.FUniqueObjects;
  for I := Objects.Count - 1 downto 0 do
  begin
    if Objects.List^[I] = nil then Continue;
    Obj := TXGameObject(Objects.List^[I]);
    if not (gotuNeedToRecord in Obj.FStateChanges) then Continue;
    if Count = 0 then
    begin
      Tag := rmaPlayerPackage;
      FWriter.WriteBuffer(Tag, SizeOf(Tag));
      FWriter.WriteInt24(FRecordedAnimationSeed);
      CountPosition := FWriter.FWritePosition;
      FWriter.WriteInteger(0);
    end;
    Inc(Count);
    ActionWriteGameObject(FWriter, Obj);
    Flags := Obj.FStateChanges + [gotuTagStates];
    FWriter.WriteBuffer(Flags, SizeOf(Flags));
    FWriter.WriteInteger(Obj.FStatesTagDirect);
    if gotuSTO in Flags then ActionWriteGameObject(FWriter, TXGameObject(Obj.FStateTargetObject));
    if gotuSTP in Flags then
    begin
      if FOptimizedPackage > 1 then
      begin
        FWriter.WritePackedFloat(Obj.FStateTargetPosition[0], FPackedMinimum, FPackedMaximum);
        FWriter.WritePackedFloat(Obj.FStateTargetPosition[2], FPackedMinimum, FPackedMaximum);
      end
      else
      begin
        FWriter.WriteFloat(Obj.FStateTargetPosition[0]);
        FWriter.WriteFloat(Obj.FStateTargetPosition[2]);
      end;
    end;
    if gotuSTA in Flags then FWriter.WriteFloat(Obj.FSTArrowAngle);
    Obj.FStateChanges := Obj.FStateChanges - [gotuNeedToRecord];
  end;
  if Count <> 0 then FWriter.WriteBufferAtCursor(Count, SizeOf(Count), CountPosition);
end;
{ @end $7333AC }

{ @routine $733590 TXRecordManager_ActionRecordBeginCustomPackage }
function TXRecordManager.ActionRecordBeginCustomPackage(Machine: TXStateMachine; const Index: Integer): Boolean;
var
  Kind: TXRecordManagerObject;
  PacketTag: TXRecordManagerAction;
  EndTag: TXRecordManagerCustAction;
begin
  Result := False;
  if Assigned(FCustomWriter) then
  begin
    {$IFNDEF UTILITY}debug.Assert(False, 'TXRecordManager.BeginCustomPackage in progress'){$ENDIF};
    Exit;
  end;
  if (Machine = nil) or (Machine.FTagObjectByStateMachine = 0) then Exit;
  if (FGameMode in [rgmEdit, rgmReplay]) or not FRecordEnabled then Exit;
  if (FGameMode = rgmLan) and (FGameState <> lgsPlaying) then Exit;
  if (Index < 0) or (Index > Machine.StateCount - 1) then Exit;
  Result := True;
  if TObject(Machine.FTagObjectByStateMachine) is TXGameObject then Kind := rmoGameObject
  else if TObject(Machine.FTagObjectByStateMachine) is TXGroup then Kind := rmoGroup
  else if TObject(Machine.FTagObjectByStateMachine) is TXPlayer then Kind := rmoPlayer
  else if TObject(Machine.FTagObjectByStateMachine) = TXProject(FProject).GetGuiBaseControl then Kind := rmoGui
  else if TXProject(FProject).FMap = TObject(Machine.FTagObjectByStateMachine) then Kind := rmoMap
  else Kind := rmoNone;
  if Kind <> rmoNone then
  begin
    FCustomWriter := CreatePackage;
    FCustomWriter.MakePackage(0);
    FCustomOwnerKind := Kind;
    FCustomMachine := Machine;
    FCustomOwner := TObject(Machine.FTagObjectByStateMachine);
    PacketTag := rmaCustomPackage;
    FCustomWriter.WriteBuffer(PacketTag, SizeOf(PacketTag));
    FCustomWriter.WriteBuffer(FCustomOwnerKind, SizeOf(FCustomOwnerKind));
    case FCustomOwnerKind of
      rmoGroup: ActionWriteGroup(FCustomWriter, TXGroup(FCustomOwner));
      rmoGameObject: ActionWriteGameObject(FCustomWriter, TXGameObject(FCustomOwner));
      rmoPlayer: ActionWritePlayer(FCustomWriter, TXPlayer(FCustomOwner));
    end;
    if FOptimizedPackage > 0 then
      FCustomWriter.WriteByte(Index)
    else
      FCustomWriter.WriteBuffer(Index, SizeOf(Index));
    EndTag := rmcaBegin;
    FCustomWriter.WriteBuffer(EndTag, SizeOf(EndTag));
    Result := True;
  end
  else
  begin
    FCustomOwner := nil;
    FCustomMachine := nil;
    FCustomOwnerKind := rmoNone;
  end;
end;
{ @end $733590 }

{ @routine $7337DC TXRecordManager_ActionRecordEndCustomPackage }
procedure TXRecordManager.ActionRecordEndCustomPackage;
var
  Tag: TXRecordManagerCustAction;
begin
  if Assigned(FCustomWriter) then
  begin
    Tag := rmcaEnd;
    FCustomWriter.WriteBuffer(Tag, SizeOf(Tag));
    FWriter.WritePackage(FCustomWriter);
    FreePackage(FCustomWriter);
    FCustomWriter := nil;
  end;
end;
{ @end $7337DC }

{ @routine $733828 TXRecordManager_ActionRecordBeginSynch }
function TXRecordManager.ActionRecordBeginSynch(Machine: TXStateMachine): Boolean;
var
  Kind: TXRecordManagerObject;
  Tag: TXRecordManagerAction;
  Group: TXGroup;
  Player: TXPlayer;
  GameObject: TXGameObject;
begin
  Result := False;
  if Assigned(FCustomWriter) then
  begin
    {$IFNDEF UTILITY}debug.Assert(False, 'TXRecordManager.BeginSynch in progress'){$ENDIF};
    Exit;
  end;
  if Assigned(Machine) and (Machine.FTagObjectByStateMachine <> 0) then
  begin
    if (FGameMode in [rgmEdit, rgmReplay]) or not FRecordEnabled then Exit;
    if (FGameMode = rgmLan) and (FGameState <> lgsPlaying) then Exit;
    Result := True;
    if TObject(Machine.FTagObjectByStateMachine) is TXGameObject then Kind := rmoGameObject
    else if TObject(Machine.FTagObjectByStateMachine) is TXGroup then Kind := rmoGroup
    else if TObject(Machine.FTagObjectByStateMachine) is TXPlayer then Kind := rmoPlayer
    else if TObject(Machine.FTagObjectByStateMachine) = TXProject(FProject).GetGuiBaseControl then Kind := rmoGui
    else Kind := rmoNone;
    if Kind <> rmoNone then
    begin
      FCustomWriter := CreatePackage;
      FCustomWriter.MakePackage(0);
      FCustomOwnerKind := Kind;
      FCustomMachine := Machine;
      FCustomOwner := TObject(Machine.FTagObjectByStateMachine);
      Tag := rmaSynchronization;
      FCustomWriter.WriteBuffer(Tag, SizeOf(Tag));
      FCustomWriter.WriteBuffer(FCustomOwnerKind, SizeOf(FCustomOwnerKind));
      case FCustomOwnerKind of
        rmoGroup:
          begin
            Group := TXGroup(FCustomOwner);
            Player := TXPlayer(Group.GetPlayer);
            ActionWriteGroup(FCustomWriter, Group);
            FCustomWriter.WriteInt24(Player.FRandomSeed);
            if Group.FStateTargetObject is TXGroup then
            begin
              Kind := rmoGroup;
              FCustomWriter.WriteBuffer(Kind, SizeOf(Kind));
              ActionWriteGroup(FCustomWriter, TXGroup(Group.FStateTargetObject));
            end
            else if Group.FStateTargetObject is TXGameObject then
            begin
              Kind := rmoGameObject;
              FCustomWriter.WriteBuffer(Kind, SizeOf(Kind));
              ActionWriteGameObject(FCustomWriter, TXGameObject(Group.FStateTargetObject));
            end
            else
            begin
              Kind := rmoNone;
              FCustomWriter.WriteBuffer(Kind, SizeOf(Kind));
            end;
            if FOptimizedPackage > 0 then
            begin
              FCustomWriter.WritePackedVector(Group.FStateTargetPosition.GetAsAffineVector,
                FPackedMinimum, FPackedMaximum);
              FCustomWriter.WritePackedFloat(Group.FSTArrowAngle, FPackedMinimum, FPackedMaximum);
            end
            else
            begin
              FCustomWriter.WriteVector(Group.FStateTargetPosition.GetAsAffineVector);
              FCustomWriter.WriteFloat(Group.FSTArrowAngle);
            end;
          end;
        rmoGameObject:
          begin
            GameObject := TXGameObject(FCustomOwner);
            ActionWriteGameObject(FCustomWriter, GameObject);
            FCustomWriter.WritePackedFloat(GameObject.FPosition.FCoords[0], FPackedMinimum, FPackedMaximum);
            FCustomWriter.WritePackedFloat(GameObject.FPosition.FCoords[2], FPackedMinimum, FPackedMaximum);
          end;
        rmoPlayer: ActionWritePlayer(FCustomWriter, TXPlayer(FCustomOwner));
      end;
      Result := True;
    end
    else
    begin
      FCustomOwner := nil;
      FCustomMachine := nil;
      FCustomOwnerKind := rmoNone;
    end;
  end;
end;
{ @end $733828 }

{ @routine $733B68 TXRecordManager_ActionRecordEndSynch }
procedure TXRecordManager.ActionRecordEndSynch;
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) then
  begin
    Action := rmsaNone;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    FWriter.WritePackage(FCustomWriter);
    FreePackage(FCustomWriter);
    FCustomWriter := nil;
  end;
end;
{ @end $733B68 }

{ @routine $733BB4 TXRecordManager_ActionRecordSynchStackInt }
procedure TXRecordManager.ActionRecordSynchStackInt(const Index: Integer; ChangedOnly: Boolean);
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) and
     (not ChangedOnly or Boolean(smscReplay in FCustomMachine.FStack.GetChangesByIndex(Index))) then
  begin
    Action := rmsaStackInt;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    FCustomWriter.WriteSmallInt(Index);
    FCustomWriter.WriteInteger(FCustomMachine.GetIntValueByInd(Index));
  end;
end;
{ @end $733BB4 }

{ @routine $733C28 TXRecordManager_ActionRecordSynchStackFloat }
procedure TXRecordManager.ActionRecordSynchStackFloat(const Index: Integer; ChangedOnly: Boolean);
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) and
     (not ChangedOnly or Boolean(smscReplay in FCustomMachine.FStack.GetChangesByIndex(Index))) then
  begin
    Action := rmsaStackFloat;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    FCustomWriter.WriteSmallInt(Index);
    FCustomWriter.WriteFloat(FCustomMachine.GetFloatValueByInd(Index));
  end;
end;
{ @end $733C28 }

{ @routine $733CA0 TXRecordManager_ActionRecordSynchStackString }
procedure TXRecordManager.ActionRecordSynchStackString(const Index: Integer; ChangedOnly: Boolean);
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) and
     (not ChangedOnly or Boolean(smscReplay in FCustomMachine.FStack.GetChangesByIndex(Index))) then
  begin
    Action := rmsaStackString;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    FCustomWriter.WriteSmallInt(Index);
    { 2-byte Word length prefix (matches rmsaRegisterString and existing .rec files) }
    FCustomWriter.WriteString(FCustomMachine.GetValueByInd(Index));
  end;
end;
{ @end $733CA0 }

{ @routine $733D50 TXRecordManager_ActionRecordSynchRegisterFloat }
procedure TXRecordManager.ActionRecordSynchRegisterFloat(const index: Integer);
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) and (index >= 0) and (index <= 7) then
  begin
    Action := rmsaRegisterFloat;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    FCustomWriter.WriteByte(index);
    case index of
      0: FCustomWriter.WriteFloat(gFloatRegister0);
      1: FCustomWriter.WriteFloat(gFloatRegister1);
      2: FCustomWriter.WriteFloat(gFloatRegister2);
      3: FCustomWriter.WriteFloat(gFloatRegister3);
      4: FCustomWriter.WriteFloat(gFloatRegister4);
      5: FCustomWriter.WriteFloat(gFloatRegister5);
      6: FCustomWriter.WriteFloat(gFloatRegister6);
      7: FCustomWriter.WriteFloat(gFloatRegister7);
    else
      {$IFNDEF UTILITY}debug.Assert(False, ''){$ENDIF};
    end;
  end;
end;
{ @end $733D50 }

{ @routine $733E7C TXRecordManager_ActionRecordSynchRegisterInt }
procedure TXRecordManager.ActionRecordSynchRegisterInt(const index: Integer);
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) and (index >= 0) and (index <= 7) then
  begin
    Action := rmsaRegisterInt;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    FCustomWriter.WriteByte(index);
    case index of
      0: FCustomWriter.WriteInteger(Integer(gIntRegister0));
      1: FCustomWriter.WriteInteger(Integer(gIntRegister1));
      2: FCustomWriter.WriteInteger(Integer(gIntRegister2));
      3: FCustomWriter.WriteInteger(Integer(gIntRegister3));
      4: FCustomWriter.WriteInteger(Integer(gIntRegister4));
      5: FCustomWriter.WriteInteger(Integer(gIntRegister5));
      6: FCustomWriter.WriteInteger(Integer(gIntRegister6));
      7: FCustomWriter.WriteInteger(Integer(gIntRegister7));
    else
      {$IFNDEF UTILITY}debug.Assert(False, ''){$ENDIF};
    end;
  end;
end;
{ @end $733E7C }

{ @routine $733FB0 TXRecordManager_ActionRecordSynchRegisterString }
procedure TXRecordManager.ActionRecordSynchRegisterString(const index: Integer);
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) and (index >= 0) and (index <= 7) then
  begin
    Action := rmsaRegisterString;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    FCustomWriter.WriteByte(index);
    case index of
      0: FCustomWriter.WriteString(gStringRegister0);
      1: FCustomWriter.WriteString(gStringRegister1);
      2: FCustomWriter.WriteString(gStringRegister2);
      3: FCustomWriter.WriteString(gStringRegister3);
      4: FCustomWriter.WriteString(gStringRegister4);
      5: FCustomWriter.WriteString(gStringRegister5);
      6: FCustomWriter.WriteString(gStringRegister6);
      7: FCustomWriter.WriteString(gStringRegister7);
    else
      {$IFNDEF UTILITY}debug.Assert(False, ''){$ENDIF};
    end;
  end;
end;
{ @end $733FB0 }

{ @routine $7340E4 TXRecordManager_ActionRecordSynchState }
procedure TXRecordManager.ActionRecordSynchState(Index: Integer);
var
  Action: TXRecordManagerSynchAction;
begin
  if Assigned(FCustomWriter) then
  begin
    Action := rmsaState;
    FCustomWriter.WriteBuffer(Action, SizeOf(Action));
    if FOptimizedPackage > 0 then
      FCustomWriter.WriteByte(Index)
    else
      FCustomWriter.WriteSmallInt(Index);
  end;
end;
{ @end $7340E4 }

{ @routine $734134 TXRecordManager_ActionWriteGameObject }
procedure TXRecordManager.ActionWriteGameObject(Writer: TXPackageWriter; GameObject: TXGameObject);
begin
  if FOptimizedPackage > 0 then
  begin
    if GameObject = nil then
      Writer.WriteInt24(0)
    else
      Writer.WriteInt24(GameObject.FUniqueID);
  end
  else
  begin
    if GameObject = nil then
      Writer.WriteInteger(0)
    else
      Writer.WriteInteger(GameObject.FUniqueID);
  end;
end;
{ @end $734134 }

{ @routine $734178 TXRecordManager_ActionWritePlayer }
procedure TXRecordManager.ActionWritePlayer(Writer: TXPackageWriter; Player: TXPlayer);
begin
  if Player = nil then
    Writer.WriteByte(255)
  else
    Writer.WriteByte(Player.GetPlayerIndex);
end;
{ @end $734178 }

{ @routine $7341A4 TXRecordManager_ActionWriteGroup }
procedure TXRecordManager.ActionWriteGroup(Writer: TXPackageWriter; Group: TXGroup);
begin
  if Group = nil then
  begin
    Writer.WriteByte(255);
    Exit;
  end;
  Writer.WriteByte(TXPlayer(Group.GetPlayer).GetPlayerIndex);
  Writer.WriteByte(Group.Index);
end;
{ @end $7341A4 }

{ @routine $7341E4 TXRecordManager_ActionReadGameObject }
function TXRecordManager.ActionReadGameObject(Packet: TXPackage; var GameObject: TXGameObject): Integer;
begin
  if FOptimizedPackage > 0 then
    Result := Packet.ReadInt24
  else
    Result := Packet.ReadInteger;
  GameObject := TXGameObject(TXProject(FProject).GetSpacePartition.GetGameObjectByUniqueID(Result));
end;
{ @end $7341E4 }

{ @routine $734220 TXRecordManager_ActionReadPlayer }
function TXRecordManager.ActionReadPlayer(Packet: TXPackage; var Player: TXPlayer): Boolean;
var
  Index: SmallInt;
begin
  Index := Packet.ReadByte;
  Player := TXProject(FProject).FPlayers.GetPlayer(Index);
  Result := True;
end;
{ @end $734220 }

{ @routine $734250 TXRecordManager_ActionReadGroup }
function TXRecordManager.ActionReadGroup(Packet: TXPackage; var Group: TXGroup; var Player: TXPlayer): Boolean;
var
  PlayerIndex, GroupIndex: SmallInt;
begin
  Result := True;
  PlayerIndex := Packet.ReadByte;
  if PlayerIndex = 255 then
  begin
    Group := nil;
    Player := nil;
    Exit;
  end;
  GroupIndex := Packet.ReadByte;
  Player := TXProject(FProject).FPlayers.GetPlayer(PlayerIndex);
  if Assigned(Player) and (GroupIndex >= 0) and (GroupIndex < Player.FGroups.Count) then
    Group := TXGroups(Player.FGroups).GetItems(GroupIndex)
  else
    Group := nil;
end;
{ @end $734250 }

{ @routine $7342F0 TXRecordManager_ActionExecuteGameObjectTrackPoint }
function TXRecordManager.ActionExecuteGameObjectTrackPoint(Packet: TXPackage): Boolean;
var
  Angle: Single;
  Position: TAffineVector;
  GameObject: TXGameObject;
  PathIndex: Integer;
begin
  Result := False;
  ActionReadGameObject(Packet, GameObject);
  if FOptimizedPackage > 0 then
    Angle := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum)
  else
    Angle := Packet.ReadFloat;
  PathIndex := Packet.ReadByte;
  if FOptimizedPackage > 0 then
  begin
    Position[0] := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
    Position[2] := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
  end
  else
  begin
    Position[0] := Packet.ReadFloat;
    Position[2] := Packet.ReadFloat;
  end;
  Position[1] := 0;
  TXProject(FProject).TerrainRayCast(Position[0], Position[2], Position[1]);
  Position[1] := Position[1] + 3.25;
  if GameObject <> nil then
  begin
    GameObject.FUp.FCoords[0] := Sin(Angle);
    GameObject.FUp.SetCoordinate(2, Cos(Angle));
    GameObject.FDirectionCacheDirty := True;
    GameObject.FMoveData.SetCurrentPointIndex(PathIndex);
    GameObject.FHeightUpdated := False;
    GameObject.SetPositionIgnoreBV(Position);
    GameObject.CoordinateChanged(GameObject.FPosition);
    Result := True;
  end;
end;
{ @end $7342F0 }

{ @routine $734450 TXRecordManager_ActionExecuteGroupApply }
function TXRecordManager.ActionExecuteGroupApply(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
  Position, Direction: TAffineVector;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group = nil then Exit;
  Player.FRandomSeed := Packet.ReadInt24;
  if FOptimizedPackage > 0 then
  begin
    Position := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Direction := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Group.SetDirectPosDir(Position, Direction);
    Group.SetAngle(Packet.ReadFloat16(FPackedMinimum, FPackedMaximum));
  end
  else
  begin
    Position := Packet.ReadVector;
    Direction := Packet.ReadVector;
    Group.SetDirectPosDir(Position, Direction);
    Group.SetAngle(Packet.ReadFloat);
  end;
    Packet.BeginReadBitFields;
  Group.SetDesignTime(Packet.ReadBit);
  Group.FUseArrowAngle := Packet.ReadBit;
  Group.FCircular := Packet.ReadBit;
  Group.CircularBuilded := Packet.ReadBit;
  Packet.EndReadBitFields;
  Group.Apply;
  Result := True;
end;
{ @end $734450 }

{ @routine $734594 TXRecordManager_ActionExecuteGroupApplyExt }
function TXRecordManager.ActionExecuteGroupApplyExt(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
  Position, Direction: TAffineVector;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group = nil then Exit;
  Player.FRandomSeed := Packet.ReadInt24;
  if FOptimizedPackage > 0 then
  begin
    Position := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Direction := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Group.SetDirectPosDir(Position, Direction);
    Group.SetAngle(Packet.ReadFloat16(FPackedMinimum, FPackedMaximum));
  end
  else
  begin
    Position := Packet.ReadVector;
    Direction := Packet.ReadVector;
    Group.SetDirectPosDir(Position, Direction);
    Group.SetAngle(Packet.ReadFloat);
  end;
    Packet.BeginReadBitFields;
  Group.SetDesignTime(Packet.ReadBit);
  Group.FUseArrowAngle := Packet.ReadBit;
  Group.FCircular := Packet.ReadBit;
  Group.CircularBuilded := Packet.ReadBit;
  Packet.EndReadBitFields;
  Group.ApplyExt;
  Result := True;
end;
{ @end $734594 }

{ @routine $7346D8 TXRecordManager_ActionExecuteGroupFormation }
function TXRecordManager.ActionExecuteGroupFormation(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group = nil then Exit;
  Group.SetRandomOffset(Packet.ReadBoolean);
  Group.SetMinX(Packet.ReadFloat);
  Group.SetMinY(Packet.ReadFloat);
  Group.SetOffsetX(Packet.ReadFloat);
  Group.SetOffsetY(Packet.ReadFloat);
  Group.FFormationChanged := False;
  Result := True;
end;
{ @end $7346D8 }

{ @routine $734778 TXRecordManager_ActionExecuteGroupGrid }
function TXRecordManager.ActionExecuteGroupGrid(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
  Format: TXGridFormat;
  Layout: TXGridDefragModes;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group = nil then Exit;
  Group.GameObjectsGrid.SetGridColsChanged(Packet.ReadSmallInt);
  Packet.ReadBuffer(Format, SizeOf(Format));
  Group.GameObjectsGrid.SetGridFormatChanged(Format);
  Group.GameObjectsGrid.MinimumColumns := Packet.ReadSmallInt;
  Group.GameObjectsGrid.MaximumColumns := Packet.ReadSmallInt;
  Packet.ReadBuffer(Layout, SizeOf(Layout));
  Group.GameObjectsGrid.LayoutChanges := Layout;
  Packet.BeginReadBitFields;
  Group.GameObjectsGrid.SetUsePriorities(Packet.ReadBit);
  Group.GameObjectsGrid.FNeedsDefragmentation := Packet.ReadBit;
  Group.GameObjectsGrid.ForceRebuild := Packet.ReadBit;
  Packet.EndReadBitFields;
  Group.GameObjectsGrid.Rebuild;
  Result := True;
end;
{ @end $734778 }

{ @routine $73486C TXRecordManager_ActionExecuteGroupPosition }
function TXRecordManager.ActionExecuteGroupPosition(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
  Position, Direction: TAffineVector;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group = nil then Exit;
  Player.FRandomSeed := Packet.ReadInt24;
  if FOptimizedPackage > 0 then
  begin
    Position := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Direction := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Group.SetDirectCentralPosDir(Position, Direction);
    Position := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Direction := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    Group.SetDirectPosDir(Position, Direction);
    Group.SetAngle(Packet.ReadFloat16(FPackedMinimum, FPackedMaximum));
  end
  else
  begin
    Position := Packet.ReadVector;
    Direction := Packet.ReadVector;
    Group.SetDirectCentralPosDir(Position, Direction);
    Position := Packet.ReadVector;
    Direction := Packet.ReadVector;
    Group.SetDirectPosDir(Position, Direction);
    Group.SetAngle(Packet.ReadFloat);
  end;
  Packet.BeginReadBitFields;
  Group.SetDesignTime(Packet.ReadBit);
  Group.FMakeCollectingPoints := Packet.ReadBit;
  Group.FSmoothPointsStart := Packet.ReadBit;
  Group.FSmoothPointsEnd := Packet.ReadBit;
  Group.FUseArrowAngle := Packet.ReadBit;
  Group.FCircular := Packet.ReadBit;
  Group.CircularBuilded := Packet.ReadBit;
  Group.FPermitWidthReflection := Packet.ReadBit;
  Group.FPermitHeightReflection := Packet.ReadBit;
  Group.FNearestPoint := Packet.ReadBit;
  Group.FAdditingMode := Packet.ReadBit;
  Group.FCCDirToPos := Packet.ReadBit;
  Group.FExtPointsBuild := Packet.ReadBit;
  Packet.EndReadBitFields;
  if FOptimizedPackage > 0 then
  begin
    if Group.FExtPointsBuild then
    begin
      Group.FExtPointsAngle := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
      Group.FExtPointsMinDist := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
      Group.FExtPointsMaxDist := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
    end;
    Group.SetPosition(Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum));
  end
  else
  begin
    if Group.FExtPointsBuild then
    begin
      Group.FExtPointsAngle := Packet.ReadFloat;
      Group.FExtPointsMinDist := Packet.ReadFloat;
      Group.FExtPointsMaxDist := Packet.ReadFloat;
    end;
    Group.SetPosition(Packet.ReadVector);
  end;
  Result := True;
end;
{ @end $73486C }

{ @routine $734B68 TXRecordManager_ActionExecuteGroupAddTrack }
function TXRecordManager.ActionExecuteGroupAddTrack(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group <> nil then
  begin
    Group.AddTrackPosition;
    Result := True;
  end;
end;
{ @end $734B68 }

{ @routine $734B94 TXRecordManager_ActionExecuteGroupClearTrack }
function TXRecordManager.ActionExecuteGroupClearTrack(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group <> nil then
  begin
    Group.ClearTrackPositions;
    Result := True;
  end;
end;
{ @end $734B94 }

{ @routine $734BC0 TXRecordManager_ActionExecuteGroupDeleteTrack }
function TXRecordManager.ActionExecuteGroupDeleteTrack(Packet: TXPackage): Boolean;
var
  Group: TXGroup;
  Player: TXPlayer;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Group <> nil then
  begin
    Group.DeleteTrackPositions(Packet.ReadSmallInt);
    Result := True;
  end;
end;
{ @end $734BC0 }

{ @routine $734BFC TXRecordManager_ActionExecuteGroupStretchBrush }
function TXRecordManager.ActionExecuteGroupStretchBrush(Packet: TXPackage): Boolean;
var
  Name: AnsiString;
  Group: TXGroup;
  Player: TXPlayer;
  Index, Column, Row: Integer;
  Wall: TXCastleWall;
  Block: TXMainWallBlockItem;
begin
  Result := False;
  ActionReadGroup(Packet, Group, Player);
  if Assigned(Group) then
  begin
    if FOptimizedPackage > 0 then
    begin
      Group.FStretchBrushGroupTargetAngle := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
      Group.FStretchBrushGroupTargetPosition := Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum);
    end
    else
    begin
      Group.FStretchBrushGroupTargetAngle := Packet.ReadFloat;
      Group.FStretchBrushGroupTargetPosition := Packet.ReadVector;
    end;
    Group.FStretchBrushGroupCols := Packet.ReadSmallInt;
    Group.FStretchBrushTrackMode := Packet.ReadBoolean;
    Group.FStretchBrushGroupWallMode := Packet.ReadBoolean;
    if Group.FStretchBrushGroupWallMode then
      for Index := 0 to Integer(Packet.ReadSmallInt) - 1 do
      begin
        Name := Packet.ReadShortString;
        if Name = '' then Continue;
        Column := Packet.ReadSmallInt;
        Row := Packet.ReadSmallInt;
        if Index >= Group.GetCountGameObjects then Continue;
        Block := TXWallConstructor(TXProject(FProject).WallConstructor).GetWallBlockByGameObjectCustomName(Name);
        Wall := TXWallConstructor(TXProject(FProject).WallConstructor).GetWallByWallBlock(Block);
        if Assigned(Wall) then
          Group.GetGameObject(Index).FMoveData.FTargetWallCell :=
            Wall.GetGridGameObject(Column, Row);
      end;
    Group.ApplyStretchBrush;
    Result := True;
  end;
end;
{ @end $734BFC }

{ @routine $734DF0 TXRecordManager_ActionExecutePackage }
function TXRecordManager.ActionExecutePackage(Packet: TXPackage): Boolean;
var
  Action: TXRecordManagerAction;
  AllowExecute: Boolean;
begin
  Result := True;
  Packet.SetPosition(0);
  try
    while Packet.ReadBuffer(Action, SizeOf(Action)) do
    begin
      if Assigned(FOnBeforeActionExecute) then
      begin
        AllowExecute := True;
        FOnBeforeActionExecute(Self, Packet, Action, AllowExecute);
        if not AllowExecute then
        begin
          Result := True;
          Exit;
        end;
      end;
      case Action of
        rmaGroupFormation: Result := ActionExecuteGroupFormation(Packet);
        rmaGroupPosition: Result := ActionExecuteGroupPosition(Packet);
        rmaGroupAddTrack: Result := ActionExecuteGroupAddTrack(Packet);
        rmaGroupClearTrack: Result := ActionExecuteGroupClearTrack(Packet);
        rmaGroupDeleteTrack: Result := ActionExecuteGroupDeleteTrack(Packet);
        rmaGroupApply: Result := ActionExecuteGroupApply(Packet);
        rmaGroupApplyEx: Result := ActionExecuteGroupApplyExt(Packet);
        rmaGroupGrid: Result := ActionExecuteGroupGrid(Packet);
        rmaGroupStretchBrush: Result := ActionExecuteGroupStretchBrush(Packet);
        rmaGameObjectPoint: Result := ActionExecuteGameObjectTrackPoint(Packet);
        rmaSynchronization: Result := ActionExecuteSynchronization(Packet);
        rmaPlayerPackage: Result := ActionExecutePackageSynchPlayer(Packet);
        rmaCustomPackage: Result := ActionExecuteCustomPackage(Packet);
      else
        Result := False;
        debug.Assert(False, 'Invalid action id');
      end;
      debug.Assert(Result, 'Invalid action format');
      if not Result then Exit;
    end;
  except
    eLog('OnException: ActionExecutePackage');
    TXProject(FProject).UnlockUpdating;
    Result := False;
    Exit;
  end;
end;
{ @end $734DF0 }

{ @routine $73503C TXRecordManager_ActionExecutePackageSynchPlayer }
function TXRecordManager.ActionExecutePackageSynchPlayer(Packet: TXPackage): Boolean;
var
  X, Z, ArrowAngle: Single;
  Index, ObjectID: Integer;
  GameObject, TargetObject: TXGameObject;
  Flags: TXGameObjectTagUpdates;
begin
  Result := False;
  FRecordedAnimationSeed := Packet.ReadInt24;
  for Index := Packet.ReadInteger - 1 downto 0 do
  begin
    ObjectID := ActionReadGameObject(Packet, GameObject);
    if GameObject = nil then
    begin
      if TXProject(FProject).FProjectMode = pmRun then
        TXProject(FProject).GetGuiBaseControl.DoOnLanInvalidSynch(Self, ObjectID)
      else
        debug.Assert(False, Format('Invalid synch package: unknown gameobject %d', [ObjectID]));
      Packet.ReadBuffer(Flags, SizeOf(Flags));
      Packet.ReadInteger;
      if gotuSTO in Flags then ActionReadGameObject(Packet, TargetObject);
      if gotuSTP in Flags then
      begin
        if FOptimizedPackage > 1 then
        begin
          Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
          Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
        end
        else
        begin
          Packet.ReadFloat;
          Packet.ReadFloat;
        end;
      end;
      if gotuSTA in Flags then Packet.ReadFloat;
    end
    else
    begin
      Packet.ReadBuffer(Flags, SizeOf(Flags));
      GameObject.SetTagStates(Packet.ReadInteger);
      if gotuSTO in Flags then
      begin
        ActionReadGameObject(Packet, TargetObject);
        GameObject.SetStateTargetObject(TargetObject);
      end;
      if gotuSTP in Flags then
      begin
        if FOptimizedPackage > 1 then
        begin
          X := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
          Z := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
        end
        else
        begin
          X := Packet.ReadFloat;
          Z := Packet.ReadFloat;
        end;
        GameObject.SetStateTargetPositionXZ(X, Z);
      end;
      if gotuSTA in Flags then
      begin
        ArrowAngle := Packet.ReadFloat;
        GameObject.SetStateTargetAngleDir(ArrowAngle);
      end;
      GameObject.FStateChanges := Flags - [gotuNeedToRecord] + [gotuTagStates];
    end;
  end;
  Result := True;
end;
{ @end $73503C }

{ @routine $7352B0 TXRecordManager_ActionExecuteSynchronization }
function TXRecordManager.ActionExecuteSynchronization(Packet: TXPackage): Boolean;
var
  Position: TAffineVector;
  GameObject: TXGameObject;
  Group: TXGroup;
  TargetGroup: TXGroup;
  Kind: TXRecordManagerObject;
  Player, TargetPlayer: TXPlayer;
  TargetKind: TXRecordManagerObject;
  Action: TXRecordManagerSynchAction;
  Index: Integer;
  Machine: TXStateMachine;
begin
  Result := False;
  Machine := nil;
  Packet.ReadBuffer(Kind, SizeOf(Kind));
  if Kind = rmoGroup then
  begin
    ActionReadGroup(Packet, Group, Player);
    if Assigned(Group) then Machine := Group.FStateMachine;
    Player.FRandomSeed := Packet.ReadInt24;
    Packet.ReadBuffer(TargetKind, SizeOf(TargetKind));
    if TargetKind = rmoGroup then
    begin
      ActionReadGroup(Packet, TargetGroup, TargetPlayer);
      Group.SetStateTargetObject(TargetGroup);
    end
    else if TargetKind = rmoGameObject then
    begin
      ActionReadGameObject(Packet, GameObject);
      Group.SetStateTargetObject(GameObject);
    end
    else
      Group.SetStateTargetObject(nil);
    if FOptimizedPackage > 0 then
    begin
      Group.FStateTargetPosition.SetAsAffineVector(Packet.ReadPackedVector(FPackedMinimum, FPackedMaximum));
      Group.SetStateTargetAngle(Packet.ReadFloat16(FPackedMinimum, FPackedMaximum));
    end
    else
    begin
      Group.FStateTargetPosition.SetAsAffineVector(Packet.ReadVector);
      Group.SetStateTargetAngle(Packet.ReadFloat);
    end;
  end
  else if Kind = rmoGameObject then
  begin
    ActionReadGameObject(Packet, GameObject);
    if Assigned(GameObject) then
    begin
      Machine := GameObject.GetStateMachine;
      Position[0] := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
      Position[2] := Packet.ReadFloat16(FPackedMinimum, FPackedMaximum);
      TXProject(FProject).TerrainRayCast(Position[0], Position[2], Position[1]);
      Position[1] := Position[1] + 3.25;
      GameObject.SetPositionIgnoreBV(Position);
      GameObject.CoordinateChanged(GameObject.FPosition);
    end
    else
    begin
      Packet.ReadWord;
      Packet.ReadWord;
    end;
  end
  else if Kind = rmoPlayer then
  begin
    ActionReadPlayer(Packet, Player);
    if Assigned(Player) then Machine := Player.FStateMachine;
  end
  else if Kind = rmoGui then
    Machine := TXProject(FProject).GetGuiBaseControl.FStateMachine;
  if not Assigned(Machine) then Exit;
  if not Packet.ReadBuffer(Action, SizeOf(Action)) then Exit;
  while Action <> rmsaNone do
  begin
    if Action = rmsaStackInt then
    begin
      Index := Packet.ReadSmallInt;
      Machine.SetIntValueByInd(Index, Packet.ReadInteger);
    end
    else if Action = rmsaStackFloat then
    begin
      Index := Packet.ReadSmallInt;
      Machine.SetFloatValueByInd(Index, Packet.ReadFloat);
    end
    else if Action = rmsaStackString then
    begin
      Index := Packet.ReadSmallInt;
      { Fixed wire mismatch (S1): ActionRecordSynchStackString writes 2-byte
        Word-prefixed strings via WriteString (same as rmsaRegisterString and
        all existing .rec files), whereas vanilla previously called ReadShortString
        (1-byte length), misaligning the stream by 1 byte on every stack string. }
      Machine.FStack.SetValueByIndex(Index, Packet.ReadString);
    end
    else if Action = rmsaState then
    begin
      if FOptimizedPackage > 0 then
      begin
        Index := Packet.ReadByte;
        if Index = 255 then Index := -1;
      end
      else
        Index := Packet.ReadSmallInt;
      case Kind of
        rmoGroup: Group.ExecuteState(Index);
        rmoPlayer: Player.ExecuteStateByIndex(Index);
        rmoGameObject: GameObject.ExecuteStateByIndex(Index);
        rmoGui: TXProject(FProject).GetGuiBaseControl.ExecuteState(Index);
      end;
    end
    else if Action = rmsaRegisterInt then
    begin
      Index := Packet.ReadByte;
      case Index of
        0: gIntRegister0 := Packet.ReadInteger;
        1: gIntRegister1 := Packet.ReadInteger;
        2: gIntRegister2 := Packet.ReadInteger;
        3: gIntRegister3 := Packet.ReadInteger;
        4: gIntRegister4 := Packet.ReadInteger;
        5: gIntRegister5 := Packet.ReadInteger;
        6: gIntRegister6 := Packet.ReadInteger;
        7: gIntRegister7 := Packet.ReadInteger;
      else
        debug.Assert(False, 'Invalid synch action');
        Exit;
      end;
    end
    else if Action = rmsaRegisterFloat then
    begin
      Index := Packet.ReadByte;
      case Index of
        0: gFloatRegister0 := Packet.ReadFloat;
        1: gFloatRegister1 := Packet.ReadFloat;
        2: gFloatRegister2 := Packet.ReadFloat;
        3: gFloatRegister3 := Packet.ReadFloat;
        4: gFloatRegister4 := Packet.ReadFloat;
        5: gFloatRegister5 := Packet.ReadFloat;
        6: gFloatRegister6 := Packet.ReadFloat;
        7: gFloatRegister7 := Packet.ReadFloat;
      else
        debug.Assert(False, 'Invalid synch action');
        Exit;
      end;
    end
    else if Action = rmsaRegisterString then
    begin
      Index := Packet.ReadByte;
      case Index of
        0: gStringRegister0 := Packet.ReadString;
        1: gStringRegister1 := Packet.ReadString;
        2: gStringRegister2 := Packet.ReadString;
        3: gStringRegister3 := Packet.ReadString;
        4: gStringRegister4 := Packet.ReadString;
        5: gStringRegister5 := Packet.ReadString;
        6: gStringRegister6 := Packet.ReadString;
        7: gStringRegister7 := Packet.ReadString;
      else
        debug.Assert(False, 'Invalid synch action');
        Exit;
      end;
    end
    else
    begin
      debug.Assert(False, 'Invalid synch action');
      Exit;
    end;
    if not Packet.ReadBuffer(Action, SizeOf(Action)) then Exit;
  end;
  Result := True;
end;
{ @end $7352B0 }

{ @routine $7359F0 TXRecordManager_ActionExecuteCustomPackage }
function TXRecordManager.ActionExecuteCustomPackage(Packet: TXPackage): Boolean;
var
  PreviousReader: TXPackage;
  {$IFDEF EDITOR}
  PreviousPosition: Integer;
  {$ENDIF}
  Group: TXGroup;
  Player: TXPlayer;
  Index: Integer;
  GameObject: TXGameObject;
  Tag: TXRecordManagerObject;
  Machine: TXStateMachine;
  Separator: TXRecordManagerCustAction;
begin
  Result := False;
  Machine := nil;
  Packet.ReadBuffer(Tag, SizeOf(Tag));
  if Tag = rmoGroup then
  begin
    ActionReadGroup(Packet, Group, Player);
    if Assigned(Group) then Machine := Group.FStateMachine;
  end
  else if Tag = rmoGameObject then
  begin
    ActionReadGameObject(Packet, GameObject);
    if Assigned(GameObject) then Machine := GameObject.GetStateMachine;
  end
  else if Tag = rmoPlayer then
  begin
    ActionReadPlayer(Packet, Player);
    if Assigned(Player) then Machine := Player.FStateMachine;
  end
  else if Tag = rmoGui then
    Machine := TXProject(FProject).GetGuiBaseControl.FStateMachine
  else if Tag = rmoMap then
    Machine := TXProject(FProject).FMap.StateMachine
  else
    Machine := nil;
  if Machine = nil then Exit;
  if FOptimizedPackage > 0 then
  begin
    Index := Packet.ReadByte;
    if Index = 255 then Index := -1;
  end
  else
    Index := Packet.ReadInteger;
  if (Index < 0) or (Index > Machine.StateCount - 1) then Exit;
  if not Packet.ReadBuffer(Separator, SizeOf(Separator)) or (Separator <> rmcaBegin) then Exit;
  PreviousReader := FCustomReader;
  FCustomReader := Packet;
  {$IFDEF EDITOR}
  try
    PreviousPosition := FCustomReader.FReadPosition;
  {$ENDIF}
    Machine.ExecuteStateByIndex(Index);
  {$IFDEF EDITOR}
  except
    FCustomReader.SetPosition(PreviousPosition);
    if Tag = rmoGroup then
      debug.Assert(Machine, Index, Format('OnException: ActionExecuteCustomPackage(rmoGroup, %s, %s)',
        [Machine.StateNameByIndex(Index), Group.Name]))
    else if Tag = rmoGameObject then
      debug.Assert(Machine, Index, Format('OnException: ActionExecuteCustomPackage(rmoGameObject, %s, %d)',
        [Machine.StateNameByIndex(Index), GameObject.FUniqueID]))
    else if Tag = rmoPlayer then
      debug.Assert(Machine, Index, Format('OnException: ActionExecuteCustomPackage(rmoPlayer, %s, %s)',
        [Machine.StateNameByIndex(Index), Player.FCurrentPlayerName]))
    else if Tag = rmoGui then
      debug.Assert(Machine, Index, Format('OnException: ActionExecuteCustomPackage(rmoGui, %s)',
        [Machine.StateNameByIndex(Index)]))
    else if Tag = rmoMap then
      debug.Assert(Machine, Index, Format('OnException: ActionExecuteCustomPackage(rmoMap, %s)',
        [Machine.StateNameByIndex(Index)]));
  end;
  {$ENDIF}
  FCustomReader := PreviousReader;
  if not Packet.ReadBuffer(Separator, SizeOf(Separator)) or (Separator <> rmcaEnd) then Exit;
  Result := True;
end;
{ @end $7359F0 }

{ @routine $735B64 TXRecordManager_SetGameMode }
procedure TXRecordManager.SetGameMode(Value: TXRecordGameMode);
begin
  FGameMode := Value;
  {$IFDEF FPC}{$IFNDEF LINUX}
  if (Value in [rgmLan, rgmReplay]) or (FMode <> lmNone) then
    BlockLocalSimulationShortcuts
  else
    gSimDecoupleBlocked := False;
  {$ENDIF}{$ENDIF}
end;
{ @end $735B64 }

{ @routine $735B6C TXRecordManager_BeginInitialize }
procedure TXRecordManager.BeginInitialize;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if FReplayRestoringSnapshot then
  begin
    FRecordEnabled := False;
    FQueuedPackages.Clean;
    ClearRequestToDestroy;
    FWriter.MakePackage(1200);
    FParserSelectRecordManager.Clear;
    FReplayPass := rmFrameBegin;
    FCustomReader := nil;
    FCustomMachine := nil;
    FCustomOwner := nil;
    FCustomOwnerKind := rmoNone;
    Exit;
  end;
  ResetReplayScrubberState;
  {$ENDIF}{$ENDIF}
  FRecordEnabled := False;
  FRecordPackages.Clean;
  FQueuedPackages.Clean;
  FWriter.MakePackage(1200);
  FParserSelectRecordManager.Clear;
  FRecordPackagesCursor := 0;
  FRecordedTime := 0;
  FOptimizedPackage := cDefOptimizedPackage;
  FPackedMinimum := cDefOptimizedMinFloat;
  FPackedMaximum := cDefOptimizedMaxFloat;
end;
{ @end $735B6C }

{ @routine $735BE0 TXRecordManager_EndInitialize }
procedure TXRecordManager.EndInitialize;
begin
  FRecordEnabled := FRecordInitializeEnabled;
end;
{ @end $735BE0 }

{ @routine $735BF0 TXRecordManager_Initialize }
procedure TXRecordManager.Initialize;
begin
  BeginInitialize;
  EndInitialize;
end;
{ @end $735BF0 }

{ @routine $735C04 TXRecordManager_LoadFromStream }
procedure TXRecordManager.LoadFromStream(Stream: TStream);
var
  PacketTime: Single;
  Count, Index: Integer;
  Packet: TXPackageWriter;
  {$IFDEF FPC}{$IFNDEF LINUX}
  DummyRecordedTime: Double;
  DummyOpt: Integer;
  DummyMin, DummyMax: Single;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if FReplayRestoringSnapshot then
  begin
    FWriter.MakePackage(1200);
    FParserSelectRecordManager.LoadFromBinStream(Stream);
    Stream.Read(DummyRecordedTime, SizeOf(DummyRecordedTime));
    Stream.Read(DummyOpt, SizeOf(DummyOpt));
    Stream.Read(DummyMin, SizeOf(DummyMin));
    Stream.Read(DummyMax, SizeOf(DummyMax));
    Stream.Seek(Int64(96), soCurrent);
    Stream.Read(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
    begin
      Packet := CreatePackage;
      Stream.Read(PacketTime, SizeOf(PacketTime));
      Packet.ReadDataFromStream(Stream);
      FreePackage(Packet);
    end;
    Exit;
  end;
  {$ENDIF}{$ENDIF}
  FRecordPackages.Clean;
  FWriter.MakePackage(1200);
  FParserSelectRecordManager.LoadFromBinStream(Stream);
  Stream.Read(FRecordedTime, SizeOf(FRecordedTime));
  Stream.Read(FOptimizedPackage, SizeOf(FOptimizedPackage));
  Stream.Read(FPackedMinimum, SizeOf(FPackedMinimum));
  Stream.Read(FPackedMaximum, SizeOf(FPackedMaximum));
  if FPackedMinimum >= FPackedMaximum then
  begin
    FPackedMinimum := cDefOptimizedMinFloat;
    FPackedMaximum := cDefOptimizedMaxFloat;
  end;
  if TXProject(FProject).FCurrentGameMapType = gmtReplay then
  begin
    FPlaybackTime := FRecordedTime;
    FRecordedTime := 0;
  end;
  Stream.Seek(Int64(96), soCurrent);
  Stream.Read(Count, SizeOf(Count));
  for Index := 0 to Count - 1 do
  begin
    Packet := CreatePackage;
    Stream.Read(PacketTime, SizeOf(PacketTime));
    Packet.FRecordedTime := PacketTime;
    Packet.ReadDataFromStream(Stream);
    FRecordPackages.Push(Packet);
  end;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FReplayTotalTime := FPlaybackTime;
  for Index := 0 to FRecordPackages.Count - 1 do
  begin
    Packet := TXPackageWriter(FRecordPackages.Get(Index));
    if (Packet <> nil) and (Packet.FRecordedTime > FReplayTotalTime) then
      FReplayTotalTime := Packet.FRecordedTime;
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $735C04 }

{ @routine $735D44 TXRecordManager_SaveToStream }
procedure TXRecordManager.SaveToStream(Stream: TStream);
var
  Packet: TXPackage;
  PacketTime: Single;
  Index: Integer;
begin
  FParserSelectRecordManager.SaveToBinStream(Stream);
  Stream.Write(FRecordedTime, SizeOf(FRecordedTime));
  Stream.Write(FOptimizedPackage, SizeOf(FOptimizedPackage));
  Stream.Write(FPackedMinimum, SizeOf(FPackedMinimum));
  Stream.Write(FPackedMaximum, SizeOf(FPackedMaximum));
  FillStreamZeroBytes(Stream, 96);
  {$IFDEF FPC}{$IFNDEF LINUX}
  if FReplaySkipPackagesSave then
  begin
    Index := 0;
    Stream.Write(Index, SizeOf(Index));
    Exit;
  end;
  {$ENDIF}{$ENDIF}
  Index := FRecordPackages.Count;
  Stream.Write(Index, SizeOf(Index));
  PacketTime := 0;
  for Index := 0 to FRecordPackages.Count - 1 do
  begin
    Packet := TXPackage(FRecordPackages[Index]);
    PacketTime := Packet.FRecordedTime;
    Stream.Write(PacketTime, SizeOf(PacketTime));
    Packet.WriteDataToStream(Stream);
  end;
end;
{ @end $735D44 }

{ @routine $735E30 TXRecordManager_StorePackage }
function TXRecordManager.StorePackage(Packet: TXPackageWriter): Boolean;
begin
  if Packet.GetSize > 0 then
  begin
    Result := True;
    Packet.FRecordedTime := FRecordedTime;
    FRecordPackages.Push(Packet);
  end
  else
    Result := False;
end;
{ @end $735E30 }

{ @routine $735E68 TXRecordManager_DoLanFramePackage }
procedure TXRecordManager.DoLanFramePackage(Packet: TXPackageWriter);
begin
  FQueuedPackages.Push(Packet);
end;
{ @end $735E68 }

{ @routine $735E74 TXRecordManager_DoLanClientConnect }
procedure TXRecordManager.DoLanClientConnect(Info: TXLanClientInfoBase);
begin
  try
    inherited DoLanClientConnect(Info);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanUserConnect(Self, Info);
  except
    eLog('OnException: DoLanClientConnect');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $735E74 }

{ @routine $735F44 TXRecordManager_DoLanClientDisconnect }
procedure TXRecordManager.DoLanClientDisconnect(Info: TXLanClientInfoBase);
begin
  try
    inherited DoLanClientDisconnect(Info);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanUserDisconnect(Self, Info);
  except
    eLog('OnException: DoLanClientDisconnect');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $735F44 }

{ @routine $736018 TXRecordManager_DoLanClientInfoChanged }
procedure TXRecordManager.DoLanClientInfoChanged(Info: TXLanClientInfoBase);
begin
  try
    inherited DoLanClientInfoChanged(Info);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanClientInfoChanged(Self, Info);
  except
    eLog('OnException: DoLanClientInfoChanged');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $736018 }

{ @routine $7360EC TXRecordManager_DoLanError }
procedure TXRecordManager.DoLanError(Info: TXLanClientInfoBase);
begin
  try
    inherited DoLanError(Info);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanError(Self, Info);
  except
    eLog('OnException: DoLanError');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $7360EC }

{ @routine $7361B4 TXRecordManager_DoLanTerminated }
procedure TXRecordManager.DoLanTerminated(Tag: Integer);
begin
  try
    inherited DoLanTerminated(Tag);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanTerminated(Self, Tag);
  except
    eLog('OnException: DoLanTerminated');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $7361B4 }

{ @routine $736284 TXRecordManager_DoOnChangeServersList }
procedure TXRecordManager.DoOnChangeServersList;
begin
  try
    inherited DoOnChangeServersList;
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanChangeServersList(Self);
  except
    eLog('OnException: DoOnChangeServersList');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $736284 }

{ @routine $736350 TXRecordManager_DoLanOnParserReceive }
procedure TXRecordManager.DoLanOnParserReceive(Info: TXLanClientInfoBase);
begin
  try
    inherited DoLanOnParserReceive(Info);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanParserReceive(Self, Info);
  except
    eLog('OnException: DoLanOnParserReceive');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $736350 }

{ @routine $736424 TXRecordManager_DoLanOnReady }
procedure TXRecordManager.DoLanOnReady;
begin
  try
    inherited DoLanOnReady;
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanReady(Self);
  except
    eLog('OnException: DoLanOnReady');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $736424 }

{ @routine $7364E8 TXRecordManager_DoLanOnGenerate }
procedure TXRecordManager.DoLanOnGenerate;
begin
  try
    inherited DoLanOnGenerate;
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanGenerate(Self);
  except
    eLog('OnException: DoLanOnGenerate');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $7364E8 }

{ @routine $7365B0 TXRecordManager_DoLanOnLoaded }
procedure TXRecordManager.DoLanOnLoaded(Info: TXLanClientInfoBase);
begin
  try
    inherited DoLanOnLoaded(Info);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanLoaded(Self, Info);
  except
    eLog('OnException: DoLanOnLoaded');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $7365B0 }

{ @routine $73667C TXRecordManager_DoLanOnCommand }
procedure TXRecordManager.DoLanOnCommand(Event: TLanEvent);
begin
  try
    inherited DoLanOnCommand(Event);
    if TXProject(FProject).FProjectMode = pmRun then
      TXProject(FProject).GetGuiBaseControl.DoOnLanCommand(Self, Event);
  except
    eLog('OnException: DoLanOnCommand');
    TXProject(FProject).UnlockUpdating;
  end;
end;
{ @end $73667C }

{ @routine $736748 TXRecordManager_GetChecksum }
function TXRecordManager.GetChecksum: AnsiString;
begin
  if FScriptChecksum <> '' then
    Result := FScriptChecksum
  else
    Result := TXProject(FProject).SMLCodeMD5Checksum;
end;
{ @end $736748 }

{ @routine $736774 TXRecordManager_GetRecordPackage }
function TXRecordManager.GetRecordPackage(Index: Integer): TXPackageWriter;
begin
  if (Index >= 0) and (Index < FRecordPackages.Count) then
    Result := TXPackageWriter(FRecordPackages.Get(Index))
  else
    Result := nil;
end;
{ @end $736774 }

{ @routine $7367A0 TXRecordManager_GetRecordPackagesTotalSize }
function TXRecordManager.GetRecordPackagesTotalSize: Integer;
var
  Index: Integer;
begin
  Result := 0;
  for Index := 0 to FRecordPackages.Count - 1 do
    Result := Result + TXPackage(FRecordPackages[Index]).GetSize;
end;
{ @end $7367A0 }

{ @routine $7367D8 TXRecordManager_PublicSrvSendChecksum }
procedure TXRecordManager.PublicSrvSendChecksum;
begin
  inherited PublicSrvSendChecksum;
  TXProject(FProject).SMLCodeChecked;
  eLog(Format('RecordManager: PublicSrvSendChecksum(%s)', [GetChecksum]));
end;
{ @end $7367D8 }

{$IFDEF FPC}{$IFNDEF LINUX}
function TXRecordManager.IsReplayActive: Boolean;
begin
  Result := (FGameMode = rgmReplay) and (FRecordPackages <> nil) and (FRecordPackages.Count > 0);
end;

function TXRecordManager.GetReplayCurrentTime: Double;
begin
  Result := FRecordedTime;
end;

function TXRecordManager.GetReplayTotalTime: Double;
var
  I: Integer;
  Pkt: TXPackage;
begin
  if (FReplayTotalTime <= 0.0) and (FRecordPackages <> nil) and (FRecordPackages.Count > 0) then
  begin
    FReplayTotalTime := FPlaybackTime;
    for I := 0 to FRecordPackages.Count - 1 do
    begin
      Pkt := TXPackage(FRecordPackages.Get(I));
      if (Pkt <> nil) and (Pkt.FRecordedTime > FReplayTotalTime) then
        FReplayTotalTime := Pkt.FRecordedTime;
    end;
  end;
  Result := FReplayTotalTime;
  if FRecordedTime > Result then
    Result := FRecordedTime;
end;

function TXRecordManager.GetReplaySnapshotCount: Integer;
begin
  if FReplayScrubber <> nil then
    Result := FReplayScrubber.Keyframes.Count
  else
    Result := 0;
end;

function TXRecordManager.GetReplaySnapshotMemoryMB: Single;
begin
  if FReplayScrubber <> nil then
    Result := FReplayScrubber.Keyframes.TotalCompressedBytes / (1024.0 * 1024.0)
  else
    Result := 0.0;
end;

function TXRecordManager.GetLastReplayStateHash: QWord;
var
  Cnt: Integer;
  Meta: TKeyframeMetadata;
begin
  Result := 0;
  if FReplayScrubber <> nil then
  begin
    Cnt := FReplayScrubber.Keyframes.Count;
    if (Cnt > 0) and FReplayScrubber.Keyframes.GetMetadata(Cnt - 1, Meta) then
      Result := Meta.StateHash;
  end;
end;

procedure TXRecordManager.SetReplaySpeed(NewSpeed: Single);
begin
  if NewSpeed < 0.25 then NewSpeed := 0.25;
  if NewSpeed > 16.0 then NewSpeed := 16.0;
  FReplaySpeed := NewSpeed;
end;

procedure TXRecordManager.ToggleReplayPause;
begin
  if not IsReplayActive then Exit;
  FReplayPaused := not FReplayPaused;
end;

procedure TXRecordManager.StepReplaySpeedUp;
const
  cPresets: array[0..6] of Single = (0.25, 0.5, 1.0, 2.0, 4.0, 8.0, 16.0);
var
  I: Integer;
begin
  for I := 0 to High(cPresets) do
    if cPresets[I] > FReplaySpeed + 0.01 then
    begin
      FReplaySpeed := cPresets[I];
      Exit;
    end;
  FReplaySpeed := 16.0;
end;

procedure TXRecordManager.StepReplaySpeedDown;
const
  cPresets: array[0..6] of Single = (0.25, 0.5, 1.0, 2.0, 4.0, 8.0, 16.0);
var
  I: Integer;
begin
  for I := High(cPresets) downto 0 do
    if cPresets[I] < FReplaySpeed - 0.01 then
    begin
      FReplaySpeed := cPresets[I];
      Exit;
    end;
  FReplaySpeed := 0.25;
end;

procedure TXRecordManager.EnsureReplayScrubber;
var
  Cfg: TReplayScrubberConfig;
begin
  if FReplayScrubber = nil then
  begin
    Cfg := DefaultReplayScrubberConfig;
    if GetPortSettings^.ReplaySnapshotIntervalSec >= 10 then
      FReplaySnapshotIntervalSec := GetPortSettings^.ReplaySnapshotIntervalSec;
    if FReplaySnapshotIntervalSec >= 10.0 then
      Cfg.KeyframeIntervalSec := FReplaySnapshotIntervalSec;
    FReplayScrubber := TReplayScrubber.Create(Cfg);
  end;
end;

procedure TXRecordManager.ResetReplayScrubberState;
begin
  FReplayPaused := False;
  FReplaySpeed := 1.0;
  FReplayTotalTime := 0.0;
  FReplayLastSnapTime := -1e9;
  FReplayLastSnapWallTick := 0;
  FReplayInitialSnapDone := False;
  FReplayManualSnapRequested := False;
  FReplayFastDynamicSnapshot := False;
  FReplaySeeking := False;
  FReplaySeekTarget := 0.0;
  if FReplayScrubber <> nil then
    FReplayScrubber.Keyframes.Clear(False);
end;

procedure TXRecordManager.RequestManualReplaySnapshot;
begin
  if IsReplayActive and (not FReplayRestoringSnapshot) then
    FReplayManualSnapRequested := True;
end;

procedure TXRecordManager.CaptureReplaySnapshotNow(Pinned: Boolean = False);
var
  MemStream: TMemoryStream;
  Proj: TXProject;
  TickMs: Int64;
  UseFastDynamic: Boolean;
begin
  if (not IsReplayActive) or FReplayRestoringSnapshot or (FProject = nil) then
    Exit;
  EnsureReplayScrubber;
  Proj := TXProject(FProject);
  { Initial t=0 anchor is stored as full snapshot; subsequent snapshots use fast dynamic mode }
  UseFastDynamic := (FReplayScrubber.Keyframes.Count > 0);
  MemStream := TMemoryStream.Create;
  try
    Proj.DisableProgressThreads;
    if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
      Proj.FMap.FWorld.PathDataThreadSuspend;
    try
      FReplaySkipPackagesSave := True;
      FReplayFastDynamicSnapshot := UseFastDynamic;
      try
        Proj.SaveToStreamGameMap(MemStream);
      finally
        FReplayFastDynamicSnapshot := False;
        FReplaySkipPackagesSave := False;
      end;
    finally
      if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
        Proj.FMap.FWorld.PathDataThreadResume;
      Proj.UpdateProgressThreads;
    end;
    if MemStream.Size > 0 then
    begin
      MemStream.Position := 0;
      TickMs := Round(FRecordedTime * 1000.0);
      if TickMs < 0 then TickMs := 0;
      { Zero-copy O(1) handoff to background compression thread (<0.1ms on main thread) }
      if FReplayScrubber.Keyframes.AddKeyframeOwnedStreamAsync(
           TickMs, FRecordedTime, MemStream,
           FRecordPackagesCursor, FRecordedAnimationSeed, 0, Pinned, UseFastDynamic) then
      begin
        FReplayLastSnapTime := FRecordedTime;
        FReplayLastSnapWallTick := SysUtils.GetTickCount64;
      end;
    end;
  finally
    MemStream.Free;
  end;
end;

function TXRecordManager.RestoreReplaySnapshotIndex(SnapIndex: Integer): Boolean;
var
  SnapStream: TMemoryStream;
  Meta: TKeyframeMetadata;
  Proj: TXProject;
  WasCadencerEnabled: Boolean;
begin
  Result := False;
  if (FReplayScrubber = nil) or (FProject = nil) or FReplayRestoringSnapshot then
    Exit;
  SnapStream := TMemoryStream.Create;
  try
    if not FReplayScrubber.Keyframes.ExtractKeyframeToStream(SnapIndex, SnapStream, Meta) then
      Exit;
    SnapStream.Position := 0;
    Proj := TXProject(FProject);
    WasCadencerEnabled := (Proj.FCadencer <> nil) and Proj.FCadencer.Enabled;
    if Proj.FCadencer <> nil then
      Proj.FCadencer.Enabled := False;
    Proj.DisableProgressThreads;
    if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
    begin
      Proj.FMap.FWorld.PathDataThreadSuspend;
      Proj.FMap.FWorld.PathDataThreadClean;
    end;
    FReplayRestoringSnapshot := True;
    FReplayFastDynamicSnapshot := Meta.DynamicOnly;
    try
      ClearRequestToDestroy;
      if Proj.GetSpacePartition <> nil then
        Proj.GetSpacePartition.ClearDestroyList;
      FQueuedPackages.Clean;
      FWriter.MakePackage(1200);
      FReplayPass := rmFrameBegin;
      FCustomReader := nil;
      FCustomMachine := nil;
      FCustomOwner := nil;
      FCustomOwnerKind := rmoNone;

      Result := Proj.LoadFromStreamGameMap(SnapStream, '', True);
      if Result then
      begin
        ClearRequestToDestroy;
        if Proj.GetSpacePartition <> nil then
          Proj.GetSpacePartition.ClearDestroyList;
        FQueuedPackages.Clean;
        if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
          Proj.FMap.FWorld.PathDataThreadClean;
        Proj.FCurrentGameMapType := gmtReplay;
        SetGameMode(rgmReplay);
        FReplayPass := rmFrameBegin;
        FRecordPackagesCursor := Meta.PackageCursor;
        FRecordedTime := Meta.TimeSec;
        FRecordedAnimationSeed := Meta.AnimationSeed;
        AnimationSetRandomKey(Meta.AnimationSeed);
        FRecordEnabled := True;
        FReplayLastSnapTime := Meta.TimeSec;
        FReplayLastSnapWallTick := SysUtils.GetTickCount64;
        if FReplayPaused then
          Proj.SetProgressPauseMode(True);
      end;
    finally
      FReplayFastDynamicSnapshot := False;
      FReplayRestoringSnapshot := False;
      if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
        Proj.FMap.FWorld.PathDataThreadResume;
      Proj.UpdateProgressThreads;
      if Proj.FCadencer <> nil then
        Proj.FCadencer.Enabled := WasCadencerEnabled;
    end;
  finally
    SnapStream.Free;
  end;
end;

procedure TXRecordManager.RequestReplaySeek(TargetSeconds: Double);
var
  TotalSec: Double;
  SnapIdx: Integer;
  Meta: TKeyframeMetadata;
begin
  if (not IsReplayActive) or FReplayRestoringSnapshot then
    Exit;
  TotalSec := GetReplayTotalTime;
  if TargetSeconds < 0.0 then
    TargetSeconds := 0.0
  else if (TotalSec > 0.0) and (TargetSeconds > TotalSec) then
    TargetSeconds := TotalSec;

  EnsureReplayScrubber;

  if TargetSeconds < FRecordedTime then
  begin
    if not FReplayScrubber.Keyframes.FindNearestPrecedingByTime(TargetSeconds, SnapIdx) then
    begin
      if FReplayScrubber.Keyframes.Count > 0 then
        SnapIdx := 0
      else
        SnapIdx := -1;
    end;
    if SnapIdx >= 0 then
    begin
      if RestoreReplaySnapshotIndex(SnapIdx) then
      begin
        if FRecordedTime < TargetSeconds - 0.05 then
        begin
          FReplaySeeking := True;
          FReplaySeekTarget := TargetSeconds;
        end
        else
        begin
          FReplaySeeking := False;
          FReplaySeekTarget := FRecordedTime;
        end;
      end;
    end;
  end
  else
  begin
    if FReplayScrubber.Keyframes.FindNearestPrecedingByTime(TargetSeconds, SnapIdx) and
       FReplayScrubber.Keyframes.GetMetadata(SnapIdx, Meta) and
       (Meta.TimeSec > FRecordedTime + 1.0) then
    begin
      RestoreReplaySnapshotIndex(SnapIdx);
    end;
    if FRecordedTime < TargetSeconds - 0.05 then
    begin
      FReplaySeeking := True;
      FReplaySeekTarget := TargetSeconds;
    end
    else
    begin
      FReplaySeeking := False;
      FReplaySeekTarget := FRecordedTime;
    end;
  end;
end;

procedure TXRecordManager.CancelReplaySeek;
begin
  FReplaySeeking := False;
  FReplaySeekTarget := FRecordedTime;
end;
{$ENDIF}{$ENDIF}

// @unit-initialization $7368C8
// @unit-finalization $736898
initialization
finalization
end.
