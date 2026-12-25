unit XRecordManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, XStateMachine, XGameObject, XGroup, XLanCommands, XRecordPackage,
  XLan, XPlayer, XLanManager;

type
  TXRecordManager = class;
  TXRecordGameMode = (rgmEdit, rgmReplay, rgmSingle, rgmLan);
  TXRecordMode = (rmFrameBegin, rmFrameEnd);
  TXRecordManagerObject = (rmoNone, rmoGroup, rmoGameObject, rmoPlayer, rmoGui, rmoMap);
  TXRecordManagerCustAction = (rmcaBegin, rmcaEnd);

  { InstanceSize 332 }
  TXRecordManager = class(TXLanManager)
  public
    FRecordMode: TXRecordMode; // +F0
    FGameMode: TXRecordGameMode; // +F1
    FWriter: TXPackageWriter; // +F4
    FLanPackages: TPersistentObjectList; // +F8
    FRecordPackages: TPersistentObjectList; // +FC
    FRecordPackagesCursor: Integer; // +100
    FRecordTime: Double; // +108
    FField0604: array[0..1] of Integer; // +110
    FField0206: TXPackageWriter; // +118
    FCustomMachine: TXStateMachine; // +11C
    FField0203: TObject; // +120
    FField0204: Byte; // +124
    FCustomPackage: TXPackage; // +128
    FRandomKey: Integer; // +12C
    FField0681: Boolean; // +130
    FField0682: Boolean; // +131
    FField0683: Boolean; // +132
    FThreadedSend: Boolean; // +133
    FParserSelectRecordManager: TObject; // +134
    FField0224: TPersistentObjectList; // +138
    FOptimizedPackage: Integer; // +13C
    FField0577: Single; // +140
    FField0576: Single; // +144
    FField0753: string; // +148
    procedure DoLanClientConnect(AClient: TXLanClientInfoBase); override; // @008A1220
    procedure DoLanClientDisconnect(AClient: TXLanClientInfoBase); override; // @008A12F0
    procedure DoLanError(AClient: TXLanClientInfoBase); override; // @008A1498
    procedure DoLanTerminated(AClient: Integer); override; // @008A1560
    procedure DoLanClientInfoChanged(AClient: TXLanClientInfoBase); override; // @008A13C4
    procedure DoOnChangeServersList; override; // @008A1630
    procedure DoLanOnParserReceive(AClient: TXLanClientInfoBase); override; // @008A16FC
    procedure DoLanOnCommand(Code: TLanEvent); override; // @008A1A28
    function GetChecksum: string; override; // @008A1AF4
    constructor Create(AOwner: TObject); override; // @0089CBF4
    procedure PublicSrvSendChecksum; override; // @008A1B84
    procedure DoLanOnReady; override; // @008A17D0
    procedure DoLanOnGenerate; override; // @008A1894
    procedure DoLanOnLoaded(AClient: TXLanClientInfoBase); override; // @008A195C
    procedure DoLanFramePackage(APackageWriter: TXPackageWriter); override; // @008A1214
    destructor Destroy; override; // @0089CD34
    procedure RequestToDestroy(AGameObject: TXGameObject); // @0089CBB4
    procedure DoRequestToDestroy; // @0089CBDC
    procedure ClearRequestToDestroy; // @0089CBE8
    procedure BeginFrame; // @0089CD98
    procedure EndFrame; // @0089CDD0
    function CanProgress: Boolean; // @0089D3F4
    function ActionRecordExecuteStript(Machine: TXStateMachine; Index: Integer): Boolean; // @0089D41C
    function ActionRecordGroupPosition(AGroup: TXGroup; const V: TAffineVector): Boolean; // @0089D4E4
    function ActionRecordGroupAddTrack(AGroup: TXGroup): Boolean; // @0089D858
    function ActionRecordGroupClearTrack(AGroup: TXGroup): Boolean; // @0089D8EC
    function ActionRecordGroupDeleteTrack(AGroup: TXGroup; Index: Integer): Boolean; // @0089D980
    function ActionRecordGroupApply(AGroup: TXGroup): Boolean; // @0089DA34
    function ActionRecordGroupApplyEXT(AGroup: TXGroup): Boolean; // @0089DBE4
    function ActionRecordGroupGrid(AGroup: TXGroup): Boolean; // @0089DD94
    function ActionRecordGroupStretchBrush(AGroup: TXGroup): Boolean; // @0089DF00
    function ActionRecordGroupFormation(AGroup: TXGroup): Boolean; // @0089E12C
    function ActionRecordGameObjectTrackPoint(AObject: TXGameObject): Boolean; // @0089E238
    procedure ActionRecordSynchPlayer; // @0089E3B4
    function ActionRecordBeginCustomPackage(Machine: TXStateMachine; State: Integer): Boolean; // @0089E598
    procedure ActionRecordEndCustomPackage; // @0089E7E4
    function ActionRecordBeginSynch(Machine: TXStateMachine): Boolean; // @0089E830
    procedure ActionRecordEndSynch; // @0089EB70
    procedure ActionRecordSynchStackInt(Index: Integer; Check: Boolean); // @0089EBBC
    procedure ActionRecordSynchStackFloat(Index: Integer; Check: Boolean); // @0089EC30
    procedure ActionRecordSynchStackString(Index: Integer; Check: Boolean); // @0089ECA8
    procedure ActionRecordSynchRegisterFloat(Index: Integer); // @0089ED58
    procedure ActionRecordSynchRegisterInt(Index: Integer); // @0089EE84
    procedure ActionRecordSynchRegisterString(Index: Integer); // @0089EFB8
    procedure ActionRecordSynchState(Index: Integer); // @0089F0EC
    procedure ActionWriteGameObject(APackageWriter: TXPackageWriter; AObject: TXGameObject); // @0089F13C
    procedure ActionWritePlayer(APackageWriter: TXPackageWriter; APlayer: TXPlayer); // @0089F180
    procedure ActionWriteGroup(APackageWriter: TXPackageWriter; AGroup: TXGroup); // @0089F1AC
    function ActionReadGameObject(APackage: TXPackage; var AObject: TXGameObject): Integer; // @0089F1EC
    function ActionReadPlayer(APackage: TXPackage; var APlayer: TXPlayer): Boolean; // @0089F228
    function ActionReadGroup(APackage: TXPackage; var AGroup: TXGroup; var APlayer: TXPlayer): Boolean; // @0089F258
    function ActionExecuteGameObjectTrackPoint(APackage: TXPackage): Boolean; // @0089F2F8
    function ActionExecuteGroupApply(APackage: TXPackage): Boolean; // @0089F458
    function ActionExecuteGroupApplyEXT(APackage: TXPackage): Boolean; // @0089F59C
    function ActionExecuteGroupFormation(APackage: TXPackage): Boolean; // @0089F6E0
    function ActionExecuteGroupGrid(APackage: TXPackage): Boolean; // @0089F780
    function ActionExecuteGroupPosition(APackage: TXPackage): Boolean; // @0089F874
    function ActionExecuteGroupAddTrack(APackage: TXPackage): Boolean; // @0089FB70
    function ActionExecuteGroupClearTrack(APackage: TXPackage): Boolean; // @0089FB9C
    function ActionExecuteGroupDeleteTrack(APackage: TXPackage): Boolean; // @0089FBC8
    function ActionExecuteGroupStretchBrush(APackage: TXPackage): Boolean; // @0089FC04
    function ActionExecutePackage(APackage: TXPackage): Boolean; // @0089FDF8
    function ActionExecutePackageSynchPlayer(APackage: TXPackage): Boolean; // @008A0044
    function ActionExecuteSynchrOnizATIOn(APackage: TXPackage): Boolean; // @008A02B8
    function ActionExecuteCustomPackage(APackage: TXPackage): Boolean; // @008A09F8
    procedure SetGameMode(Value: TXRecordGameMode); // @008A0F10
    procedure BeginInitialize; // @008A0F18
    procedure EndInitialize; // @008A0F8C
    procedure Initialize; // @008A0F9C
    procedure LoadFromStream(Stream: TStream); // @008A0FB0
    procedure SaveToStream(Stream: TStream); // @008A10F0
    function StorePackage(APackageWriter: TXPackageWriter): Boolean; // @008A11DC
    function GetRecordPackage(Index: Integer): TXPackageWriter; // @008A1B20
    function GetRecordPackagesTotalSize: Integer; // @008A1B4C
    property RecordPackage[Index: Integer]: TXPackageWriter read GetRecordPackage; // ?
    property RecordPackagesTotalSize: Integer read GetRecordPackagesTotalSize; // ?
    property CustomMachine: TXStateMachine read FCustomMachine write FCustomMachine; // ?
    property ParserSelectRecordManager: TObject read FParserSelectRecordManager write FParserSelectRecordManager; // ?
    property RecordPackagesCursor: Integer read FRecordPackagesCursor write FRecordPackagesCursor; // ?
    property Writer: TXPackageWriter read FWriter write FWriter; // ?
    property GameMode: TXRecordGameMode write SetGameMode; // ?
  end;


