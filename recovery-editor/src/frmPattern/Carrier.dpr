library Carrier;

uses
  frmPattern;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TPatternForm;
    1: Result := @PatternForm;
    2: Result := @ReleasePatternForm;
  end;
end;

procedure Use(Form: TPatternForm); stdcall;
begin
  Form.Pattern := nil;
end;

exports
  Keep, Use;

begin
end.
