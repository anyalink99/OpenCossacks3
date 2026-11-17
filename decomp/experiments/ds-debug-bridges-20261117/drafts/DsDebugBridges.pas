unit DsDebugBridges;
interface
uses DsLocations,DsDebugger,DsWatcherConstruction;
procedure DebugPoint(const Block:TBlockView;Frame:Pointer;Line,Column:Integer);stdcall;
procedure DebugEnter(const Block:TBlockView;Frame:Pointer);stdcall;
procedure DebugLeave(const Block:TBlockView;Frame:Pointer);stdcall;
implementation
procedure DebugPoint(const Block:TBlockView;Frame:Pointer;Line,Column:Integer);stdcall;
var Watcher:TWatcherFactory;
begin
 if GetDebugger<>nil then begin
  Watcher:=TWatcherFactory.CreateWatcher(Block,Frame,Line,Column);
  try GetDebugger.SourcePoint(TWatcherView(Watcher));
  finally Watcher.Free;end;
 end;
end;
procedure DebugEnter(const Block:TBlockView;Frame:Pointer);stdcall;
var Watcher:TWatcherFactory;
begin
 if GetDebugger<>nil then begin
  Watcher:=TWatcherFactory.CreateWatcher(Block,Frame,0,0);
  try GetDebugger.EnterProgram(TWatcherView(Watcher));
  finally Watcher.Free;end;
 end;
end;
procedure DebugLeave(const Block:TBlockView;Frame:Pointer);stdcall;
var Watcher:TWatcherFactory;
begin
 if GetDebugger<>nil then begin
  Watcher:=TWatcherFactory.CreateWatcher(Block,Frame,0,0);
  try GetDebugger.LeaveProgram(TWatcherView(Watcher));
  finally Watcher.Free;end;
 end;
end;
end.
