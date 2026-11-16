unit StateMachineHandles;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TStateMachineView = class(TObject)
    Gap004: array[0..11] of Byte;
    OwnerTag: Pointer;
    Gap014: array[0..3] of Byte;
    Variables: TObject;
    Args: TObject;
    procedure Clear;
    procedure ClearStates;
    function StateIndexByName(const Name: AnsiString): Integer;
    procedure ExecuteState(const Name: AnsiString);
  end;
  TVariablesView = class(TObject)
    procedure Clear;
  end;
  TArgsView = class(TObject)
    function Count: Integer;
    function DataByIndex(Index: Integer): Pointer;
    function IndexByKey(const Key: AnsiString; Size: Integer): Integer;
  end;
  TStateRuntimeView = class(TObject)
    function ByHandle(Handle: Integer): TStateMachineView;
  end;

function StateRuntime: TStateRuntimeView;
procedure StateMachineClear(Handle: Integer); stdcall;
procedure StateMachineClearStates(Handle: Integer); stdcall;
procedure StateMachineClearVariables(Handle: Integer); stdcall;
function StateMachineGetArgsCount(Handle: Integer): Integer; stdcall;
function StateMachineGetArgDataByInd(Handle, Index: Integer): Pointer; stdcall;
function StateMachineGetArgIndByKey(Handle: Integer; const Key: AnsiString; Size: Integer): Integer; stdcall;
function StateMachineGetStateIndByName(Handle: Integer; const Name: AnsiString): Integer; stdcall;
procedure StateMachineExecuteState(Handle: Integer; const Name: AnsiString; TagHandle: Integer); stdcall;

implementation
uses SysUtils;

function StateRuntime: TStateRuntimeView;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TStateRuntimeView.ByHandle(Handle: Integer): TStateMachineView;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateMachineView.Clear;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateMachineView.ClearStates;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TStateMachineView.StateIndexByName(const Name: AnsiString): Integer;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateMachineView.ExecuteState(const Name: AnsiString);
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TVariablesView.Clear;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TArgsView.Count: Integer;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TArgsView.DataByIndex(Index: Integer): Pointer;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TArgsView.IndexByKey(const Key: AnsiString; Size: Integer): Integer;
begin raise Exception.Create('Retained native boundary; not installed source'); end;

procedure StateMachineClear(Handle: Integer); stdcall;
var Machine: TStateMachineView; SavedOwner: Pointer;
begin
  Machine := TStateMachineView(Handle);
  SavedOwner := Machine.OwnerTag;
  Machine.Clear;
  Machine.OwnerTag := SavedOwner;
end;

procedure StateMachineClearStates(Handle: Integer); stdcall;
var Machine: TStateMachineView; SavedOwner: Pointer;
begin
  Machine := TStateMachineView(Handle);
  SavedOwner := Machine.OwnerTag;
  Machine.ClearStates;
  Machine.OwnerTag := SavedOwner;
end;

procedure StateMachineClearVariables(Handle: Integer); stdcall;
var Machine: TStateMachineView; SavedOwner: Pointer;
begin
  Machine := TStateMachineView(Handle);
  SavedOwner := Machine.OwnerTag;
  TVariablesView(Machine.Variables).Clear;
  Machine.OwnerTag := SavedOwner;
end;

function StateMachineGetArgsCount(Handle: Integer): Integer; stdcall;
var Machine: TStateMachineView;
begin
  Machine := StateRuntime.ByHandle(Handle);
  if (Machine <> nil) and (Machine.Args <> nil) then
    Result := TArgsView(Machine.Args).Count
  else Result := 0;
end;

function StateMachineGetArgDataByInd(Handle, Index: Integer): Pointer; stdcall;
var Machine: TStateMachineView;
begin
  Machine := StateRuntime.ByHandle(Handle);
  if (Machine <> nil) and (Machine.Args <> nil) then
    Result := TArgsView(Machine.Args).DataByIndex(Index)
  else Result := nil;
end;

function StateMachineGetArgIndByKey(Handle: Integer; const Key: AnsiString; Size: Integer): Integer; stdcall;
var Machine: TStateMachineView;
begin
  Machine := StateRuntime.ByHandle(Handle);
  if (Machine <> nil) and (Machine.Args <> nil) then
    Result := TArgsView(Machine.Args).IndexByKey(Key,Size)
  else Result := -1;
end;

function StateMachineGetStateIndByName(Handle: Integer; const Name: AnsiString): Integer; stdcall;
var Machine: TStateMachineView;
begin
  Machine := StateRuntime.ByHandle(Handle);
  if Machine <> nil then Result := Machine.StateIndexByName(Name)
  else Result := -1;
end;

procedure StateMachineExecuteState(Handle: Integer; const Name: AnsiString; TagHandle: Integer); stdcall;
var Machine: TStateMachineView; SavedOwner: Pointer;
begin
  Machine := StateRuntime.ByHandle(Handle);
  if Machine <> nil then begin
    SavedOwner := Machine.OwnerTag;
    Machine.OwnerTag := Pointer(TagHandle);
    Machine.ExecuteState(Name);
    Machine.OwnerTag := SavedOwner;
  end;
end;
end.