implementation

uses
  XAnimation, XSpacePartition, XProject, XGui, XMap, debug;


procedure TXRecordManager.RequestToDestroy(AGameObject: TXGameObject); {@0089CBB4}
begin
end;

procedure TXRecordManager.DoRequestToDestroy; {@0089CBDC}
begin
end;

procedure TXRecordManager.ClearRequestToDestroy; {@0089CBE8}
begin
end;

constructor TXRecordManager.Create(AOwner: TObject); {@0089CBF4}
begin
end;

destructor TXRecordManager.Destroy; {@0089CD34}
begin
end;

procedure TXRecordManager.BeginFrame; {@0089CD98}
begin
end;

procedure TXRecordManager.EndFrame;
label
  NextLanPackage, NextRecordPackage;
const
  MaxPackageSize = 1200;
var
  I, Count: Integer;
  Package: TXPackage;
  Partition: TXSpacePartition;
  GameObjects: TPersistentObjectList;
  ReuseFreeSlot: Boolean;
  State: TXDWSState;
  Debugger: Boolean;
  GameObject: TXGameObject;
  Breakpoints: TXBreakpoints;
begin
  FRandomKey := AnimationRandomKey;
  if FGameMode = rgmLan then
  begin
    if FMode in [lmOpenServer, lmCloseServer] then
    begin
      for I := 0 to FLanPackages.Count - 1 do
      begin
        Package := TXPackage(FLanPackages.Get(I));
        ActionExecutePackage(Package);
        FreePackage(TXPackageWriter(Package));
      end;
      FLanPackages.Clear;
      ActionRecordSynchPlayer;
      if FThreadedSend then
        SendFramePackageThreaded(FWriter)
      else
        SendFramePackage(FWriter);
      FRecordMode := rmFrameEnd;
    end
    else
    begin
      if StorePackage(FWriter) then
      begin
        if FThreadedSend then
          SendFramePackageThreaded(FWriter)
        else
          SendFramePackage(FWriter);
        FWriter := CreatePackage;
      end;
      FWriter.MakePackage(MaxPackageSize);
    NextLanPackage:
      FRecordMode := rmFrameEnd;
      if FLanPackages.Count > 0 then
      begin
        Package := TXPackage(FLanPackages.Get(0));
        FLanPackages.Delete(0);
        ActionExecutePackage(Package);
        if not StorePackage(TXPackageWriter(Package)) then
          FreePackage(TXPackageWriter(Package));
      end;
    end;
    if StorePackage(FWriter) then
    begin
      FWriter := CreatePackage;
      FWriter.MakePackage(MaxPackageSize);
    end;
  end
  else if FGameMode = rgmSingle then
  begin
    ActionRecordSynchPlayer;
    if StorePackage(FWriter) then
    begin
      FWriter := CreatePackage;
      FWriter.MakePackage(MaxPackageSize);
    end;
    FRecordMode := rmFrameEnd;
  end
  else if FGameMode = rgmReplay then
  begin
  NextRecordPackage:
    FRecordMode := rmFrameEnd;
    if FRecordPackagesCursor < FRecordPackages.Count then
    begin
      Package := TXPackage(FRecordPackages.Get(FRecordPackagesCursor));
      if FRecordTime >= Package.FTime then
      begin
        ActionExecutePackage(Package);
        Inc(FRecordPackagesCursor);
      end;
    end;
  end;
  Partition := TXProject(FProject).SpacePartition;
  Partition.FFreeSlot := 0;
  GameObjects := Partition.FGameObjects;
  ReuseFreeSlot := Partition.FReuseFreeSlot;
  Count := GameObjects.Count;
  try
    for I := Count - 1 downto 0 do
      if GameObjects.List^[I] = nil then
      begin
        if (I > 0) and ReuseFreeSlot then
          Partition.FFreeSlot := I;
      end
      else
      begin
        GameObject := TXGameObject(GameObjects.List^[I]);
        if gotuTagStates in GameObject.FTagUpdates then
        begin
          AnimationSetRandomKey(FRandomKey + I);
          GameObject.TagStatesChangedExecuteState;
          GameObject.FField0638 := GameObject.FField0808;
          if gotuNeedToRecord in GameObject.FTagUpdates then
            GameObject.FTagUpdates := GameObject.FTagUpdates - [gotuTagStates]
          else
            GameObject.FTagUpdates := [];
        end;
      end;
  except
    if GameObject <> nil then
      if _Assert(Format('OnException: EndFrame: TagStatesChangedExecuteState(%d)', [GameObject.FUniqueID])) = mrYes then
      begin
        AnimationSetRandomKey(FRandomKey + I);
        if GameObject.StateMachine <> nil then
          State := TXDWSState(GameObject.StateMachine.States[GameObject.FObjectData.FStateMachineProperty.TagChangedStateIndex])
        else
          State := nil;
        if State <> nil then
        begin
          Debugger := State.Debugger;
          State.Debugger := True;
          if State.FBreakpoints = nil then
          begin
            SetLength(Breakpoints, 1);
            Breakpoints[High(Breakpoints)] := 0;
            State.FBreakpoints := Breakpoints;
          end
          else
            Breakpoints := nil;
          try
            GameObject.TagStatesChangedExecuteState;
          except
          end;
          GameObject.FField0638 := GameObject.FField0808;
          if gotuNeedToRecord in GameObject.FTagUpdates then
            GameObject.FTagUpdates := GameObject.FTagUpdates - [gotuTagStates]
          else
            GameObject.FTagUpdates := [];
          State.Debugger := Debugger;
          if Breakpoints <> nil then
            State.FBreakpoints := nil;
        end;
      end;
  end;
  if FGameMode = rgmReplay then
  begin
    if FRecordPackagesCursor < FRecordPackages.Count then
    begin
      Package := TXPackage(FRecordPackages.Get(FRecordPackagesCursor));
      if FRecordTime >= Package.FTime then
        goto NextRecordPackage;
    end;
  end
  else if FGameMode = rgmLan then
  begin
    if (FMode = lmClient) and (FLanPackages.Count > 0) then
      goto NextLanPackage;
    if (FMode <> lmNone) and TXProject(FProject).SMLCodeChanged then
      PublicSrvSendChecksum;
  end;
  DoRequestToDestroy;
  FRecordMode := rmFrameBegin;
