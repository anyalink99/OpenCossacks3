unit GB00531628;
interface
type
TS4 = set of (s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28, s29, s30, s31);
TPt = record X, Y: Integer; end;
TK = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  function V08: Byte; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  function V28(O: TK): Boolean; virtual;
end;
TQ = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TK;
  Pad1: array[0..$30-$1C-1] of Byte;
  F30: Variant;
  function dep_0051F270: Boolean;
  function dep_0051F44C: Boolean;
  function dep_0051F500: Boolean;
  function dep_0051F4D4: Boolean;
  function dep_0051F1E8: Boolean;
  function dep_0051F21C: Boolean;
end;
TF20 = class(TObject)
  function dep_00529B7C(P, S: TObject; Q: TA): Boolean;
  function dep_0052B254(P, S: TObject; Q: TA): Boolean;
end;
TV00531628 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TF20;
  Pad1: array[0..3] of Byte;
  F28: TObject;
  procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_00530D0C(X, Y: TObject): Boolean;
  function dep_00530E14(const V: Variant; X: TObject): TObject;
  function dep_0052F560: TObject;
  function dep_00530EBC(const S: AnsiString; A: TA; B: TA): Boolean;
  function dep_00530EDC(const S: AnsiString; A: TObject; B: TA): Boolean;
  function dep_00530C48(const S: AnsiString; C: TS4; P: TObject; N: Integer; const R: TPt): TObject;
  function dep_0053464C(O: TObject; Q: TA): Boolean;
  function sub_00531628(A, B: TA): Boolean;
end;
function dep_0051F668(A: Byte; F: Boolean; K: Byte): TObject;
function dep_0051F558: TObject;
function dep_00407E5C(X, Y: Integer): TPt;
implementation
procedure TK.V00; begin end;
procedure TK.V04; begin end;
function TK.V08: Byte; begin Result := 0; end;
procedure TK.V0C; begin end;
procedure TK.V10; begin end;
procedure TK.V14; begin end;
procedure TK.V18; begin end;
procedure TK.V1C; begin end;
procedure TK.V20; begin end;
procedure TK.V24; begin end;
function TK.V28(O: TK): Boolean; begin Result := False; end;
function TA.dep_0051F270: Boolean; begin Result := False; end;
function TA.dep_0051F44C: Boolean; begin Result := False; end;
function TA.dep_0051F500: Boolean; begin Result := False; end;
function TA.dep_0051F4D4: Boolean; begin Result := False; end;
function TA.dep_0051F1E8: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TF20.dep_00529B7C(P, S: TObject; Q: TA): Boolean; begin Result := False; end;
function TF20.dep_0052B254(P, S: TObject; Q: TA): Boolean; begin Result := False; end;
procedure TV00531628.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TV00531628.dep_0052F5A8: Boolean; begin Result := False; end;
function TV00531628.dep_00530D0C(X, Y: TObject): Boolean; begin Result := False; end;
function TV00531628.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TV00531628.dep_0052F560: TObject; begin Result := nil; end;
function TV00531628.dep_00530EBC(const S: AnsiString; A: TA; B: TA): Boolean; begin Result := False; end;
function TV00531628.dep_00530EDC(const S: AnsiString; A: TObject; B: TA): Boolean; begin Result := False; end;
function TV00531628.dep_00530C48(const S: AnsiString; C: TS4; P: TObject; N: Integer; const R: TPt): TObject; begin Result := nil; end;
function TV00531628.dep_0053464C(O: TObject; Q: TA): Boolean; begin Result := False; end;
function dep_0051F668(A: Byte; F: Boolean; K: Byte): TObject; begin Result := nil; end;
function dep_0051F558: TObject; begin Result := nil; end;
function dep_00407E5C(X, Y: Integer): TPt; begin end;
function TV00531628.sub_00531628(A, B: TA): Boolean;
var Q: TObject; L: TObject;
begin
  Self := Self;
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not A.dep_0051F270 then Exit;
  if not B.dep_0051F270 then Exit;
  if dep_00530EBC('+', A, B) then
  begin
    if dep_00530C48('', [s7, s9, s14], A.F18, 0, dep_00407E5C(-1, -1)) = nil then Exit;
    L := F28;
    if not dep_0053464C(L, A) then Exit;
    if not dep_00530EDC('+', L, B) then Exit;
    Result := True;
    F28 := L;
    Exit;
  end;
  if not ((A.dep_0051F44C or A.dep_0051F500) and (B.dep_0051F44C or B.dep_0051F500) and A.F18.V28(B.F18)) then
  begin
    V00('Syntax error: Line: %d, Column: %d: Invalid type', nil, 0);
    Exit;
  end;
  if A.dep_0051F500 or B.dep_0051F500 then
    Q := dep_0051F558
  else if A.dep_0051F4D4 or B.dep_0051F4D4 then
    Q := dep_0051F668(A.F18.V08 + B.F18.V08, True, 3)
  else
    Q := dep_0051F668(A.F18.V08 + B.F18.V08, A.dep_0051F1E8 or B.dep_0051F1E8, 2);
  if A.dep_0051F21C and B.dep_0051F21C then
  begin
    if TQ(Q).F2C = 2 then
      F28 := dep_00530E14(Integer(A.F30) + Integer(B.F30), Q)
    else
      F28 := dep_00530E14(Single(A.F30) + Single(B.F30), Q);
    Result := F28 <> nil;
  end
  else if dep_00530D0C(Q, nil) then
    if F20.dep_00529B7C(dep_0052F560, F28, A) then
      if F20.dep_0052B254(dep_0052F560, F28, B) then
        Result := True;
end;
end.
