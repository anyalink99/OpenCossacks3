library Carrier;

uses
  frmCover;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormCover;
    1: Result := @FormCover;
    2: Result := @ReleaseFormCover;
  end;
end;

exports
  Keep;

begin
end.
