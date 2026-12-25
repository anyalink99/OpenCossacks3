library Carrier;

uses
  frmTrackPointEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TTrackPointEditForm;
    1: Result := @TrackPointEditForm;
    2: Result := @ReleaseTrackPointEditForm;
  end;
end;

procedure Use(Form: TTrackPointEditForm); stdcall;
begin
  Form.TrackPoint := nil;
end;

exports
  Keep, Use;

begin
end.
