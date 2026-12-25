library Carrier;

uses
  frmLightPatternItem;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TLightPatternItemForm;
    1: Result := @LightPatternItemForm;
  end;
end;

procedure Use(Form: TLightPatternItemForm); stdcall;
begin
  Form.Project := nil;
  Form.LightPattern := nil;
end;

exports
  Keep, Use;

begin
end.
