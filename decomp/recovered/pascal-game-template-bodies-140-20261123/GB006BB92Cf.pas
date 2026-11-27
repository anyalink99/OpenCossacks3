unit GB006BB92Cf;
interface
type
TZ = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8(P: Pointer); virtual;
  procedure dep_00515390(A: Integer);
  function dep_005151E8: Pointer;
end;
TOb = class(TObject) Pad: array[4..$17] of Byte; F18: TZ; end;
procedure sub_006BB92C(A: Integer; O: TOb); stdcall;
implementation
procedure TZ.V0; begin end;
procedure TZ.V4; begin end;
procedure TZ.V8(P: Pointer); begin end;
procedure TZ.dep_00515390(A: Integer); begin end;
function TZ.dep_005151E8: Pointer; begin Result := nil; end;
procedure sub_006BB92C(A: Integer; O: TOb); stdcall;
var P, D: Pointer; DOb: TOb;
begin
  if O <> nil then begin
    O.F18.dep_00515390(A);
    repeat
      D := P;
      DOb := O;
      DOb := O;
      P := O.F18.dep_005151E8;
      if P <> nil then O.F18.V8(P);
    until True;
  end;
end;
end.
