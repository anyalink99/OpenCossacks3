library Carrier;

uses
  frmTrackPointLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormTrackPointLibrary;
    1: Result := @FormTrackPointLibrary;
    2: Result := @TFormTrackPointLibrary.Execute;
  end;
end;

procedure Use(Form: TFormTrackPointLibrary); stdcall;
begin
  Form.TrackPointLibrary := nil;
end;

exports
  Keep, Use;

begin
end.
