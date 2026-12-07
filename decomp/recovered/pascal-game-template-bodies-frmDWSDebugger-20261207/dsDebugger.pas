unit dsDebugger;
{ Real unit dsDebugger (the native interface TypeInfo of IDSDebugger at 0x51B664 names it, spelled with a lower-case
  d). SetDebugger/GetDebugger and the IDSDebugger declaration are the accepted DsDebugger.pas of
  pascal-script-diagnostics, unchanged except for the unit name; TWatcherView stays the accepted DsLocations view
  (the native class in this unit segment is TDSWatcher, IDR _Unit185; parameter types do not reach the image). }
interface
uses DsLocations;
type
 IDSDebugger = interface
   procedure EnterProgram(Watcher: TWatcherView);
   procedure SourcePoint(Watcher: TWatcherView);
   procedure LeaveProgram(Watcher: TWatcherView);
 end;
var Debugger: IDSDebugger; { native global 0x902F64, bound by targets.json; the cell is not installed }
procedure SetDebugger(Value: IDSDebugger);
function GetDebugger: IDSDebugger;
implementation
procedure SetDebugger(Value: IDSDebugger);
begin Debugger := Value; end;
function GetDebugger: IDSDebugger;
begin Result := Debugger; end;
end.
