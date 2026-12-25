library Carrier;

uses
  frmTrackPointPreset;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormTrackPointPreset;
    1: Result := @FormTrackPointPreset;
    2: Result := @TFormTrackPointPreset.Execute;
  end;
end;

procedure Use(Form: TFormTrackPointPreset); stdcall;
begin
  Form.TrackPointPreset := nil;
  Form.AAFFile := '';
end;

exports
  Keep, Use;

begin
end.
