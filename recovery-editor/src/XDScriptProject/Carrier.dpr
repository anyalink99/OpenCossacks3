library Carrier;

uses
  XDScriptProject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @DScriptSetFullScreenMode;
    1: Result := @DScriptGetCurrentResolutionMode;
    2: Result := @DScriptIsEngine;
    3: Result := @DScriptIsEditorAIX;
    4: Result := @DScriptAddObjectToDestroyList;
  end;
end;

exports
  Keep;

begin
end.
