unit GB005362FC;
interface
type
TQ = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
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
  function V10(P: TQ): Boolean; virtual;
end;
TL = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24: Byte;
  function dep_0051F238: Boolean;
  function dep_0051F47C: Boolean;
  function dep_0051F21C: Boolean;
  function dep_0051F254: Boolean;
  function dep_0051F270: Boolean;
end;
TR = class(TObject)
  function dep_0051FCC8(P: Pointer): TL;
end;
TP = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TL;
  function dep_00530E4C: Integer;
  function dep_00530E8C(A: Integer): Boolean;
  function dep_00530F90(A: Integer): Boolean;
  function dep_00534C80: Boolean;
  function dep_00534CB4: Boolean;
  function dep_00534C38: Boolean;
  function dep_00534A98(const S: AnsiString; A, B: Integer): Boolean;
  function dep_00530E14(const V: Variant; A: Integer): Integer;
  function dep_00532D38(A: TL; B, C: Integer): Boolean;
  function dep_0052F550: TR;
  function dep_00531628(A: TL; B: Integer): Boolean;
  function dep_00531938(A: TL; B: Integer): Boolean;
  function dep_0053464C(A, B: TL): Boolean;
  function dep_00534510(A: TL): Boolean;
  function dep_005332B4(A, B: TL; C: Integer): Boolean;
  function dep_00532F0C(A, B: TL; C: Integer): Boolean;
end;
TS = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
end;
TC = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Pointer;
  Pad1: array[0..$14-$C-1] of Byte;
  F14: Byte;
  Pad2: array[0..$20-$15-1] of Byte;
  F20: Byte;
end;
TB = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TS;
  F28: TC;
  function dep_00517DB4(K: Byte): Boolean;
  function dep_00519134(K: Byte): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TP;
  F3C: TB;
  procedure Err(const S: AnsiString; A: Pointer = nil; B: Integer = 0); virtual;
  function dep_00538F84(var P: TL): Boolean;
  function dep_00537CB4: Boolean;
  function dep_005380A0: Boolean;
  function dep_005383B0: Boolean;
  function dep_00536038: Boolean;
  function dep_00535774: Boolean;
  function sub_005362FC: Boolean;
