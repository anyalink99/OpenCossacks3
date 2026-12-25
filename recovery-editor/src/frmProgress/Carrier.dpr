library Carrier;

uses
  frmProgress;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TProgressForm;
    1: Result := @ReleaseProgressForm;
    2: Result := @ProgressForm;
    3: Result := @TProgressForm.SetProgress;
  end;
end;

exports
  Keep;

begin
end.
