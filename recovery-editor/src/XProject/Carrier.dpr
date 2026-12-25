library Carrier;

uses
  XProject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXProject;
    1: Result := @TXProject.SaveToFileProject;
    2: Result := @TXProject.SaveToStreamProject;
    3: Result := @TXProject.LoadFromEngineIniStruct;
    4: Result := @TXProject.SaveToEngineIniStruct;
    5: Result := @TXProject.SwitchToDisplayMode;
  end;
end;

exports
  Keep;

begin
end.
