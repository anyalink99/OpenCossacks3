library Carrier;

uses
  frmMiniMapEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TMiniMapEditor;
    1: Result := @frmMiniMapEditor.FormMiniMapEditor;
    2: Result := @ReleaseMiniMapEditor;
  end;
end;

exports
  Keep;

begin
end.
