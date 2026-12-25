library Carrier;

uses
  frmCadencerSetup;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormCandencerSetup;
    1: Result := @TFormCandencerSetup.SetProject;
    2: Result := @FormCandencerSetup;
  end;
end;

exports
  Keep;

begin
end.
