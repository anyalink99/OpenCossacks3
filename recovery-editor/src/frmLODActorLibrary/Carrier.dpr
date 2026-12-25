library Carrier;

uses
  frmLODActorLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormLODActorLibrary;
    1: Result := @FormLODActorLibrary;
    2: Result := @ReleaseFormLODActorLibrary;
  end;
end;

procedure Use(Form: TFormLODActorLibrary); stdcall;
begin
  Form.Project := nil;
end;

exports
  Keep, Use;

begin
end.
