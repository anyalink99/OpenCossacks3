library Carrier;

uses
  frmDateTimeManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TDateTimeManagerForm;
    1: Result := @frmDateTimeManager.DateTimeManagerForm;
    2: Result := @ReleaseDateTimeManagerForm;
    3: Result := @TDateTimeManagerForm.SetDateTimeManager;
    4: Result := @TDateTimeManagerForm.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
