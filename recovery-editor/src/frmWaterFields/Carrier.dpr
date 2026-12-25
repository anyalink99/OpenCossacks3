library Carrier;

uses
  XManager, frmWaterFields;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TWaterFieldsForm;
    1: Result := @WaterFieldsForm;
    2: Result := @ReleaseWaterFieldsForm;
  end;
end;

procedure Use(Form: TWaterFieldsForm); stdcall;
begin
  Form.WaterFields := nil;
end;

// A class that is reached only through class methods or "is" is linked as nil
function KeepClass(Index: Integer): TClass; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXEditManager;
  end;
end;

exports
  Keep, Use, KeepClass;

begin
end.
