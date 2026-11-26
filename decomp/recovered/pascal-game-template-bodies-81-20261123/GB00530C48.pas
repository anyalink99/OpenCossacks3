unit GB00530C48;
interface
type
TSet = set of (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15,
  e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31);
TQ = class(TObject)
  procedure W0; virtual;
  procedure W1; virtual;
  procedure W2; virtual;
  procedure W3; virtual;
  procedure W4; virtual;
  procedure W5; virtual;
  procedure W6; virtual;
  procedure W7; virtual;
  procedure W8; virtual;
  procedure W9; virtual;
  procedure W10; virtual;
  function V2C(P: TObject; M: TSet; A, B, C: Integer): TObject; virtual;
end;
TR = class(TObject)
  function dep_0052D2F0(P: TObject): Boolean;
end;
TV = class(TObject) public
  FPad: array[0..$1B] of Byte; F20: TR; F24: Integer; F28: TObject;
  procedure V0(const S: AnsiString; X, Y: Integer); virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  function dep_0052F5A8: Boolean;
  function dep_0052F550: TQ;
  function sub_00530C48(P: TObject; M: TSet; A, B, C: Integer): TObject;
end;
implementation
procedure TQ.W0; begin end;
procedure TQ.W1; begin end;
procedure TQ.W2; begin end;
procedure TQ.W3; begin end;
procedure TQ.W4; begin end;
procedure TQ.W5; begin end;
procedure TQ.W6; begin end;
procedure TQ.W7; begin end;
procedure TQ.W8; begin end;
procedure TQ.W9; begin end;
procedure TQ.W10; begin end;
function TQ.V2C(P: TObject; M: TSet; A, B, C: Integer): TObject; begin Result := nil; end;
function TR.dep_0052D2F0(P: TObject): Boolean; begin Result := False; end;
procedure TV.V0(const S: AnsiString; X, Y: Integer); begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
function TV.dep_0052F5A8: Boolean; begin Result := False; end;
function TV.dep_0052F550: TQ; begin Result := nil; end;
function TV.sub_00530C48(P: TObject; M: TSet; A, B, C: Integer): TObject;
begin
  Self := Self; Self := Self;
  F28 := nil;
  if not dep_0052F5A8 then P := nil
  else P := dep_0052F550.V2C(P, M - [e5], A, B, C);
  if P <> nil then
    if not F20.dep_0052D2F0(P) then begin
      V0('Internal error: Line: %d, Column: %d: Can''t pass argument', 0, 0);
      P := nil;
    end else F28 := P;
  Result := P;
end;
end.
