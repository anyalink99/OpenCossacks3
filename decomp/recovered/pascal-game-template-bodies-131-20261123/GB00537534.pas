unit GB00537534;
interface
type
  TA = class(TObject)
    Pad0: array[0..$24-5] of Byte;
    F24: Byte;
    function dep_0051F238: Boolean;
    function dep_0051F21C: Boolean;
    function dep_0051F47C: Boolean;
  end;
  T24 = class(TObject)
    Pad0: array[0..3] of Byte;
    F8: AnsiString;
  end;
  T3C = class(TObject)
    Pad0: array[0..$24-5] of Byte;
    F24: T24;
    function dep_00519134(K: Byte): Boolean;
    function dep_00517DB4(K: Byte): Boolean;
  end;
  T38 = class(TObject)
    function dep_00530E4C: TObject;
    function dep_00530F90(C: TObject): Boolean;
    function dep_00530E8C(C: TObject): Boolean;
    function dep_00530E14(const V: Variant; X: TObject): TObject;
    function dep_0053365C(L: TA; X: TObject; C: TObject): Boolean;
    function dep_00534A98(const S: AnsiString; A, C: TObject): Boolean;
    function dep_00534C38: Boolean;
    function dep_00534C80: Boolean;
    function dep_00534CB4: Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$38-5] of Byte;
    F38: T38;
    F3C: T3C;
    procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
    function dep_00535B90: Boolean;
    function dep_00538F84(var X: TA): Boolean;
    function sub_00537534: Boolean;
  end;
function dep_0051F578: TObject;
implementation
function dep_0051F578: TObject; begin Result := nil; end;
function TA.dep_0051F238: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TA.dep_0051F47C: Boolean; begin Result := False; end;
function T3C.dep_00519134(K: Byte): Boolean; begin Result := False; end;
function T3C.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function T38.dep_00530E4C: TObject; begin Result := nil; end;
function T38.dep_00530F90(C: TObject): Boolean; begin Result := False; end;
function T38.dep_00530E8C(C: TObject): Boolean; begin Result := False; end;
function T38.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function T38.dep_0053365C(L: TA; X: TObject; C: TObject): Boolean; begin Result := False; end;
function T38.dep_00534A98(const S: AnsiString; A, C: TObject): Boolean; begin Result := False; end;
function T38.dep_00534C38: Boolean; begin Result := False; end;
function T38.dep_00534C80: Boolean; begin Result := False; end;
function T38.dep_00534CB4: Boolean; begin Result := False; end;
procedure TX.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TX.dep_00535B90: Boolean; begin Result := False; end;
function TX.dep_00538F84(var X: TA): Boolean; begin Result := False; end;
function TX.sub_00537534: Boolean;
var L8: TA; B: TObject; S: AnsiString; C, A: TObject;
begin
  Result := False;
  if not F3C.dep_00519134(9) then Exit;
  if F3C.dep_00517DB4($10) then
  begin
    if not F3C.dep_00517DB4(5) then
    begin
      V00('Syntax error: Line: %d, Column: %d: Invalid loop declaration', nil, 0);
      Exit;
    end;
    S := F3C.F24.F8;
    if not F3C.dep_00517DB4($11) then
    begin
      V00('Syntax error: Line: %d, Column: %d: '']'' expected', nil, 0);
      Exit;
    end;
  end;
  A := F38.dep_00530E4C;
  A := A;
  B := F38.dep_00530E4C;
  C := F38.dep_00530E4C;
  C := C;
  if not F38.dep_00530E8C(B) then Exit;
  if not F38.dep_00534A98(S, A, C) then Exit;
  if not dep_00535B90 then Exit;
  if not F38.dep_00534C38 then Exit;
  if not F3C.dep_00519134($A) then Exit;
  if not F38.dep_00530E8C(A) then Exit;
  if not F38.dep_00534C80 then Exit;
  if not dep_00538F84(L8) then Exit;
  if L8.dep_0051F238 then
  begin
    if not F38.dep_00530F90(C) then Exit;
    if not F38.dep_00530E8C(L8) then Exit;
  end
  else if L8.dep_0051F47C then
  begin
    if L8.dep_0051F21C then
    begin
      if L8.F24 <> 0 then
        if not F38.dep_00530F90(C) then Exit;
    end
    else
      if not F38.dep_0053365C(L8, F38.dep_00530E14(False, dep_0051F578), C) then Exit;
  end
  else
  begin
    V00('Syntax error: Line: %d, Column: %d: Expression expected', nil, 0);
    Exit;
  end;
  if not F38.dep_00534CB4 then Exit;
  if not F38.dep_00530F90(B) then Exit;
  if not F38.dep_00530E8C(C) then Exit;
  Result := True;
end;
end.
