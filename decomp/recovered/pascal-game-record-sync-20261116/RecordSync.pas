unit RecordSync;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TVariableListView = class(TObject)
    function FindByName(const Name: AnsiString): Integer;
  end;
  TExecContextView = class(TObject)
    Gap004: array[0..7] of Byte;
    CurrentState: Pointer;
    Gap010: array[0..7] of Byte;
    Variables: TVariableListView;
    function FindStateByName(const Name: AnsiString): Pointer;
  end;
  TTaggedHandleView = class(TObject)
    Gap004: array[0..$13] of Byte;
    SyncContext: Pointer;
  end;
  TGameObjectView = class(TObject)
    function GetSyncContext: Pointer;
  end;
  TPlayerView = class(TObject)
    Gap004: array[0..$1f] of Byte;
    StateMachine: Pointer;
  end;
  TRecordManagerView = class(TObject)
    procedure BeginSync(Context: Pointer);
    procedure RecordState(State: Pointer);
    procedure RecordFloat(Index: Integer; TestChanges: Boolean);
    procedure RecordInt(Index: Integer; TestChanges: Boolean);
    procedure RecordString(Index: Integer; TestChanges: Boolean);
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$67] of Byte;
    RecordManager: TRecordManagerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
    ExecContext: TExecContextView;
    function ResolveTaggedHandle(Handle: Integer): TTaggedHandleView;
    function ValidateGameObjectHandle(Handle: Integer): TGameObjectView;
    function ValidatePlayerHandle(Handle: Integer): TPlayerView;
  end;

function GetDMScriptRoot: TScriptRootView;
procedure RecordSynchStackFloatByName(const Name: AnsiString); stdcall;
procedure RecordSynchStackFloatByNameTestChanges(const Name: AnsiString); stdcall;
procedure RecordSynchStackIntByName(const Name: AnsiString); stdcall;
procedure RecordSynchStackIntByNameTestChanges(const Name: AnsiString); stdcall;
procedure RecordSynchStackStringByName(const Name: AnsiString); stdcall;
procedure RecordSynchStackStringByNameTestChanges(const Name: AnsiString); stdcall;
procedure RecordSynchState(const Name: AnsiString); stdcall;
procedure RecordSynchBeginByHandle(Handle: Integer); stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
function TVariableListView.FindByName(const Name: AnsiString): Integer;
begin raise Exception.Create('Retained native boundary'); end;
function TExecContextView.FindStateByName(const Name: AnsiString): Pointer;
begin raise Exception.Create('Retained native boundary'); end;
function TGameObjectView.GetSyncContext: Pointer;
begin raise Exception.Create('Retained native boundary'); end;
procedure TRecordManagerView.BeginSync(Context: Pointer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TRecordManagerView.RecordState(State: Pointer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TRecordManagerView.RecordFloat(Index: Integer; TestChanges: Boolean);
begin raise Exception.Create('Retained native boundary'); end;
procedure TRecordManagerView.RecordInt(Index: Integer; TestChanges: Boolean);
begin raise Exception.Create('Retained native boundary'); end;
procedure TRecordManagerView.RecordString(Index: Integer; TestChanges: Boolean);
begin raise Exception.Create('Retained native boundary'); end;
function TScriptRootView.ResolveTaggedHandle(Handle: Integer): TTaggedHandleView;
begin raise Exception.Create('Retained native boundary'); end;
function TScriptRootView.ValidateGameObjectHandle(Handle: Integer): TGameObjectView;
begin raise Exception.Create('Retained native boundary'); end;
function TScriptRootView.ValidatePlayerHandle(Handle: Integer): TPlayerView;
begin raise Exception.Create('Retained native boundary'); end;

procedure RecordSynchStackFloatByName(const Name: AnsiString); stdcall;
var Index: Integer;
begin
  Index:=GetDMScriptRoot.ExecContext.Variables.FindByName(Name);
  GetDMScriptRoot.SubManager.RecordManager.RecordFloat(Index,False);
end;
procedure RecordSynchStackFloatByNameTestChanges(const Name: AnsiString); stdcall;
var Index: Integer;
begin
  Index:=GetDMScriptRoot.ExecContext.Variables.FindByName(Name);
  GetDMScriptRoot.SubManager.RecordManager.RecordFloat(Index,True);
end;
procedure RecordSynchStackIntByName(const Name: AnsiString); stdcall;
var Index: Integer;
begin
  Index:=GetDMScriptRoot.ExecContext.Variables.FindByName(Name);
  GetDMScriptRoot.SubManager.RecordManager.RecordInt(Index,False);
end;
procedure RecordSynchStackIntByNameTestChanges(const Name: AnsiString); stdcall;
var Index: Integer;
begin
  Index:=GetDMScriptRoot.ExecContext.Variables.FindByName(Name);
  GetDMScriptRoot.SubManager.RecordManager.RecordInt(Index,True);
end;
procedure RecordSynchStackStringByName(const Name: AnsiString); stdcall;
var Index: Integer;
begin
  Index:=GetDMScriptRoot.ExecContext.Variables.FindByName(Name);
  GetDMScriptRoot.SubManager.RecordManager.RecordString(Index,False);
end;
procedure RecordSynchStackStringByNameTestChanges(const Name: AnsiString); stdcall;
var Index: Integer;
begin
  Index:=GetDMScriptRoot.ExecContext.Variables.FindByName(Name);
  GetDMScriptRoot.SubManager.RecordManager.RecordString(Index,True);
end;

procedure RecordSynchState(const Name: AnsiString); stdcall;
var State: Pointer;
begin
  if Pointer(Name)=nil then State:=GetDMScriptRoot.ExecContext.CurrentState
  else State:=GetDMScriptRoot.ExecContext.FindStateByName(Name);
  GetDMScriptRoot.SubManager.RecordManager.RecordState(State);
end;

procedure RecordSynchBeginByHandle(Handle: Integer); stdcall;
var Tagged: TTaggedHandleView; GameObject: TGameObjectView; Player: TPlayerView;
begin
  Tagged:=GetDMScriptRoot.ResolveTaggedHandle(Handle);
  if Tagged<>nil then
    GetDMScriptRoot.SubManager.RecordManager.BeginSync(Tagged.SyncContext)
  else begin
    GameObject:=GetDMScriptRoot.ValidateGameObjectHandle(Handle);
    if GameObject<>nil then
      GetDMScriptRoot.SubManager.RecordManager.BeginSync(GameObject.GetSyncContext)
    else begin
      Player:=GetDMScriptRoot.ValidatePlayerHandle(Handle);
      if Player<>nil then
        GetDMScriptRoot.SubManager.RecordManager.BeginSync(Player.StateMachine);
    end;
  end;
end;
end.
