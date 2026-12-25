library Carrier;

uses
  frmSceneObjectInfo;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormSceneObjectInfo;
    1: Result := @TFormSceneObjectInfo.Execute;
    2: Result := @TFormSceneObjectInfo.DoProgress;
  end;
end;

exports
  Keep;

begin
end.
