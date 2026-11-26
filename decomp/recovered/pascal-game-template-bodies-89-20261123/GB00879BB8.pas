//@TS.sub_00879BB8
unit GB00879BB8;
interface
type
PPB = ^PByte;
TS = class(TObject)
  F4: PPB;
  F8: Integer;
  FC: PPB;
  F10: Integer;
  F14: Integer;
  function sub_00879BB8(X: Pointer): Boolean;
end;
implementation
function TS.sub_00879BB8(X: Pointer): Boolean;
var P: PPB; B: Boolean;
begin
  P := F4;
  B := (P <> nil) and (X <> nil);
  if B then begin
    Move(P^^, X^, F14);
    FC := F4;
  end;
  Result := B;
end;
end.