end;

function TXRecordManager.CanProgress: Boolean; {@0089D3F4}
begin
end;

function TXRecordManager.ActionRecordExecuteStript(Machine: TXStateMachine; Index: Integer): Boolean; {@0089D41C}
begin
end;

function TXRecordManager.ActionRecordGroupPosition(AGroup: TXGroup; const V: TAffineVector): Boolean; {@0089D4E4}
begin
end;

function TXRecordManager.ActionRecordGroupAddTrack(AGroup: TXGroup): Boolean; {@0089D858}
begin
end;

function TXRecordManager.ActionRecordGroupClearTrack(AGroup: TXGroup): Boolean; {@0089D8EC}
begin
end;

function TXRecordManager.ActionRecordGroupDeleteTrack(AGroup: TXGroup; Index: Integer): Boolean; {@0089D980}
begin
end;

function TXRecordManager.ActionRecordGroupApply(AGroup: TXGroup): Boolean; {@0089DA34}
begin
end;

function TXRecordManager.ActionRecordGroupApplyEXT(AGroup: TXGroup): Boolean; {@0089DBE4}
begin
end;

function TXRecordManager.ActionRecordGroupGrid(AGroup: TXGroup): Boolean; {@0089DD94}
begin
end;

function TXRecordManager.ActionRecordGroupStretchBrush(AGroup: TXGroup): Boolean; {@0089DF00}
begin
end;

