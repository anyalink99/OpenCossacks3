unit GB00535B90;
interface
type
TT = packed record
  Pad0: array[0..$13] of Byte;
  F14: Byte;
  F15: Integer;
  F19: Integer;
  Pad1: array[0..2] of Byte;
  F20: Byte;
end;
PT = ^TT;
TA = class(TObject)
  function dep_00534C80: Boolean;
  function dep_00534CB4: Boolean;
  function dep_00534988(B: Boolean; X, Y: Integer): Boolean;
end;
TB = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: PT;
  function dep_00519134(K: Byte): Boolean;
  procedure dep_00517C98;
  function dep_00517DB4(K: Byte): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TA;
  F3C: TB;
  procedure V0(const S: string; A, B: Integer); virtual; abstract;
  function dep_00538BDC: Boolean;
  function dep_00537CB4: Boolean;
  function dep_005380A0: Boolean;
  function dep_005383B0: Boolean;
  function dep_005362FC: Boolean;
  function dep_00537534: Boolean;
  function dep_00538690: Boolean;
  function dep_00537364: Boolean;
  function dep_00538CBC: Boolean;
  function dep_005389CC: Boolean;
  function dep_00535B90: Boolean;
  function dep_00538998: Boolean;
  function dep_00537844: Boolean;
  function dep_00536038: Boolean;
  function dep_00536C4C: Boolean;
  function dep_00538F84(var X: TObject): Boolean;
  function sub_00535B90: Boolean;
end;
function dep_0051F238(X: TObject): Boolean;
implementation
const SInv = 'Syntax error: Line: %d, Column: %d: Invalid expression';
function TA.dep_00534C80: Boolean; begin Result := False; end;
function TA.dep_00534CB4: Boolean; begin Result := False; end;
function TA.dep_00534988(B: Boolean; X, Y: Integer): Boolean; begin Result := False; end;
function TB.dep_00519134(K: Byte): Boolean; begin Result := False; end;
procedure TB.dep_00517C98; begin end;
function TB.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function TX.dep_00538BDC: Boolean; begin Result := False; end;
function TX.dep_00537CB4: Boolean; begin Result := False; end;
function TX.dep_005380A0: Boolean; begin Result := False; end;
function TX.dep_005383B0: Boolean; begin Result := False; end;
function TX.dep_005362FC: Boolean; begin Result := False; end;
function TX.dep_00537534: Boolean; begin Result := False; end;
function TX.dep_00538690: Boolean; begin Result := False; end;
function TX.dep_00537364: Boolean; begin Result := False; end;
function TX.dep_00538CBC: Boolean; begin Result := False; end;
function TX.dep_005389CC: Boolean; begin Result := False; end;
function TX.dep_00535B90: Boolean; begin Result := False; end;
function TX.dep_00538998: Boolean; begin Result := False; end;
function TX.dep_00537844: Boolean; begin Result := False; end;
function TX.dep_00536038: Boolean; begin Result := False; end;
function TX.dep_00536C4C: Boolean; begin Result := False; end;
function TX.dep_00538F84(var X: TObject): Boolean; begin Result := False; end;
function dep_0051F238(X: TObject): Boolean; begin Result := False; end;
function TX.sub_00535B90: Boolean;
const
  SInv = 'Syntax error: Line: %d, Column: %d: Invalid expression';
  SSemi = 'Syntax error: Line: %d, Column: %d: '';'' expected';
var
  X: TObject;
  T: PT;
  B: Boolean;
begin
  Result := False;
  B := F3C.dep_00519134(26);
  if B then
    if not F38.dep_00534C80 then Exit;
  while True do
  begin
    while F3C.dep_00517DB4(19) do ;
    T := F3C.F28;
    if T.F14 = 5 then
    begin
      if not (F38.dep_00534988(False, T.F19, T.F15) and F38.dep_00534C80 and dep_00538F84(X)) then Exit;
      if dep_0051F238(X) then
      begin
        V0(SInv, 0, 0);
        Exit;
      end;
      if not F38.dep_00534CB4 then Exit;
    end
    else
      case T.F20 of
      37:
        if not dep_00538BDC then Exit;
      26:
        begin
          if not dep_00535B90 then Exit;
          Continue;
        end;
      4, 5:
        begin
          if not dep_00537844 then Exit;
          Continue;
        end;
      20:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_00537CB4) then Exit;
      21:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_005380A0) then Exit;
      22:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_005383B0) then Exit;
      23:
        if not dep_00536038 then Exit;
      11:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_005362FC) then Exit;
      9:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_00537534) then Exit;
      8:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_00538690) then Exit;
      17:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_00537364) then Exit;
      2:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_00538CBC) then Exit;
      47:
        begin
          if not (F38.dep_00534988(False, T.F19, T.F15) and F38.dep_00534C80 and dep_00538F84(X)) then Exit;
          if dep_0051F238(X) then
          begin
            V0(SInv, 0, 0);
            Exit;
          end;
          if not F38.dep_00534CB4 then Exit;
        end;
      1, 12, 13:
        if not (F38.dep_00534988(False, T.F19, T.F15) and dep_005389CC) then Exit;
      48:
        begin
          if not F38.dep_00534988(True, T.F19, T.F15) then Exit;
          F3C.dep_00517C98;
        end;
      40:
        if not dep_00536C4C then Exit;
      else
        Break;
      end;
    if not dep_00538998 then
    begin
      V0(SSemi, 0, 0);
      Exit;
    end;
  end;
  if B then
  begin
    if not (F3C.dep_00519134(27) and F38.dep_00534CB4) then Exit;
    if not dep_00538998 then
    begin
      V0(SSemi, 0, 0);
      Exit;
    end;
  end;
  Result := True;
  while False and (@Result = nil) do ;
end;
end.
