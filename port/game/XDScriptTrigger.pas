unit XDScriptTrigger;
{$I oc3.inc}

{ Script API "triggers" of the game (native unit XDScriptTrigger): the trigger manager of the script manager
  (XDMScript Sub_00705DCC), its triggers and trigger events, and its file/parser load and save. Sub_006C5804
  registers the 15 stdcall handlers with a script unit (TDSUnit slot $30). Written from the disassembly of
  decomp/game-g/cossacks.exe, checked against this repository's decomp/ recovery (script carriers). Script handles
  are object references cast to Integer (as in the 32-bit game). }

interface

uses
  dsUnit;

function Sub_006C5804(AUnit: TDSUnit): Boolean;   { register the script functions }

function Sub_006C5D78: Boolean; stdcall;
procedure Sub_006C5D98(enabled: Boolean); stdcall;
function Sub_006C5DC0(const name: AnsiString): Boolean; stdcall;
procedure Sub_006C5DF8(const name: AnsiString; enabled: Boolean); stdcall;
procedure Sub_006C5E30; stdcall;
procedure Sub_006C5E50; stdcall;
procedure Sub_006C5E70(const name: AnsiString); stdcall;
procedure Sub_006C5EA4(const triggername, eventname: AnsiString; starttime, endtime, period: Single;
  eventtype, eventmode: Integer; const oneventstate: AnsiString; enabled: Boolean); stdcall;
function Sub_006C5F4C(const triggername: AnsiString): Integer; stdcall;
procedure Sub_006C5F84(const filename: AnsiString); stdcall;
procedure Sub_006C5FAC(const filename: AnsiString); stdcall;
procedure Sub_006C5FD4(const filename: AnsiString); stdcall;
procedure Sub_006C5FFC(const filename: AnsiString); stdcall;
procedure Sub_006C6024(const parser: Integer); stdcall;
procedure Sub_006C604C(const parser: Integer); stdcall;

implementation

uses
  OSWSerializer, XDMScript, XTrigger;

function Mgr: TXTriggerManager; inline;
begin
  Result := TXTriggerManager(XDMScript.Sub_00705944.Sub_00705DCC);
end;

function Sub_006C5D78: Boolean; stdcall;
begin
  if Mgr <> nil then
    Result := Mgr.Enabled
  else
    Result := False;
end;

procedure Sub_006C5D98(enabled: Boolean); stdcall;
begin
  if Mgr <> nil then Mgr.Enabled := enabled;
end;

function Sub_006C5DC0(const name: AnsiString): Boolean; stdcall;
var
  T: TXTrigger;
begin
  if Mgr <> nil then
    T := Mgr.Sub_008611B8(name)
  else
    T := nil;
  if T <> nil then
    Result := T.FEnabled
  else
    Result := False;
end;

procedure Sub_006C5DF8(const name: AnsiString; enabled: Boolean); stdcall;
var
  T: TXTrigger;
begin
  if Mgr <> nil then
    T := Mgr.Sub_008611B8(name)
  else
    T := nil;
  if T <> nil then T.FEnabled := enabled;
end;

procedure Sub_006C5E30; stdcall;
begin
  if Mgr <> nil then Mgr.Sub_008610A4;
end;

procedure Sub_006C5E50; stdcall;
begin
  if Mgr <> nil then Mgr.Sub_00861204;
end;

procedure Sub_006C5E70(const name: AnsiString); stdcall;
begin
  if Mgr <> nil then Mgr.Sub_008610E0.FName := name;
end;

procedure Sub_006C5EA4(const triggername, eventname: AnsiString; starttime, endtime, period: Single;
  eventtype, eventmode: Integer; const oneventstate: AnsiString; enabled: Boolean); stdcall;
var
  T: TXTrigger;
  E: TXTriggerEvent;
