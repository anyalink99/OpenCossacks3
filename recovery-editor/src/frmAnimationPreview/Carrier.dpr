library Carrier;

uses
  frmAnimationPreview;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormAnimationPreview;
    1: Result := @FormAnimationPreview;
    2: Result := @TFormAnimationPreview.SetProject;
  end;
end;

exports
  Keep;

begin
end.