function TXRecordManager.ActionRecordGroupFormation(AGroup: TXGroup): Boolean; {@0089E12C}
begin
end;

function TXRecordManager.ActionRecordGameObjectTrackPoint(AObject: TXGameObject): Boolean; {@0089E238}
begin
end;

procedure TXRecordManager.ActionRecordSynchPlayer; {@0089E3B4}
begin
end;

function TXRecordManager.ActionRecordBeginCustomPackage(Machine: TXStateMachine; State: Integer): Boolean; {@0089E598}
begin
end;

procedure TXRecordManager.ActionRecordEndCustomPackage; {@0089E7E4}
begin
end;

function TXRecordManager.ActionRecordBeginSynch(Machine: TXStateMachine): Boolean; {@0089E830}
begin
end;

procedure TXRecordManager.ActionRecordEndSynch; {@0089EB70}
begin
end;

procedure TXRecordManager.ActionRecordSynchStackInt(Index: Integer; Check: Boolean); {@0089EBBC}
begin
end;

procedure TXRecordManager.ActionRecordSynchStackFloat(Index: Integer; Check: Boolean); {@0089EC30}
begin
end;

procedure TXRecordManager.ActionRecordSynchStackString(Index: Integer; Check: Boolean); {@0089ECA8}
begin
end;