begin
  if Mgr <> nil then
  begin
    T := Mgr.Sub_008611B8(triggername);
    if T = nil then
    begin
      T := Mgr.Sub_008610E0;
      T.FName := triggername;
    end;
    E := T.FEvents.Sub_00860358(eventname);
    if E = nil then
    begin
      E := T.FEvents.Sub_00860340;
      E.SetName(eventname);
    end;
    E.StartTime := starttime;
    E.EndTime := endtime;
    E.Period := period;
    E.EventType := TXTriggerEventType(Byte(eventtype));
    E.EventMode := TXTriggerEventMode(Byte(eventmode));
    E.OnEventState := oneventstate;
    E.Enabled := enabled;
  end;
end;

function Sub_006C5F4C(const triggername: AnsiString): Integer; stdcall;
var
  T: TXTrigger;
begin
  if Mgr <> nil then
    T := Mgr.Sub_008611B8(triggername)
  else
    T := nil;
  if T <> nil then
    Result := Integer(PtrInt(T.FStateMachine))
  else
    Result := 0;
end;

procedure Sub_006C5F84(const filename: AnsiString); stdcall;
begin
  if Mgr <> nil then Mgr.Sub_008612D0(filename);
end;

procedure Sub_006C5FAC(const filename: AnsiString); stdcall;
begin
  if Mgr <> nil then Mgr.Sub_00861330(filename);
end;

procedure Sub_006C5FD4(const filename: AnsiString); stdcall;
begin
  if Mgr <> nil then Mgr.Sub_00861390(filename);
end;

procedure Sub_006C5FFC(const filename: AnsiString); stdcall;
begin
  if Mgr <> nil then Mgr.Sub_008613D8(filename);
end;

procedure Sub_006C6024(const parser: Integer); stdcall;
begin
  if Mgr <> nil then Mgr.Sub_00861430(TOSWParserStruct(PtrInt(parser)));
end;

procedure Sub_006C604C(const parser: Integer); stdcall;
begin
  if Mgr <> nil then Mgr.Sub_008614C8(TOSWParserStruct(PtrInt(parser)));
end;

function Sub_006C5804(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function GetTriggerManagerEnabled(): Boolean', @Sub_006C5D78);
  AUnit.Sub_0051A78C('procedure SetTriggerManagerEnabled(enabled: Boolean)', @Sub_006C5D98);
  AUnit.Sub_0051A78C(' function GetTriggerEnabled(const name: String): Boolean', @Sub_006C5DC0);
  AUnit.Sub_0051A78C('procedure SetTriggerEnabled(const name: String; enabled: Boolean)', @Sub_006C5DF8);
  AUnit.Sub_0051A78C('procedure TriggerManagerDoRun', @Sub_006C5E30);
  AUnit.Sub_0051A78C('procedure TriggerManagerClear', @Sub_006C5E50);
  AUnit.Sub_0051A78C('procedure TriggerManagerAdd(const name: String)', @Sub_006C5E70);
  AUnit.Sub_0051A78C('procedure TriggerManagerEventAdd(const triggername, eventname : String; starttime, endtime, period : Float; eventtype, eventmode : Integer; const oneventstate : String; enabled : Boolean)', @Sub_006C5EA4);
  AUnit.Sub_0051A78C(' function GetTriggerManagerStateMachineHandle(const triggername : String) : Integer', @Sub_006C5F4C);
  AUnit.Sub_0051A78C('procedure TriggerManagerSaveToBinFile(const filename : String)', @Sub_006C5F84);
  AUnit.Sub_0051A78C('procedure TriggerManagerLoadFromBinFile(const filename : String)', @Sub_006C5FAC);
  AUnit.Sub_0051A78C('procedure TriggerManagerSaveToTextFile(const filename : String)', @Sub_006C5FD4);
  AUnit.Sub_0051A78C('procedure TriggerManagerLoadFromTextFile(const filename : String)', @Sub_006C5FFC);
  AUnit.Sub_0051A78C('procedure TriggerManagerFromParserStruct(const parser : Integer)', @Sub_006C6024);
  AUnit.Sub_0051A78C('procedure TriggerManagerToParserStruct(const parser : Integer)', @Sub_006C604C);
  Result := True;
end;

end.
