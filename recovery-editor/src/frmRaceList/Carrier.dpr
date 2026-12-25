library Carrier;

uses
  frmRaceList;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormRaceList;
    1: Result := @FormRaceList;
    2: Result := @ReleaseFormRaceList;
  end;
end;

procedure Use(Form: TFormRaceList); stdcall;
begin
  Form.ClassRaces := nil;
end;

exports
  Keep, Use;

begin
end.
