library Carrier;

uses
  frmSelectionBrushEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TSelectionBrushForm;
    1: Result := @SelectionBrushForm;
  end;
end;

procedure Use(Form: TSelectionBrushForm); stdcall;
begin
  Form.SelectionBrush := nil;
end;

exports
  Keep, Use;

begin
end.
