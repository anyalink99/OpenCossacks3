library Carrier;

uses
  frmPatternCover;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TPatternCoverForm;
    1: Result := @PatternCoverForm;
  end;
end;

procedure Use(Form: TPatternCoverForm); stdcall;
begin
  Form.CoverOfPattern := nil;
  Form.Project := nil;
end;

exports
  Keep, Use;

begin
end.
