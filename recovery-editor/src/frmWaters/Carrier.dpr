library Carrier;

uses
  frmWaters;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormWaters;
    1: Result := @FormWaters;
    2: Result := @ReleaseFormWaters;
  end;
end;

procedure Use(Form: TFormWaters); stdcall;
begin
  Form.WaterManager := nil;
  Form.CurrentWater := nil;
  Form.CurrentWaterIndex := 0;
end;

exports
  Keep, Use;

begin
end.
