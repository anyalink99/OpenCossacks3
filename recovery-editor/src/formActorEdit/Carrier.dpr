library Carrier;

uses
  formActorEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormEditActor;
    1: Result := @FormEditActor;
    2: Result := @TFormEditActor.SaveAs;
    3: Result := @TFormEditActor.Save;
  end;
end;

exports
  Keep;

begin
end.