procedure TXRecordManager.ActionRecordSynchRegisterFloat(Index: Integer); {@0089ED58}
begin
end;

procedure TXRecordManager.ActionRecordSynchRegisterInt(Index: Integer); {@0089EE84}
begin
end;

procedure TXRecordManager.ActionRecordSynchRegisterString(Index: Integer); {@0089EFB8}
begin
end;

procedure TXRecordManager.ActionRecordSynchState(Index: Integer); {@0089F0EC}
begin
end;

procedure TXRecordManager.ActionWriteGameObject(APackageWriter: TXPackageWriter; AObject: TXGameObject); {@0089F13C}
begin
end;

procedure TXRecordManager.ActionWritePlayer(APackageWriter: TXPackageWriter; APlayer: TXPlayer); {@0089F180}
begin
end;

procedure TXRecordManager.ActionWriteGroup(APackageWriter: TXPackageWriter; AGroup: TXGroup); {@0089F1AC}
begin
end;

function TXRecordManager.ActionReadGameObject(APackage: TXPackage; var AObject: TXGameObject): Integer; {@0089F1EC}
begin
end;

function TXRecordManager.ActionReadPlayer(APackage: TXPackage; var APlayer: TXPlayer): Boolean; {@0089F228}
begin
end;

function TXRecordManager.ActionReadGroup(APackage: TXPackage; var AGroup: TXGroup; var APlayer: TXPlayer): Boolean; {@0089F258}
begin
end;

