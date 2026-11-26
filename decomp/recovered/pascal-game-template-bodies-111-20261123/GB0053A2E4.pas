unit GB0053A2E4;
interface
type
TNode = class;
TE = (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15, e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31); TS = set of TE;
TTab = class(TObject) function dep_0051FC50(const S: string): TNode; function dep_0051FC68(const S: string): TNode; end;
TNode = class(TObject) F4: string; F8: TNode; Pad0: array[0..3] of Byte; F10: TS; Pad1: array[0..3] of Byte; F18: TTab;
  function dep_0051F3F4: Boolean; function dep_0051F254: Boolean; function dep_0051F2A8: Boolean; function dep_0051F238: Boolean;
  function dep_0051F500: Boolean; function dep_0051F3AC: Boolean; function dep_0051F270: Boolean; function dep_0051F420: Boolean; function dep_0051F3C8: Boolean;
end;
TScope = class(TObject) function dep_0051FC8C(const S: string): TNode; function dep_0051FCA4(const S: string): TNode; function dep_0051FCB0(const S: string): TNode; end;
TParser = class(TObject) Pad0: array[0..$28-5] of Byte; F28: TNode;
  function dep_0052F550: TScope; function dep_00534210(A, B: TNode): Boolean; function dep_00534398(N: TNode): Boolean; function dep_00534450(N: TNode): Boolean;
  function dep_00534510(N: TNode): Boolean; function dep_00534328(A, B: TNode): Boolean; function dep_005304F8(A, B: TNode): Boolean; function dep_005308C8: Pointer;
  function dep_005308F0(N: TNode): Boolean; function dep_0053066C: Boolean; function dep_00534C80: Boolean; function dep_005341A4(A, B, C: TNode): Boolean;
  function dep_00534CB4: Boolean; function dep_0053413C(A, B: TNode): Boolean; function dep_00533F48(A, B: TNode; var X: Byte): Boolean;
end;
TTok = class(TObject) F4: Integer; F8: string; Pad0: array[0..$14-$C-1] of Byte; F14: Byte; F15: Byte; Pad1: array[0..$20-$16-1] of Byte; F20: Byte; end;
TLex = class(TObject) Pad0: array[0..$24-5] of Byte; F24, F28: TTok; function dep_00517DB4(B: Byte): Boolean; procedure dep_00517C98(T: TTok); end;
TX = class(TObject) Pad0: array[0..$38-5] of Byte; F38: TParser; F3C: TLex;
  procedure Err(const Msg: string; Name: string; X: Integer); virtual; abstract;
  function dep_00538F84(var N: TNode): Boolean;
  function sub_0053A2E4(P1: TNode; var P2: TNode): Boolean;
