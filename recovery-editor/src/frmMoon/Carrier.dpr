library Carrier;

uses
  frmMoon;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TMoonForm;
    1: Result := @MoonForm;
    2: Result := @ReleaseMoonForm;
  end;
end;

procedure Use(Form: TMoonForm); stdcall;
begin
  Form.Moon := nil;
  Form.Environment := nil;
end;

exports
  Keep, Use;

begin
end.
