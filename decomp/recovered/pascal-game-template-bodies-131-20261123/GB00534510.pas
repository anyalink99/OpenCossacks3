unit GB00534510;
interface
type
TF20 = class(TObject)
  function dep_00529B7C(P, S, Q: TObject): Boolean;
  function dep_0052C7C4(P, E: TObject): Boolean;
end;
TV00534510 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TF20;
  Pad1: array[0..3] of Byte;
  F28: TObject;
  function dep_0052F5A8: Boolean;
  function dep_00530D0C(X, Y: TObject): Boolean;
  function dep_00530E4C: TObject;
  function dep_00530E14(const V: Variant; X: TObject): TObject;
  function dep_0052F560: TObject;
  function dep_00530E8C(A: TObject): Boolean;
  function sub_00534510(A: TObject): Boolean;
end;
function dep_0051F578: TObject;
procedure dep_0041E1A0(var V: Variant; B: Boolean);
implementation
procedure dep_0041E1A0(var V: Variant; B: Boolean); begin end;
function TF20.dep_00529B7C(P, S, Q: TObject): Boolean; begin Result := False; end;
function TF20.dep_0052C7C4(P, E: TObject): Boolean; begin Result := False; end;
function TV00534510.dep_0052F5A8: Boolean; begin Result := False; end;
function TV00534510.dep_00530D0C(X, Y: TObject): Boolean; begin Result := False; end;
function TV00534510.dep_00530E4C: TObject; begin Result := nil; end;
function TV00534510.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TV00534510.dep_0052F560: TObject; begin Result := nil; end;
function TV00534510.dep_00530E8C(A: TObject): Boolean; begin Result := False; end;
function dep_0051F578: TObject; begin Result := nil; end;
function TV00534510.sub_00534510(A: TObject): Boolean;
var V1, V2: Variant; S, E: TObject;
begin
  Result := False;
  if not (dep_0052F5A8 and (A <> nil) and dep_00530D0C(dep_0051F578, nil)) then Exit;
  S := F28;
  E := dep_00530E4C;
  if not F20.dep_00529B7C(dep_0052F560, S, dep_00530E14(True, dep_0051F578)) then Exit;
  if not F20.dep_0052C7C4(dep_0052F560, E) then Exit;
  if not dep_00530E8C(A) then Exit;
  if not F20.dep_00529B7C(dep_0052F560, S, dep_00530E14(False, dep_0051F578)) then Exit;
  if not dep_00530E8C(E) then Exit;
  F28 := S;
  Result := True;
end;
end.