function TXRecordManager.ActionExecuteGameObjectTrackPoint(APackage: TXPackage): Boolean; {@0089F2F8}
begin
end;

function TXRecordManager.ActionExecuteGroupApply(APackage: TXPackage): Boolean; {@0089F458}
begin
end;

function TXRecordManager.ActionExecuteGroupApplyEXT(APackage: TXPackage): Boolean; {@0089F59C}
begin
end;

function TXRecordManager.ActionExecuteGroupFormation(APackage: TXPackage): Boolean; {@0089F6E0}
begin
end;

function TXRecordManager.ActionExecuteGroupGrid(APackage: TXPackage): Boolean; {@0089F780}
begin
end;

function TXRecordManager.ActionExecuteGroupPosition(APackage: TXPackage): Boolean; {@0089F874}
begin
end;

function TXRecordManager.ActionExecuteGroupAddTrack(APackage: TXPackage): Boolean; {@0089FB70}
begin
end;

function TXRecordManager.ActionExecuteGroupClearTrack(APackage: TXPackage): Boolean; {@0089FB9C}
begin
end;

function TXRecordManager.ActionExecuteGroupDeleteTrack(APackage: TXPackage): Boolean; {@0089FBC8}
begin
end;

function TXRecordManager.ActionExecuteGroupStretchBrush(APackage: TXPackage): Boolean; {@0089FC04}
begin
end;

function TXRecordManager.ActionExecutePackage(APackage: TXPackage): Boolean; {@0089FDF8}
begin
end;

function TXRecordManager.ActionExecutePackageSynchPlayer(APackage: TXPackage): Boolean; {@008A0044}
begin
end;

function TXRecordManager.ActionExecuteSynchrOnizATIOn(APackage: TXPackage): Boolean; {@008A02B8}
begin
end;

function TXRecordManager.ActionExecuteCustomPackage(APackage: TXPackage): Boolean;
var
  SavedPackage: TXPackage;
  Position: Integer;
  Group: TXGroup;
  Player: TXPlayer;
  State: Integer;
  GameObject: TXGameObject;
  Kind: TXRecordManagerObject;
  Machine: TXStateMachine;
  Action: TXRecordManagerCustAction;
begin
  Result := False;
  APackage.ReadBuffer(Kind, SizeOf(Kind));
  if Kind = rmoGroup then
  begin
    ActionReadGroup(APackage, Group, Player);
    if Group <> nil then
      Machine := Group.FStateMachine;
  end
  else if Kind = rmoGameObject then
  begin
    ActionReadGameObject(APackage, GameObject);
    if GameObject <> nil then
      Machine := GameObject.StateMachine;
  end
  else if Kind = rmoPlayer then
  begin
    ActionReadPlayer(APackage, Player);
    if Player <> nil then
      Machine := Player.FStateMachine;
  end
  else if Kind = rmoGui then
    Machine := TXProject(FProject).GuiBaseControl.FStateMachine
  else if Kind = rmoMap then
    Machine := TXProject(FProject).FMap.FStateMachine
  else
    Machine := nil;
  if Machine <> nil then
  begin
    if FOptimizedPackage > 0 then
    begin
      State := APackage.ReadByte;
      if State = 255 then
        State := -1;
    end
    else
      State := APackage.ReadInteger;
    if (State >= 0) and (State <= Machine.StateCount - 1) then
      if APackage.ReadBuffer(Action, SizeOf(Action)) and (Action = rmcaBegin) then
      begin
        SavedPackage := FCustomPackage;
        FCustomPackage := APackage;
        try
          Position := FCustomPackage.FReadPosition;
          Machine.ExecuteStateByIndex(State);
        except
          FCustomPackage.SetPosition(Position);
          if Kind = rmoGroup then
            Assert(Machine, State, Format('OnException: ActionExecuteCustomPackage(rmoGroup, %s, %s)', [Machine.StateNameByIndex(State), Group.FName]))
          else if Kind = rmoGameObject then
            Assert(Machine, State, Format('OnException: ActionExecuteCustomPackage(rmoGameObject, %s, %d)', [Machine.StateNameByIndex(State), GameObject.FUniqueID]))
          else if Kind = rmoPlayer then
            Assert(Machine, State, Format('OnException: ActionExecuteCustomPackage(rmoPlayer, %s, %s)', [Machine.StateNameByIndex(State), Player.FName]))
          else if Kind = rmoGui then
            Assert(Machine, State, Format('OnException: ActionExecuteCustomPackage(rmoGui, %s)', [Machine.StateNameByIndex(State)]))
          else if Kind = rmoMap then
            Assert(Machine, State, Format('OnException: ActionExecuteCustomPackage(rmoMap, %s)', [Machine.StateNameByIndex(State)]));
        end;
        FCustomPackage := SavedPackage;
        if APackage.ReadBuffer(Action, SizeOf(Action)) and (Action = rmcaEnd) then
          Result := True;
      end;
  end;
