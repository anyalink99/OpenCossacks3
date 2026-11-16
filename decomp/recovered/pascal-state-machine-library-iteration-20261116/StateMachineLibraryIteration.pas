unit StateMachineLibraryIteration;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TStateView = class(TObject)
    procedure Slot0; virtual;
    procedure Slot1; virtual;
    procedure Slot2; virtual;
    procedure Slot3; virtual;
    procedure Slot4; virtual;
    procedure Slot5; virtual;
    procedure Slot6; virtual;
    procedure Flush; virtual;
    procedure Compile; virtual;
  end;
  TMachineView = class(TObject)
    Gap004: array[0..3] of Byte;
    CurrentState: TStateView;
    function StateCount: Integer;
    function StateByIndex(Index: Integer): TStateView;
    procedure FlushAll;
    procedure CompileAll;
  end;
  TLibraryView = class(TObject)
    function Count: Integer;
    function Item(Index: Integer): TMachineView;
  end;
  TGlobalManagerView = class(TObject)
    Gap004: array[0..$143] of Byte;
    GlobalValue: Pointer;
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$47] of Byte;
    LibraryManager: TLibraryView;
    GlobalManager: TGlobalManagerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
    ExecContext: TMachineView;
    procedure UpdateGlobal(Value: Pointer; Enabled: Boolean);
  end;
function GetDMScriptRoot: TScriptRootView;
procedure StateMachineLibraryCompile; stdcall;
procedure StateMachineLibraryFlush; stdcall;
procedure StateMachineLoadGlobal; stdcall;
procedure StateMachineReloadGlobal; stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function TLibraryView.Count: Integer;
begin raise Exception.Create('Retained native library count'); end;
function TLibraryView.Item(Index: Integer): TMachineView;
begin raise Exception.Create('Retained native library item'); end;
function TMachineView.StateCount: Integer;
begin raise Exception.Create('Retained native state count'); end;
function TMachineView.StateByIndex(Index: Integer): TStateView;
begin raise Exception.Create('Retained native state item'); end;
procedure TMachineView.FlushAll;
begin raise Exception.Create('Retained native machine flush'); end;
procedure TMachineView.CompileAll;
begin raise Exception.Create('Retained native machine compile'); end;
procedure TScriptRootView.UpdateGlobal(Value: Pointer; Enabled: Boolean);
begin raise Exception.Create('Retained native global update'); end;
procedure TStateView.Slot0; begin end;
procedure TStateView.Slot1; begin end;
procedure TStateView.Slot2; begin end;
procedure TStateView.Slot3; begin end;
procedure TStateView.Slot4; begin end;
procedure TStateView.Slot5; begin end;
procedure TStateView.Slot6; begin end;
procedure TStateView.Flush; begin end;
procedure TStateView.Compile; begin end;

procedure StateMachineLibraryCompile; stdcall;
var Count, Index, StateCount, StateIndex: Integer; Machine: TMachineView;
begin
  Count := GetDMScriptRoot.SubManager.LibraryManager.Count;
  for Index := 0 to Count - 1 do begin
    Machine := GetDMScriptRoot.SubManager.LibraryManager.Item(Index);
    if Machine <> GetDMScriptRoot.ExecContext then Machine.CompileAll
    else begin
      StateCount := Machine.StateCount;
      for StateIndex := 0 to StateCount - 1 do
        if Machine.StateByIndex(StateIndex) <> GetDMScriptRoot.ExecContext.CurrentState then
          Machine.StateByIndex(StateIndex).Compile;
    end;
  end;
end;

procedure StateMachineLibraryFlush; stdcall;
var Count, Index, StateCount, StateIndex: Integer; Machine: TMachineView;
begin
  Count := GetDMScriptRoot.SubManager.LibraryManager.Count;
  for Index := 0 to Count - 1 do begin
    Machine := GetDMScriptRoot.SubManager.LibraryManager.Item(Index);
    if Machine <> GetDMScriptRoot.ExecContext then Machine.FlushAll
    else begin
      StateCount := Machine.StateCount;
      for StateIndex := 0 to StateCount - 1 do
        if Machine.StateByIndex(StateIndex) <> GetDMScriptRoot.ExecContext.CurrentState then
          Machine.StateByIndex(StateIndex).Flush;
    end;
  end;
end;

procedure StateMachineLoadGlobal; stdcall;
var Count, Index, StateCount, StateIndex: Integer; Machine: TMachineView;
begin
  Count := GetDMScriptRoot.SubManager.LibraryManager.Count;
  for Index := 0 to Count - 1 do begin
    Machine := GetDMScriptRoot.SubManager.LibraryManager.Item(Index);
    if Machine <> GetDMScriptRoot.ExecContext then Machine.FlushAll
    else begin
      StateCount := Machine.StateCount;
      for StateIndex := 0 to StateCount - 1 do
        if Machine.StateByIndex(StateIndex) <> GetDMScriptRoot.ExecContext.CurrentState then
          Machine.StateByIndex(StateIndex).Flush;
    end;
  end;
  GetDMScriptRoot.UpdateGlobal(GetDMScriptRoot.SubManager.GlobalManager.GlobalValue, True);
end;

procedure StateMachineReloadGlobal; stdcall;
var Count, Index, StateCount, StateIndex: Integer; Machine: TMachineView;
begin
  Count := GetDMScriptRoot.SubManager.LibraryManager.Count;
  for Index := 0 to Count - 1 do begin
    Machine := GetDMScriptRoot.SubManager.LibraryManager.Item(Index);
    if Machine <> GetDMScriptRoot.ExecContext then Machine.FlushAll
    else begin
      StateCount := Machine.StateCount;
      for StateIndex := 0 to StateCount - 1 do
        if Machine.StateByIndex(StateIndex) <> GetDMScriptRoot.ExecContext.CurrentState then
          Machine.StateByIndex(StateIndex).Flush;
    end;
  end;
  GetDMScriptRoot.UpdateGlobal(GetDMScriptRoot.SubManager.GlobalManager.GlobalValue, True);
end;
end.
