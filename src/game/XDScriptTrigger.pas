unit XDScriptTrigger;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses OSWSerializer, dsUnit, XDMScript, XTrigger;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6C5804

function DScriptGetTriggerManagerEnabled: Boolean; stdcall; // @addr $6C5D78
procedure DScriptSetTriggerManagerEnabled(enabled: Boolean); stdcall; // @addr $6C5D98
function DScriptGetTriggerEnabled(const name: AnsiString): Boolean; stdcall; // @addr $6C5DC0
procedure DScriptSetTriggerEnabled(const name: AnsiString; enabled: Boolean); stdcall; // @addr $6C5DF8
procedure DScriptTriggerManagerDoRun; stdcall; // @addr $6C5E30
procedure DScriptTriggerManagerClear; stdcall; // @addr $6C5E50
procedure DScriptTriggerManagerAdd(const name: AnsiString); stdcall; // @addr $6C5E70
procedure DScriptTriggerManagerEventAdd(const triggername, eventname: AnsiString; starttime, endtime, period: Single; eventtype, eventmode: Integer; const oneventstate: AnsiString; enabled: Boolean); stdcall; // @addr $6C5EA4
function DScriptGetTriggerManagerStateMachineHandle(const triggername: AnsiString): Integer; stdcall; // @addr $6C5F4C
procedure DScriptTriggerManagerSaveToBinFile(const filename: AnsiString); stdcall; // @addr $6C5F84
procedure DScriptTriggerManagerLoadFromBinFile(const filename: AnsiString); stdcall; // @addr $6C5FAC
procedure DScriptTriggerManagerSaveToTextFile(const filename: AnsiString); stdcall; // @addr $6C5FD4
procedure DScriptTriggerManagerLoadFromTextFile(const filename: AnsiString); stdcall; // @addr $6C5FFC
procedure DScriptTriggerManagerFromParserStruct(const parser: Integer); stdcall; // @addr $6C6024
procedure DScriptTriggerManagerToParserStruct(const parser: Integer); stdcall; // @addr $6C604C

implementation

{$IFDEF CPUX86_64}
{$IFDEF FPC}
uses XScriptHandleTable;
{$ENDIF}
{$ENDIF}

function TriggerObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{ @routine $6C5804 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function GetTriggerManagerEnabled(): Boolean', @DScriptGetTriggerManagerEnabled);
  ScriptUnit.CreateFunction('procedure SetTriggerManagerEnabled(enabled: Boolean)', @DScriptSetTriggerManagerEnabled);
  ScriptUnit.CreateFunction(' function GetTriggerEnabled(const name: String): Boolean', @DScriptGetTriggerEnabled);
  ScriptUnit.CreateFunction('procedure SetTriggerEnabled(const name: String; enabled: Boolean)', @DScriptSetTriggerEnabled);
  ScriptUnit.CreateFunction('procedure TriggerManagerDoRun', @DScriptTriggerManagerDoRun);
  ScriptUnit.CreateFunction('procedure TriggerManagerClear', @DScriptTriggerManagerClear);
  ScriptUnit.CreateFunction('procedure TriggerManagerAdd(const name: String)', @DScriptTriggerManagerAdd);
  ScriptUnit.CreateFunction('procedure TriggerManagerEventAdd(const triggername, eventname : String; starttime, endtime, period : Float; eventtype, eventmode : Integer; const oneventstate : String; enabled : Boolean)', @DScriptTriggerManagerEventAdd);
  ScriptUnit.CreateFunction(' function GetTriggerManagerStateMachineHandle(const triggername : String) : Integer', @DScriptGetTriggerManagerStateMachineHandle);
  ScriptUnit.CreateFunction('procedure TriggerManagerSaveToBinFile(const filename : String)', @DScriptTriggerManagerSaveToBinFile);
  ScriptUnit.CreateFunction('procedure TriggerManagerLoadFromBinFile(const filename : String)', @DScriptTriggerManagerLoadFromBinFile);
  ScriptUnit.CreateFunction('procedure TriggerManagerSaveToTextFile(const filename : String)', @DScriptTriggerManagerSaveToTextFile);
  ScriptUnit.CreateFunction('procedure TriggerManagerLoadFromTextFile(const filename : String)', @DScriptTriggerManagerLoadFromTextFile);
  ScriptUnit.CreateFunction('procedure TriggerManagerFromParserStruct(const parser : Integer)', @DScriptTriggerManagerFromParserStruct);
  ScriptUnit.CreateFunction('procedure TriggerManagerToParserStruct(const parser : Integer)', @DScriptTriggerManagerToParserStruct);
  Result := True;
end;
{ @end $6C5804 }

{ @routine $6C5D78 DScriptGetTriggerManagerEnabled }
function DScriptGetTriggerManagerEnabled: Boolean; stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    Result := DMScript.GetTriggerManager.FEnabled
  else
    Result := False;
end;
{ @end $6C5D78 }

{ @routine $6C5D98 DScriptSetTriggerManagerEnabled }
procedure DScriptSetTriggerManagerEnabled(enabled: Boolean); stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    DMScript.GetTriggerManager.SetEnabled(enabled);
end;
{ @end $6C5D98 }

{ @routine $6C5DC0 DScriptGetTriggerEnabled }
function DScriptGetTriggerEnabled(const name: AnsiString): Boolean; stdcall;
var
  Trigger: TXTrigger;
begin
  if DMScript.GetTriggerManager <> nil then
    Trigger := DMScript.GetTriggerManager.TriggerByName(name)
  else
    Trigger := nil;
  if Trigger <> nil then
    Result := Trigger.FEnabled
  else
    Result := False;
end;
{ @end $6C5DC0 }

{ @routine $6C5DF8 DScriptSetTriggerEnabled }
procedure DScriptSetTriggerEnabled(const name: AnsiString; enabled: Boolean); stdcall;
var
  Trigger: TXTrigger;
begin
  if DMScript.GetTriggerManager <> nil then
    Trigger := DMScript.GetTriggerManager.TriggerByName(name)
  else
    Trigger := nil;
  if Trigger <> nil then
    Trigger.FEnabled := enabled;
end;
{ @end $6C5DF8 }

{ @routine $6C5E30 DScriptTriggerManagerDoRun }
procedure DScriptTriggerManagerDoRun; stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    DMScript.GetTriggerManager.DoRun;
end;
{ @end $6C5E30 }

{ @routine $6C5E50 DScriptTriggerManagerClear }
procedure DScriptTriggerManagerClear; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  I: Integer;
  Trigger: TXTrigger;
{$ENDIF}{$ENDIF}
begin
  if DMScript.GetTriggerManager <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    for I := DMScript.GetTriggerManager.Count - 1 downto 0 do
    begin
      Trigger := DMScript.GetTriggerManager.GetTrigger(I);
      if Trigger <> nil then
      begin
        ScriptUnregisterObj(Trigger.FStateMachine);
        ScriptUnregisterObj(Trigger);
      end;
    end;
    {$ENDIF}{$ENDIF}
    DMScript.GetTriggerManager.Clear;
  end;
end;
{ @end $6C5E50 }

{ @routine $6C5E70 DScriptTriggerManagerAdd }
procedure DScriptTriggerManagerAdd(const name: AnsiString); stdcall;
var
  Trigger: TXTrigger;
begin
  if DMScript.GetTriggerManager <> nil then
  begin
    Trigger := DMScript.GetTriggerManager.Add;
    Trigger.FName := name;
  end;
end;
{ @end $6C5E70 }

{ @routine $6C5EA4 DScriptTriggerManagerEventAdd }
procedure DScriptTriggerManagerEventAdd(const triggername, eventname: AnsiString; starttime, endtime, period: Single; eventtype, eventmode: Integer; const oneventstate: AnsiString; enabled: Boolean); stdcall;
var
  Trigger: TXTrigger;
  Event: TXTriggerEvent;
begin
  if DMScript.GetTriggerManager <> nil then
  begin
    Trigger := DMScript.GetTriggerManager.TriggerByName(triggername);
    if Trigger = nil then
    begin
      Trigger := DMScript.GetTriggerManager.Add;
      Trigger.FName := triggername;
    end;
    Event := Trigger.FEvents.TriggerEventByName(eventname);
    if Event = nil then
    begin
      Event := Trigger.FEvents.Add;
      Event.SetName(eventname);
    end;
    Event.FStartTime := starttime;
    Event.FEndTime := endtime;
    Event.FPeriod := period;
    Event.FEventType := TXTriggerEventType(eventtype);
    Event.FEventMode := TXTriggerEventMode(eventmode);
    Event.FOnEventState := oneventstate;
    Event.FEnabled := enabled;
  end;
end;
{ @end $6C5EA4 }

{ @routine $6C5F4C DScriptGetTriggerManagerStateMachineHandle }
function DScriptGetTriggerManagerStateMachineHandle(const triggername: AnsiString): Integer; stdcall;
var
  Trigger: TXTrigger;
begin
  if DMScript.GetTriggerManager <> nil then
    Trigger := DMScript.GetTriggerManager.TriggerByName(triggername)
  else
    Trigger := nil;
  if Trigger <> nil then
    Result := TriggerObjToScriptHandle(Trigger.FStateMachine)
  else
    Result := 0;
end;
{ @end $6C5F4C }

{ @routine $6C5F84 DScriptTriggerManagerSaveToBinFile }
procedure DScriptTriggerManagerSaveToBinFile(const filename: AnsiString); stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    DMScript.GetTriggerManager.SaveToBinFile(filename);
end;
{ @end $6C5F84 }

{ @routine $6C5FAC DScriptTriggerManagerLoadFromBinFile }
procedure DScriptTriggerManagerLoadFromBinFile(const filename: AnsiString); stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    DMScript.GetTriggerManager.LoadFromBinFile(filename);
end;
{ @end $6C5FAC }

{ @routine $6C5FD4 DScriptTriggerManagerSaveToTextFile }
procedure DScriptTriggerManagerSaveToTextFile(const filename: AnsiString); stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    DMScript.GetTriggerManager.SaveToTextFile(filename);
end;
{ @end $6C5FD4 }

{ @routine $6C5FFC DScriptTriggerManagerLoadFromTextFile }
procedure DScriptTriggerManagerLoadFromTextFile(const filename: AnsiString); stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    DMScript.GetTriggerManager.LoadFromTextFile(filename);
end;
{ @end $6C5FFC }

{ @routine $6C6024 DScriptTriggerManagerFromParserStruct }
procedure DScriptTriggerManagerFromParserStruct(const parser: Integer); stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    DMScript.GetTriggerManager.FromParserStruct(DMScript.GetParserStructByHandle(parser));
    {$ELSE}
    DMScript.GetTriggerManager.FromParserStruct(TOSWParserStruct(PtrInt(parser)));
    {$ENDIF}{$ELSE}
    DMScript.GetTriggerManager.FromParserStruct(TOSWParserStruct(PtrInt(parser)));
    {$ENDIF}
end;
{ @end $6C6024 }

{ @routine $6C604C DScriptTriggerManagerToParserStruct }
procedure DScriptTriggerManagerToParserStruct(const parser: Integer); stdcall;
begin
  if DMScript.GetTriggerManager <> nil then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    DMScript.GetTriggerManager.ToParserStruct(DMScript.GetParserStructByHandle(parser));
    {$ELSE}
    DMScript.GetTriggerManager.ToParserStruct(TOSWParserStruct(PtrInt(parser)));
    {$ENDIF}{$ELSE}
    DMScript.GetTriggerManager.ToParserStruct(TOSWParserStruct(PtrInt(parser)));
    {$ENDIF}
end;
{ @end $6C604C }

// @unit-initialization $6C60A4
// @unit-finalization $6C6074
initialization
finalization
end.
