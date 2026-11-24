unit GB0083E290;
interface
type TA1 = array[0..536870911] of Byte; PA1 = ^TA1;
type
TV0083E290 = class;
TV0083E290 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function dep_0083E2E0: Integer;
  function sub_0083E290(A: Integer): Byte;
end;
implementation
function TV0083E290.dep_0083E2E0: Integer;
begin Result := 0; end;
function TV0083E290.sub_0083E290(A: Integer): Byte;
begin
  if (A >= 0) and (A < dep_0083E2E0) then begin
Result := PA1(F18)^[A];
Exit;
end;
  Result := 0;
end;
end.