end;

procedure TXRecordManager.SetGameMode(Value: TXRecordGameMode); {@008A0F10}
begin
end;

procedure TXRecordManager.BeginInitialize; {@008A0F18}
begin
end;

procedure TXRecordManager.EndInitialize; {@008A0F8C}
begin
end;

procedure TXRecordManager.Initialize; {@008A0F9C}
begin
end;

procedure TXRecordManager.LoadFromStream(Stream: TStream); {@008A0FB0}
begin
end;

procedure TXRecordManager.SaveToStream(Stream: TStream); {@008A10F0}
begin
end;

function TXRecordManager.StorePackage(APackageWriter: TXPackageWriter): Boolean; {@008A11DC}
begin
end;

procedure TXRecordManager.DoLanFramePackage(APackageWriter: TXPackageWriter); {@008A1214}
begin
end;

procedure TXRecordManager.DoLanClientConnect(AClient: TXLanClientInfoBase); {@008A1220}
begin
end;

procedure TXRecordManager.DoLanClientDisconnect(AClient: TXLanClientInfoBase); {@008A12F0}
begin
end;

procedure TXRecordManager.DoLanClientInfoChanged(AClient: TXLanClientInfoBase); {@008A13C4}
begin
end;

procedure TXRecordManager.DoLanError(AClient: TXLanClientInfoBase); {@008A1498}
begin
end;

procedure TXRecordManager.DoLanTerminated(AClient: Integer); {@008A1560}
begin
end;

procedure TXRecordManager.DoOnChangeServersList; {@008A1630}
begin
end;

procedure TXRecordManager.DoLanOnParserReceive(AClient: TXLanClientInfoBase); {@008A16FC}
begin
end;

procedure TXRecordManager.DoLanOnReady; {@008A17D0}
begin
end;

procedure TXRecordManager.DoLanOnGenerate; {@008A1894}
begin
end;

procedure TXRecordManager.DoLanOnLoaded(AClient: TXLanClientInfoBase); {@008A195C}
begin
end;

procedure TXRecordManager.DoLanOnCommand(Code: TLanEvent); {@008A1A28}
begin
end;

function TXRecordManager.GetChecksum: string; {@008A1AF4}
begin
end;

function TXRecordManager.GetRecordPackage(Index: Integer): TXPackageWriter; {@008A1B20}
begin
end;

function TXRecordManager.GetRecordPackagesTotalSize: Integer; {@008A1B4C}
begin
end;

procedure TXRecordManager.PublicSrvSendChecksum; {@008A1B84}
begin
end;

end.
