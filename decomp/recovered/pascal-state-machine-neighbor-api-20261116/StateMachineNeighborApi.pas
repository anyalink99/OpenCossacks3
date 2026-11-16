unit StateMachineNeighborApi;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TStateRefView = class(TObject)
    Gap004: array[0..$b] of Byte;
    Handle: Integer;
  end;
  TPropsView = class(TObject)
    Gap004: array[0..$23] of Byte;
    StateRef: TStateRefView;
  end;
  TObjectDefView = class(TObject)
    function GetProps: TPropsView;
  end;
  TRaceView = class(TObject)
    function FindObject(const Name: AnsiString): TObjectDefView;
  end;
  TRaceManagerView = class(TObject)
    function FindObject(const RaceName, BaseName: AnsiString): TObjectDefView;
    function GetRaceByIndex(Index: Integer): TRaceView;
  end;
  TMachineView = class(TObject)
    function StateByIndex(Index: Integer): TObject;
    function StateByName(const Name: AnsiString): TObject;
  end;
  TSubManagerView = class(TObject) end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
    function ValidateStateMachineHandle(Handle: Integer): TMachineView;
  end;
function GetDMScriptRoot: TScriptRootView;
function GetRaceManager(SubManager: TSubManagerView): TRaceManagerView;
function StateMachineGetObjSMHandle(const RaceName, BaseName: AnsiString): Integer; stdcall;
function StateMachineGetObjSMHandleByRaceInd(RaceInd: Integer; const BaseName: AnsiString): Integer; stdcall;
function StateMachineGetStateHndByInd(Handle, StateInd: Integer): Integer; stdcall;
function StateMachineGetStateHndByName(Handle: Integer; const StateName: AnsiString): Integer; stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Native root boundary'); end;
function GetRaceManager(SubManager: TSubManagerView): TRaceManagerView;
begin raise Exception.Create('Native manager boundary'); end;
function TScriptRootView.ValidateStateMachineHandle(Handle: Integer): TMachineView;
begin raise Exception.Create('Native handle boundary'); end;
function TMachineView.StateByIndex(Index: Integer): TObject;
begin raise Exception.Create('Native state boundary'); end;
function TMachineView.StateByName(const Name: AnsiString): TObject;
begin raise Exception.Create('Native state boundary'); end;
function TRaceManagerView.FindObject(const RaceName, BaseName: AnsiString): TObjectDefView;
begin raise Exception.Create('Native race boundary'); end;
function TRaceManagerView.GetRaceByIndex(Index: Integer): TRaceView;
begin raise Exception.Create('Native race boundary'); end;
function TRaceView.FindObject(const Name: AnsiString): TObjectDefView;
begin raise Exception.Create('Native race boundary'); end;
function TObjectDefView.GetProps: TPropsView;
begin raise Exception.Create('Native property boundary'); end;

function StateMachineGetObjSMHandle(const RaceName, BaseName: AnsiString): Integer; stdcall;
var Item: TObjectDefView;
begin
  Item := GetRaceManager(GetDMScriptRoot.SubManager).FindObject(RaceName, BaseName);
  if (Item <> nil) and (Item.GetProps <> nil) and (Item.GetProps.StateRef <> nil) then
    Result := Item.GetProps.StateRef.Handle
  else Result := 0;
end;

function StateMachineGetObjSMHandleByRaceInd(RaceInd: Integer; const BaseName: AnsiString): Integer; stdcall;
var Race: TRaceView; Item: TObjectDefView;
begin
  Race := GetRaceManager(GetDMScriptRoot.SubManager).GetRaceByIndex(RaceInd);
  if Race <> nil then begin
    Item := Race.FindObject(BaseName);
    if (Item <> nil) and (Item.GetProps <> nil) and (Item.GetProps.StateRef <> nil) then
      Result := Item.GetProps.StateRef.Handle
    else Result := 0;
  end else Result := 0;
end;

function StateMachineGetStateHndByInd(Handle, StateInd: Integer): Integer; stdcall;
var Machine: TMachineView;
begin
  Machine := GetDMScriptRoot.ValidateStateMachineHandle(Handle);
  if Machine <> nil then Result := Integer(Machine.StateByIndex(StateInd))
  else Result := 0;
end;

function StateMachineGetStateHndByName(Handle: Integer; const StateName: AnsiString): Integer; stdcall;
var Machine: TMachineView;
begin
  Machine := GetDMScriptRoot.ValidateStateMachineHandle(Handle);
  if Machine <> nil then Result := Integer(Machine.StateByName(StateName))
  else Result := 0;
end;
end.
