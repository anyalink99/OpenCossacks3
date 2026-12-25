library Carrier;

uses
  frmSecondViewer;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormSecondViewer;
    1: Result := @FormSecondViewer;
    2: Result := @IsCreatedFormSecondViewer;
    3: Result := @ReleaseFormSecondViewer;
  end;
end;

exports
  Keep;

begin
end.
