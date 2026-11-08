library ScriptProbe;
uses C3ScriptBridge,C3ScriptHandlers,C3ScriptAdditional;
var Keep:array[0..2]of Pointer;
begin
Keep[0]:=@Register_006F42E0;
Keep[1]:=@Register_005FB8C8;
Keep[2]:=Pointer(TScriptRegistrar);
end.