end;
function dep_0051F578: Integer;
procedure dep_0041E1A0(var V: TVarData; B: Boolean);
procedure dep_0041DFD0(var V: TVarData; I: Integer; R: ShortInt);
function dep_0051F560: Integer;
implementation
function TL.dep_0051F238: Boolean; begin end;
function TL.dep_0051F47C: Boolean; begin end;
function TL.dep_0051F21C: Boolean; begin end;
function TL.dep_0051F254: Boolean; begin end;
function TL.dep_0051F270: Boolean; begin end;
function TR.dep_0051FCC8(P: Pointer): TL; begin end;
function TP.dep_00530E4C: Integer; begin end;
function TP.dep_00530E8C(A: Integer): Boolean; begin end;
function TP.dep_00530F90(A: Integer): Boolean; begin end;
function TP.dep_00534C80: Boolean; begin end;
function TP.dep_00534CB4: Boolean; begin end;
function TP.dep_00534C38: Boolean; begin end;
function TP.dep_00534A98(const S: AnsiString; A, B: Integer): Boolean; begin end;
function TP.dep_00530E14(const V: Variant; A: Integer): Integer; begin end;
function TP.dep_00532D38(A: TL; B, C: Integer): Boolean; begin end;
function TP.dep_0052F550: TR; begin end;
function TP.dep_00531628(A: TL; B: Integer): Boolean; begin end;
function TP.dep_00531938(A: TL; B: Integer): Boolean; begin end;
function TP.dep_0053464C(A, B: TL): Boolean; begin end;
function TP.dep_00534510(A: TL): Boolean; begin end;
function TP.dep_005332B4(A, B: TL; C: Integer): Boolean; begin end;
function TP.dep_00532F0C(A, B: TL; C: Integer): Boolean; begin end;
function TB.dep_00517DB4(K: Byte): Boolean; begin end;
function TB.dep_00519134(K: Byte): Boolean; begin end;
procedure TX.Err(const S: AnsiString; A: Pointer = nil; B: Integer = 0); begin end;
function TX.dep_00538F84(var P: TL): Boolean; begin end;
function TX.dep_00537CB4: Boolean; begin end;
function TX.dep_005380A0: Boolean; begin end;
function TX.dep_005383B0: Boolean; begin end;
function TX.dep_00536038: Boolean; begin end;
function TX.dep_00535774: Boolean; begin end;
function dep_0051F578: Integer; begin Result := 0; end;
function dep_0051F560: Integer; begin Result := 0; end;
procedure dep_0041E1A0(var V: TVarData; B: Boolean); begin end;
procedure dep_0041DFD0(var V: TVarData; I: Integer; R: ShortInt); begin end;
procedure TQ.V0; begin end; procedure TQ.V1; begin end; procedure TQ.V2; begin end; procedure TQ.V3; begin end; procedure TQ.V4; begin end;
procedure TQ.V5; begin end; procedure TQ.V6; begin end; procedure TQ.V7; begin end; procedure TQ.V8; begin end; procedure TQ.V9; begin end;
function TQ.V10(P: TQ): Boolean; begin Result := False; end;
const SLoop = 'Syntax error: Line: %d, Column: %d: Invalid loop declaration'; SSemi = 'Syntax error: Line: %d, Column: %d: '';'' expected';
function TX.sub_005362FC: Boolean;
var B: Byte; A8, AC, A10: TL; A14, A18: Integer; Flag: Boolean; S: AnsiString; V2, V3: Integer;
begin
  Result := False;
  if not F3C.dep_00519134($B) then Exit;
  A14 := F38.dep_00530E4C;
  V2 := F38.dep_00530E4C;
  A18 := F38.dep_00530E4C;
  V3 := 0;
  if F3C.dep_00517DB4($10) then begin
    if not F3C.dep_00517DB4(5) then begin Err('Syntax error: Line: %d, Column: %d: Name expected'); Exit; end;
    S := F3C.F24.F8;
    if not F3C.dep_00517DB4($11) then begin Err('Syntax error: Line: %d, Column: %d: '']'' expected'); Exit; end;
  end;
  if F3C.dep_00517DB4($E) then begin
    if not F3C.dep_00517DB4($13) then begin
      repeat
        with F3C.F28 do
          if (F14 = 5) or (F20 = $2F) then begin
            if not F38.dep_00534C80 then Exit;
            if not dep_00538F84(AC) then Exit;
            if not F38.dep_00534CB4 then Exit;
          end else begin
            if F20 = $14 then begin if not dep_00537CB4 then Exit; end
            else if F20 = $15 then begin if not dep_005380A0 then Exit; end
            else if F20 = $16 then begin if not dep_005383B0 then Exit; end
            else if F20 = $17 then begin if not dep_00536038 then Exit; end
            else begin Err(SLoop); Exit; end;
          end;
      until not F3C.dep_00517DB4($16);
      if not F3C.dep_00517DB4($13) then begin Err(SSemi); Exit; end;
    end;
    if not F38.dep_00530E8C(A14) then Exit;
    if not F3C.dep_00517DB4($13) then begin
      if not F38.dep_00534C80 then Exit;
      if not dep_00538F84(A10) then Exit;
      if A10.dep_0051F238 then V3 := Integer(A10)
      else if A10.dep_0051F47C then begin
        V3 := F38.dep_00530E4C;
        if A10.dep_0051F21C then begin
          if A10.F24 = 0 then
            if not F38.dep_00530F90(V3) then Exit;
        end else
          if not F38.dep_00532D38(A10, F38.dep_00530E14(False, dep_0051F578), V3) then Exit;
      end else begin Err('Syntax error: Line: %d, Column: %d: Expression expected'); Exit; end;
      if not F38.dep_00534CB4 then Exit;
      if not F3C.dep_00517DB4($13) then begin Err(SSemi); Exit; end;
    end;
    if V3 = 0 then V3 := F38.dep_00530E4C;
    if not F38.dep_00530F90(A18) then Exit;
    if not F38.dep_00530E8C(V2) then Exit;
    if not F3C.dep_00517DB4($F) then begin
      repeat
        with F3C.F28 do
          if (F14 = 5) or (F20 = $2F) then begin
            if not F38.dep_00534C80 then Exit;
            if not dep_00538F84(AC) then Exit;
            if not F38.dep_00534CB4 then Exit;
          end else begin Err(SLoop); Exit; end;
      until not F3C.dep_00517DB4($16);
      if not F3C.dep_00517DB4($F) then begin Err(SSemi); Exit; end;
    end;
    if not F38.dep_00530F90(A14) then Exit;
    if not F3C.dep_00519134($E) then begin Err(SLoop); Exit; end;
    if not F38.dep_00530E8C(A18) then Exit;
    if not F38.dep_00534A98(S, V2, V3) then Exit;
    if not dep_00535774 then Exit;
    if not F38.dep_00534C38 then Exit;
    if not F38.dep_00530F90(V2) then Exit;
    if not F38.dep_00530E8C(V3) then Exit;
  end else begin
    V3 := F38.dep_00530E4C;
    with F3C.F28 do
      if (F14 = 5) or (F20 = $2F) then begin
        AC := F38.dep_0052F550.dep_0051FCC8(F3C.F28.F8);
        if not AC.dep_0051F254 then begin Err('Syntax error: Line: %d, Column: %d: Variable expected'); Exit; end;
        if AC.F18.F2C <> 2 then begin Err('Syntax error: Line: %d, Column: %d: Integer type expected'); Exit; end;
        if not F38.dep_00534C80 then Exit;
        if not dep_00538F84(A8) then Exit;
        if not F38.dep_00534CB4 then Exit;
      end else begin Err(SLoop); Exit; end;
    if F3C.dep_00519134($F) then Flag := True
    else if F3C.dep_00519134($10) then Flag := False
    else begin Err(SLoop); Exit; end;
    if not F38.dep_00530F90(A14) then Exit;
    if not F38.dep_00530E8C(V2) then Exit;
    if Flag then begin
      if not F38.dep_00531628(AC, F38.dep_00530E14(1, dep_0051F560)) then Exit;
    end else
      if not F38.dep_00531938(AC, F38.dep_00530E14(1, dep_0051F560)) then Exit;
    if not F38.dep_0053464C(AC, F38.F28) then Exit;
    if not F38.dep_00530E8C(A14) then Exit;
    if not F38.dep_00534C80 then Exit;
    if not dep_00538F84(A10) then Exit;
    if A10.dep_0051F238 then begin
      if not F38.dep_00534510(A10) then Exit;
      A10 := F38.F28;
    end;
    if not A10.dep_0051F270 or not AC.F18.V10(A10.F18) then begin Err(SLoop); Exit; end;
    if Flag then begin
      if not F38.dep_005332B4(AC, A10, V3) then Exit;
    end else
      if not F38.dep_00532F0C(AC, A10, V3) then Exit;
    if not F38.dep_00534CB4 then Exit;
    if not F3C.dep_00519134($E) then begin Err(SLoop); Exit; end;
    if not F38.dep_00530E8C(A18) then Exit;
    if not F38.dep_00534A98(S, V2, V3) then Exit;
    if not dep_00535774 then Exit;
    if not F38.dep_00534C38 then Exit;
    if not F38.dep_00530F90(V2) then Exit;
    if not F38.dep_00530E8C(V3) then Exit;
  end;
  Result := True;
end;
end.
