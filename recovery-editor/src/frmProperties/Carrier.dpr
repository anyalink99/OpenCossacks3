library Carrier;

uses
  frmProperties;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormProperties;
    1: Result := @FormProperties;
    2: Result := @TFormProperties.Save;
    3: Result := @TFormProperties.SaveAs;
    4: Result := @TFormProperties.DisabledBaseFields;
    5: Result := @TFormProperties.EnabledBaseFields;
  end;
end;

exports
  Keep;

begin
end.
