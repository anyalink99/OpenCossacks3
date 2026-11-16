unit DsDebugger;
interface
uses DsLocations;
type
 IDSDebugger = interface
   procedure EnterProgram(Watcher: TWatcherView);
   procedure SourcePoint(Watcher: TWatcherView);
   procedure LeaveProgram(Watcher: TWatcherView);
 end;
var Debugger: IDSDebugger; { retained native global; carrier cell never installed }
procedure SetDebugger(Value: IDSDebugger);
function GetDebugger: IDSDebugger;
implementation
procedure SetDebugger(Value: IDSDebugger);
begin Debugger := Value; end;
function GetDebugger: IDSDebugger;
begin Result := Debugger; end;
end.
