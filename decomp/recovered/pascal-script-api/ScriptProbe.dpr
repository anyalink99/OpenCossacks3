library ScriptProbe;
uses C3ScriptBridge,C3ScriptHandlers,C3ScriptObjects,C3ScriptRuntime,C3ScriptWorld;
var Keep:array[0..13]of Pointer;
begin
Keep[0]:=@C3ScriptWorld.RegisterEnvironment;
Keep[1]:=@C3ScriptObjects.RegisterObjectCore;
Keep[2]:=@C3ScriptObjects.RegisterGameObjects;
Keep[3]:=@C3ScriptObjects.RegisterGroups;
Keep[4]:=@C3ScriptRuntime.RegisterGUI;
Keep[5]:=@C3ScriptWorld.RegisterMapValues;
Keep[6]:=@C3ScriptWorld.RegisterPlayers;
Keep[7]:=@C3ScriptWorld.RegisterCalendar;
Keep[8]:=@C3ScriptRuntime.RegisterTriggers;
Keep[9]:=@C3ScriptRuntime.RegisterUserValues;
Keep[10]:=@C3ScriptObjects.RegisterBehaviours;
Keep[11]:=@C3ScriptRuntime.RegisterQueryMachine;
Keep[12]:=@C3ScriptRuntime.RegisterParsers;
Keep[13]:=TScriptRegistrar;
end.
