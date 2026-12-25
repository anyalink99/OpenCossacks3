library Carrier;

uses
  FRTrackBarEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := TRTrackBarEdit;
end;

procedure Use(Form: TRTrackBarEdit); stdcall;
begin
  Form.Value := Form.Value;
end;

exports
  Keep, Use;

begin
end.
