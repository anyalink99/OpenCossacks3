unit GB005308F0;
interface
type
TS16 = set of 0..15;
TT = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10(O: TT): Boolean; virtual;
  function dep_0051F34C: Boolean;
end;
TP = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TS16;
  Pad1: array[0..$18-$12-1] of Byte;
  F18: TT;
  function dep_0051F270: Boolean;
  function dep_0051F254: Boolean;
end;
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TS16;
  Pad1: array[0..$18-$12-1] of Byte;
  F18: TT;
end;
TD = class(TObject)
  F4: TP;
  Pad0: array[0..$10-9] of Byte;
  F10: Integer;
  function dep_0052F40C: TQ;
  function dep_0052F42C: TObject;
end;
TL = class(TObject)
  function dep_0089DFCC: TD;
end;
TM = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TL;
end;
TF = class(TObject)
  function dep_0052A980(X: TObject; P: TP; T: TT; B: Boolean): Boolean;
end;
TV005308F0 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TObject;
  procedure V0(const Msg: AnsiString; A, B: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_0052F588: TM;
  function dep_0052F560: TObject;
  function sub_005308F0(P: TP): Boolean;
end;
implementation
const SInvArg = 'Syntax error: Line: %d, Column: %d: Invalid argument'; SInvType = 'Syntax error: Line: %d, Column: %d: Invalid type';
procedure TT.V0; begin end;
procedure TT.V1; begin end;
procedure TT.V2; begin end;
procedure TT.V3; begin end;
procedure TT.V4; begin end;
procedure TT.V5; begin end;
procedure TT.V6; begin end;
procedure TT.V7; begin end;
procedure TT.V8; begin end;
procedure TT.V9; begin end;
function TT.V10(O: TT): Boolean; begin Result := False; end;
function TT.dep_0051F34C: Boolean; begin Result := False; end;
function TP.dep_0051F270: Boolean; begin Result := False; end;
function TP.dep_0051F254: Boolean; begin Result := False; end;
function TD.dep_0052F40C: TQ; begin Result := nil; end;
function TD.dep_0052F42C: TObject; begin Result := nil; end;
function TL.dep_0089DFCC: TD; begin Result := nil; end;
function TF.dep_0052A980(X: TObject; P: TP; T: TT; B: Boolean): Boolean; begin Result := False; end;
procedure TV005308F0.V0(const Msg: AnsiString; A, B: Integer); begin end;
function TV005308F0.dep_0052F5A8: Boolean; begin Result := False; end;
function TV005308F0.dep_0052F588: TM; begin Result := nil; end;
function TV005308F0.dep_0052F560: TObject; begin Result := nil; end;
function TV005308F0.sub_005308F0(P: TP): Boolean;
var D: TD;
begin
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not P.dep_0051F270 then
  begin
    V0(SInvArg, 0, 0);
    Exit;
  end;
  D := dep_0052F588.F8.dep_0089DFCC;
  if D = nil then
  begin
    V0('Internal error: Line: %d, Column: %d: Invalid function call', 0, 0);
    Exit;
  end;
  if D.dep_0052F40C = nil then
  begin
    V0(SInvArg, 0, 0);
    Exit;
  end;
  if not D.dep_0052F40C.F18.V10(P.F18) then
  begin
    V0(SInvType, 0, 0);
    Exit;
  end;
  if not D.dep_0052F40C.F18.dep_0051F34C and P.F18.dep_0051F34C then
  begin
    V0(SInvType, 0, 0);
    Exit;
  end;
  if 4 in D.dep_0052F40C.F10 then
  begin
    if (not P.dep_0051F254 or ((9 in P.F10) and ((4 in P.F10) = False))) and
      not ((11 in D.F4.F10) and (D.F10 = 0)) then
    begin
      V0('Syntax error: Line: %d, Column: %d: Can''t pass argument, variable expected', 0, 0);
      Exit;
    end;
    if (3 in P.F10) and not (3 in D.dep_0052F40C.F10) then
    begin
      V0('Syntax error: Line: %d, Column: %d: Read only', 0, 0);
      Exit;
    end;
    if D.dep_0052F40C.F18 <> P.F18 then
    begin
      V0(SInvType, 0, 0);
      Exit;
    end;
  end;
  if not TF(F20).dep_0052A980(dep_0052F560, P, D.dep_0052F40C.F18, 4 in D.dep_0052F40C.F10) then
  begin
    V0('Internal error: Line: %d, Column: %d: Can''t pass argument', 0, 0);
    Exit;
  end;
  F20 := D.dep_0052F42C;
  Result := True;
end;
end.
