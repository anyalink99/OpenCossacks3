unit GB00536038;
interface
type
TSet32 = set of 0..31;
TK = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  function V28(O: TObject): Boolean; virtual;
end;
TScope = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  function V38(const S: AnsiString; F: TSet32; X: TObject; const V: Variant): TObject; virtual;
end;
TF38 = class(TObject)
  function dep_0052F550: TScope;
end;
TQ = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
TP = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TQ;
  function dep_00519134(B: Byte): Boolean;
  function dep_00517DB4(B: Byte): Boolean;
end;
TV00536038 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TF38;
  F3C: TP;
  procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
  function dep_00519484(P: TP; Sc: TScope; Z: Integer): TK;
  function dep_00519638(P: TP; Sc: TScope; var T: TObject; var V: Variant): Boolean;
  function sub_00536038: Boolean;
end;
implementation
procedure TK.V00; begin end;
procedure TK.V04; begin end;
procedure TK.V08; begin end;
procedure TK.V0C; begin end;
procedure TK.V10; begin end;
procedure TK.V14; begin end;
procedure TK.V18; begin end;
procedure TK.V1C; begin end;
procedure TK.V20; begin end;
procedure TK.V24; begin end;
function TK.V28(O: TObject): Boolean; begin Result := False; end;
procedure TScope.V00; begin end;
procedure TScope.V04; begin end;
procedure TScope.V08; begin end;
procedure TScope.V0C; begin end;
procedure TScope.V10; begin end;
procedure TScope.V14; begin end;
procedure TScope.V18; begin end;
procedure TScope.V1C; begin end;
procedure TScope.V20; begin end;
procedure TScope.V24; begin end;
procedure TScope.V28; begin end;
procedure TScope.V2C; begin end;
procedure TScope.V30; begin end;
procedure TScope.V34; begin end;
function TScope.V38(const S: AnsiString; F: TSet32; X: TObject; const V: Variant): TObject; begin Result := nil; end;
function TF38.dep_0052F550: TScope; begin Result := nil; end;
function TP.dep_00519134(B: Byte): Boolean; begin Result := False; end;
function TP.dep_00517DB4(B: Byte): Boolean; begin Result := False; end;
procedure TV00536038.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TV00536038.dep_00519484(P: TP; Sc: TScope; Z: Integer): TK; begin Result := nil; end;
function TV00536038.dep_00519638(P: TP; Sc: TScope; var T: TObject; var V: Variant): Boolean; begin Result := False; end;
function TV00536038.sub_00536038: Boolean;
const SInvType = 'Syntax error: Line: %d, Column: %d: Invalid type';
var S: AnsiString; T: TObject; V: Variant; R: TK;
begin
  Result := False;
  if not F3C.dep_00519134($17) then Exit;
  if not F3C.dep_00517DB4(5) then
  begin
    V00('Syntax error: Line: %d, Column: %d: Name expected', nil, 0);
    Exit;
  end;
  S := F3C.F24.F8;
  R := nil;
  if F3C.dep_00517DB4($12) then
  begin
    R := dep_00519484(F3C, F38.dep_0052F550, 0);
    if R = nil then
    begin
      V00(SInvType, nil, 0);
      Exit;
    end;
  end;
  if not F3C.dep_00517DB4(8) then
  begin
    V00('Syntax error: Line: %d, Column: %d: Expression expected', nil, 0);
    Exit;
  end;
  if not dep_00519638(F3C, F38.dep_0052F550, T, V) then
  begin
    V00('Syntax error: Line: %d, Column: %d: Invalid expression', nil, 0);
    Exit;
  end;
  if R <> nil then
  begin
    if not R.V28(T) then
    begin
      V00(SInvType, nil, 0);
      Exit;
    end;
    T := R;
  end;
  if F38.dep_0052F550.V38(S, [7], T, V) = nil then
  begin
    V00('Syntax error: Line: %d, Column: %d: Name redeclaration', nil, 0);
    Exit;
  end;
  Result := True;
end;
end.