end;
function dep_0051F6D8(const S: string): Boolean;
function dep_0051F6F4(const S: string): Boolean;
function dep_0040BE30(const A, B: string): Boolean;
implementation
const
SNE = 'Syntax error: Line: %d, Column: %d: Name expected';
SUN = 'Syntax error: Line: %d, Column: %d: Unknown Name';
SIE = 'Internal error: Line: %d, Column: %d: Parser flow corrupted';
SLP = 'Syntax error: Line: %d, Column: %d: ''('' expected';
SRP = 'Syntax error: Line: %d, Column: %d: '')'' expected';
SIT = 'Syntax error: Line: %d, Column: %d: Invalid type';
SRB = 'Syntax error: Line: %d, Column: %d: '']'' expected';
SCP = 'Syntax error: Line: %d, Column: %d: Can''t pass function argument';
function TTab.dep_0051FC50(const S: string): TNode; begin Result := nil; end;
function TTab.dep_0051FC68(const S: string): TNode; begin Result := nil; end;
function TNode.dep_0051F3F4: Boolean; begin Result := False; end;
function TNode.dep_0051F254: Boolean; begin Result := False; end;
function TNode.dep_0051F2A8: Boolean; begin Result := False; end;
function TNode.dep_0051F238: Boolean; begin Result := False; end;
function TNode.dep_0051F500: Boolean; begin Result := False; end;
function TNode.dep_0051F3AC: Boolean; begin Result := False; end;
function TNode.dep_0051F270: Boolean; begin Result := False; end;
function TNode.dep_0051F420: Boolean; begin Result := False; end;
function TNode.dep_0051F3C8: Boolean; begin Result := False; end;
function TScope.dep_0051FC8C(const S: string): TNode; begin Result := nil; end;
function TScope.dep_0051FCA4(const S: string): TNode; begin Result := nil; end;
function TScope.dep_0051FCB0(const S: string): TNode; begin Result := nil; end;
function TParser.dep_0052F550: TScope; begin Result := nil; end;
function TParser.dep_00534210(A, B: TNode): Boolean; begin Result := False; end;
function TParser.dep_00534398(N: TNode): Boolean; begin Result := False; end;
function TParser.dep_00534450(N: TNode): Boolean; begin Result := False; end;
function TParser.dep_00534510(N: TNode): Boolean; begin Result := False; end;
function TParser.dep_00534328(A, B: TNode): Boolean; begin Result := False; end;
function TParser.dep_005304F8(A, B: TNode): Boolean; begin Result := False; end;
function TParser.dep_005308C8: Pointer; begin Result := nil; end;
function TParser.dep_005308F0(N: TNode): Boolean; begin Result := False; end;
function TParser.dep_0053066C: Boolean; begin Result := False; end;
function TParser.dep_00534C80: Boolean; begin Result := False; end;
function TParser.dep_005341A4(A, B, C: TNode): Boolean; begin Result := False; end;
function TParser.dep_00534CB4: Boolean; begin Result := False; end;
function TParser.dep_0053413C(A, B: TNode): Boolean; begin Result := False; end;
function TParser.dep_00533F48(A, B: TNode; var X: Byte): Boolean; begin Result := False; end;
function TLex.dep_00517DB4(B: Byte): Boolean; begin Result := False; end;
procedure TLex.dep_00517C98(T: TTok); begin end;
function TX.dep_00538F84(var N: TNode): Boolean; begin Result := False; end;
function dep_0051F6D8(const S: string): Boolean; begin Result := False; end;
function dep_0051F6F4(const S: string): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function TX.sub_0053A2E4(P1: TNode; var P2: TNode): Boolean;
var R, S4, S8: TNode;
begin
  Result := False;
  if (F3C.F24.F20 <> 47) and (F3C.F24.F14 <> 5) then begin Err(SNE, '', 0); Exit; end;
  if P1.dep_0051F3F4 then begin
    if F3C.F28.F14 = 14 then R := P1.F18.dep_0051FC50(F3C.F24.F8) else R := P1.F18.dep_0051FC68(F3C.F24.F8);
    if (R <> nil) and (R.F10 * [e13, e14] <> []) and not dep_0040BE30('self', P1.F4) then begin Err(SUN, '', 0); Exit; end;
    if R.dep_0051F254 then begin
      if not F38.dep_00534210(P1, R) then Exit;
      R := F38.F28;
    end;
  end else begin
    if P1 <> nil then begin Err(SIE, '', 0); Exit; end;
    if F3C.F28.F14 = 14 then begin
      if dep_0051F6D8(F3C.F24.F8) then begin
        if not F3C.dep_00517DB4(14) then begin Err(SLP, '', 0); Exit; end;
        if not dep_00538F84(P2) then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
        if P2 = nil then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
        if not F38.dep_00534398(P2) then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
        R := F38.F28;
        if not F3C.dep_00517DB4(15) then begin Err(SRP, '', 0); Exit; end;
      end else if dep_0051F6F4(F3C.F24.F8) then begin
        if not F3C.dep_00517DB4(14) then begin Err(SLP, '', 0); Exit; end;
        if not dep_00538F84(P2) then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
        if P2 = nil then P2 := F38.dep_0052F550.dep_0051FC8C(F3C.F24.F8);
        if P2 = nil then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
        if not F38.dep_00534450(P2) then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
        R := F38.F28;
        if not F3C.dep_00517DB4(15) then begin Err(SRP, '', 0); Exit; end;
      end else
        R := F38.dep_0052F550.dep_0051FC8C(F3C.F24.F8);
      if R = nil then begin
        R := F38.dep_0052F550.dep_0051FCB0(F3C.F24.F8);
        if R <> nil then begin
          if not F3C.dep_00517DB4(14) then begin Err(SLP, '', 0); Exit; end;
          if not dep_00538F84(P2) then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
          if P2.dep_0051F238 then begin
            if not F38.dep_00534510(P2) then Exit;
            P2 := F38.F28;
          end;
          if not P2.dep_0051F500 then begin Err(SIT, F3C.F24.F8, 0); Exit; end;
          if not F3C.dep_00517DB4(15) then begin Err(SRB, '', 0); Exit; end;
          if not F38.dep_00534328(P2, R) then Exit;
          R := F38.F28;
        end;
      end;
    end else
      R := F38.dep_0052F550.dep_0051FCA4(F3C.F24.F8);
    if (R <> nil) and ((e12 in R.F10) or (e14 in R.F10) or (e13 in R.F10)) and R.dep_0051F254 and R.F8.dep_0051F2A8 then begin
      if F3C.F28.F14 = 14 then S4 := F38.dep_0052F550.dep_0051FC8C('self') else S4 := F38.dep_0052F550.dep_0051FCA4('self');
      if S4.dep_0051F3F4 then
        if sub_0053A2E4(S4, P2) then R := P2;
    end;
  end;
  if R = nil then begin Err(SUN, F3C.F24.F8, 0); Exit; end;
  if R.dep_0051F3AC then begin
    if not F38.dep_005304F8(R, P1) then Exit;
    if F3C.dep_00517DB4(14) then
      while not F3C.dep_00517DB4(15) do begin
        if F38.dep_005308C8 = nil then begin Err(SCP, '', 0); Exit; end;
        if not dep_00538F84(P2) then Exit;
        if P2.dep_0051F238 then begin
          if not F38.dep_00534510(P2) then Break;
          P2 := F38.F28;
        end;
        if not P2.dep_0051F270 then Exit;
        if not F38.dep_005308F0(P2) then Exit;
        if F3C.dep_00517DB4(22) and (F3C.F28.F14 = 15) then Exit;
      end;
    if not F38.dep_0053066C then Exit;
    R := F38.F28;
  end;
  if R.dep_0051F420 and (F3C.F28.F14 = 16) then begin
    if not F3C.dep_00517DB4(16) then begin Err(SRB, '', 0); Exit; end;
    if not dep_00538F84(P2) then Exit;
    if P2.dep_0051F238 then begin
      if not F38.dep_00534510(P2) then Exit;
      P2 := F38.F28;
    end;
    if not P2.dep_0051F270 then begin Err(SIT, F3C.F24.F8, 0); Exit; end;
    if not F3C.dep_00517DB4(17) then begin Err(SRB, '', 0); Exit; end;
    if F3C.F28.F14 = 7 then begin
      F3C.dep_00517C98(F3C.F28);
      if not F38.dep_00534C80 then Exit;
      if not dep_00538F84(S8) then Exit;
      if S8.dep_0051F238 then begin
        if not F38.dep_00534510(S8) then Exit;
        S8 := F38.F28;
      end;
      if not F38.dep_005341A4(R, P2, S8) then Exit;
      if not F38.dep_00534CB4 then Exit;
      R := F38.F28;
    end else begin
      if not F38.dep_0053413C(R, P2) then Exit;
      R := F38.F28;
    end;
  end;
  if R.dep_0051F3C8 then
    while F3C.dep_00517DB4(16) do begin
      repeat
        if not dep_00538F84(P2) then Exit;
        if P2.dep_0051F238 then begin
          if not F38.dep_00534510(P2) then Exit;
          P2 := F38.F28;
        end;
        if not P2.dep_0051F270 then Exit;
        if not F38.dep_00533F48(R, P2, F3C.F28.F15) then Exit;
        R := F38.F28;
      until not F3C.dep_00517DB4(22);
      if not F3C.dep_00517DB4(17) then begin Err(SRB, '', 0); Exit; end;
    end;
  if R.dep_0051F3F4 and F3C.dep_00517DB4(20) then begin
    if not F3C.dep_00517DB4(5) then begin Err(SNE, '', 0); Exit; end;
    if not sub_0053A2E4(R, P2) then Exit;
    R := P2;
  end;
  P2 := R;
  Result := True;
end;
end.
