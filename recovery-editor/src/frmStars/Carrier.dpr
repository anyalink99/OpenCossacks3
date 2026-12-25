library Carrier;

uses
  frmStars;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TStarsForm;
    1: Result := @StarsForm;
    2: Result := @ReleaseStarsForm;
  end;
end;

procedure Use(Form: TStarsForm); stdcall;
begin
  Form.Stars := nil;
end;

exports
  Keep, Use;

begin
end.
