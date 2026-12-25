library Carrier;

uses
  frmAnimationCycles;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormAnimationCycles;
    1: Result := @FormAnimationCycles;
    2: FormAnimationCycles.AnimationCyclesList := nil;
  end;
end;

exports
  Keep;

begin
end.
