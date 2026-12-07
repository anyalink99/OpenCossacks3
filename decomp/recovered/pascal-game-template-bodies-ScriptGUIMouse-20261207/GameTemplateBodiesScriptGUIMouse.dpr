library GameTemplateBodiesScriptGUIMouse;
uses
  ScriptGUI;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @ScriptGUI.GUIElementInternalMouseMove;
  Keep[1] := @ScriptGUI.GUIInternalMouseEnter;
end.
