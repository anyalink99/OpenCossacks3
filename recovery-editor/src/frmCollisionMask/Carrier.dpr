library Carrier;

uses
  frmCollisionMask;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormCollisionMask;
    1: Result := @FormCollisionMask;
    2: Result := @ReleaseFormCollisionMask;
  end;
end;

procedure Use(Form: TFormCollisionMask); stdcall;
begin
  Form.ClassCollisionMask := nil;
end;

exports
  Keep, Use;

begin
end.
