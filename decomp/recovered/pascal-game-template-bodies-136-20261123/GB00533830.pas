unit GB00533830;
interface
type
TK = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TK;
  Pad1: array[0..$30-$1C-1] of Byte;
  F30: Variant;
  function dep_0051F44C: Boolean;
  function dep_0051F21C: Boolean;
end;
TF20 = class(TObject)
  function dep_00529B7C(P, S: TObject; Q: TObject): Boolean;
  function dep_0052B4B8(P, S: TObject; Q: TA): Boolean;
end;
TV00533830 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TF20;
  Pad1: array[0..3] of Byte;
  F28: TObject;
  procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_00530D0C(X, Y: TObject): Boolean;
  function dep_00530E14(const V: Variant; X: TObject): TObject;
  function dep_0052F560: TObject;
  function sub_00533830(A: TA): Boolean;
end;
function dep_0051F560: TObject;
implementation
function TA.dep_0051F44C: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TF20.dep_00529B7C(P, S: TObject; Q: TObject): Boolean; begin Result := False; end;
function TF20.dep_0052B4B8(P, S: TObject; Q: TA): Boolean; begin Result := False; end;
procedure TV00533830.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TV00533830.dep_0052F5A8: Boolean; begin Result := False; end;
function TV00533830.dep_00530D0C(X, Y: TObject): Boolean; begin Result := False; end;
function TV00533830.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function TV00533830.dep_0052F560: TObject; begin Result := nil; end;
function dep_0051F560: TObject; begin Result := nil; end;
function TV00533830.sub_00533830(A: TA): Boolean;
var T: TK;
begin
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not A.dep_0051F44C then
  begin
    V00('Syntax error: Line: %d, Column: %d: Invalid type', nil, 0);
    Exit;
  end;
  T := A.F18;
  if A.dep_0051F21C then
  begin
    if T.F2C = 2 then
      F28 := dep_00530E14(-Integer(A.F30), T)
    else
      F28 := dep_00530E14(-Double(A.F30), T);
    Result := F28 <> nil;
  end
  else if dep_00530D0C(T, nil) then
    if F20.dep_00529B7C(dep_0052F560, F28, dep_00530E14(0, dep_0051F560)) then
      if F20.dep_0052B4B8(dep_0052F560, F28, A) then
        Result := True;
end;
end.
