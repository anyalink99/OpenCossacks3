library Carrier;

uses
  OSWBehaviours;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWDamping;
    1: Result := TOSWBInertia;
    2: Result := TypeInfo(TOSWDamping);
    3: Result := TypeInfo(TOSWBInertia);
  end;
end;

exports
  Keep;

begin
end.
