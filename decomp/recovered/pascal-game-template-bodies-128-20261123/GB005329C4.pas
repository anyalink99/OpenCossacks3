unit GB005329C4;
interface
type
TK = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  function V08: Integer; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  function V28(O: TK): Boolean; virtual;
end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TK;
  Pad1: array[0..$30-$1C-1] of Byte;
  F30: Variant;
  function dep_0051F4A8: Boolean;
  function dep_0051F1E8: Boolean;
  function dep_0051F21C: Boolean;
end;
TF20 = class(TObject)
  function dep_00529B7C(P, S: TObject; Q: TA): Boolean;
  function dep_0052C6C4(P, S: TObject; Q: TA): Boolean;
end;
TV005329C4 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TF20;
  Pad1: array[0..3] of Byte;
  F28: TObject;
  procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_00530D0C(X, Y: TObject): Boolean;
  function dep_00530E14(const V: Variant; X: TObject): TObject;
  function dep_0052F560: TObject;
  function sub_005329C4(A, B: TA): Boolean;
end;
function dep_0043A1F4(A, B: Integer): Integer;
function dep_0051F668(A: Integer; F: Boolean; K: Byte): TObject;
implementation
procedure TK.V00; begin end;
procedure TK.V04; begin end;
function TK.V08: Integer; begin Result := 0; end;
procedure TK.V0C; begin end;
procedure TK.V10; begin end;
procedure TK.V14; begin end;
procedure TK.V18; begin end;
procedure TK.V1C; begin end;
procedure TK.V20; begin end;
procedure TK.V24; begin end;
function TK.V28(O: TK): Boolean; begin Result := False; end;
function TA.dep_0051F4A8: Boolean; begin Result := False; end;
function TA.dep_0051F1E8: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TF20.dep_00529B7C(P, S: TObject; Q: TA): Boolean; begin Result := False; end;
function TF20.dep_0052C6C4(P, S: TObject; Q: TA): Boolean; begin Result := False; end;
procedure TV005329C4.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TV005329C4.dep_0052F5A8: Boolean; begin Result := False; end;
function TV005329C4.dep_00530D0C(X, Y: TObject): Boolean; begin Result := False; end;
function TV005329C4.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TV005329C4.dep_0052F560: TObject; begin Result := nil; end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
function dep_0051F668(A: Integer; F: Boolean; K: Byte): TObject; begin Result := nil; end;
function TV005329C4.sub_005329C4(A, B: TA): Boolean;
var Q: TObject;
begin
  Self := Self;
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not (A.dep_0051F4A8 and B.dep_0051F4A8 and A.F18.V28(B.F18)) then
  begin
    V00('Syntax error: Line: %d, Column: %d: Invalid type', nil, 0);
    Exit;
  end;
  Q := dep_0051F668(dep_0043A1F4(A.F18.V08, B.F18.V08), A.dep_0051F1E8 or B.dep_0051F1E8, 2);
  if A.dep_0051F21C and B.dep_0051F21C then
  begin
    F28 := dep_00530E14(Integer(A.F30) xor Integer(B.F30), Q);
    Result := F28 <> nil;
  end
  else if dep_00530D0C(Q, nil) then
    if F20.dep_00529B7C(dep_0052F560, F28, A) then
      if F20.dep_0052C6C4(dep_0052F560, F28, B) then
        Result := True;
end;
end.
