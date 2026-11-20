library StockSupportProbe;

uses
  Windows, Classes, Controls, SysUtils, Contnrs, SyncObjs, Registry, Clipbrd,
  ToolWin;

function ProbeContainers(Objects: TObjectList; Components: TComponentList;
  Queue: TQueue; Stack: TStack; Item: TObject; Component: TComponent;
  Index: Integer): TObject;
begin
  Objects.Insert(0, Item);
  Result := Objects[Index];
  Components.Add(Component);
  Components.Extract(Component);
  Components.Remove(Component);
  Index := Components.IndexOf(Component);
  if Index >= 0 then Result := Components[Index];
  Queue.Push(Item);
  Result := Queue.Peek;
  Result := Queue.Pop;
  Stack.Push(Result);
  Result := Stack.Pop;
end;

function ProbeClipboard(Handle: THandle; Format: Word; const Value: string): string;
var
  Manager: TClipboard;
begin
  Manager := Clipboard;
  Manager.Open;
  try
    Manager.SetAsHandle(Format, Handle);
    if Manager.HasFormat(Format) then Handle := Manager.GetAsHandle(Format);
    Manager.AsText := Value;
    Result := Manager.AsText;
  finally
    Manager.Close;
  end;
end;

function ProbeRegistry(Manager: TRegistry; Key: HKEY; const Section, Value: string): string;
begin
  Manager.RootKey := Key;
  if Manager.OpenKey(Section, False) then
    Result := Manager.ReadString(Value)
  else if Manager.OpenKeyReadOnly(Section) then
    Result := Manager.ReadString(Value)
  else
    Result := '';
end;

function ProbeSynchronization(Event: TEvent; Timeout: Cardinal): TWaitResult;
begin
  Event.SetEvent;
  Result := Event.WaitFor(Timeout);
  Event.ResetEvent;
end;

function ProbeToolDocking(ToolWindow: TToolWindow): TClass;
begin
  ToolWindow.EdgeBorders := [ebLeft, ebTop];
  ToolWindow.EdgeInner := esRaised;
  ToolWindow.EdgeOuter := esLowered;
  Result := TToolDockForm;
end;

function ProbeSupportClass(Index: Integer): TClass;
begin
  case Index of
    0: Result := TObjectList;
    1: Result := TComponentList;
    2: Result := TQueue;
    3: Result := TStack;
    4: Result := TEvent;
    5: Result := TRegistry;
    6: Result := TClipboard;
    else Result := TToolWindow;
  end;
end;

exports ProbeContainers, ProbeClipboard, ProbeRegistry, ProbeSynchronization,
  ProbeToolDocking, ProbeSupportClass;

begin
end.
