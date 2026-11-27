unit GB00539318;
interface
type
  TA = class(TObject)
    Pad0: array[0..$24-5] of Byte;
    F24: Byte;
    function dep_0051F238: Boolean;
    function dep_0051F21C: Boolean;
    function dep_0051F47C: Boolean;
    function dep_0051F254: Boolean;
  end;
  T28 = class(TObject)
    Pad0: array[0..$20-5] of Byte;
    F20: Byte;
  end;
  T3C = class(TObject)
    Pad0: array[0..$28-5] of Byte;
    F28: T28;
    procedure dep_00517C98;
  end;
  T38 = class(TObject)
    Pad0: array[0..$28-5] of Byte;
    F28: TA;
    function dep_00530E4C: TA;
    function dep_00530F90(C: TA): Boolean;
    function dep_00530E8C(C: TA): Boolean;
    function dep_00530E14(const V: Variant; X: TObject): TObject;
    function dep_00532D38(L: TA; X: TObject; C: TA): Boolean;
    function dep_0053365C(L: TA; X: TObject; C: TA): Boolean;
    function dep_00530D0C(X: TObject; Y: TObject): Boolean;
    function dep_0053464C(L: TA; X: TObject): Boolean;
    function dep_00534C80: Boolean;
    function dep_00534CB4: Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$38-5] of Byte;
    F38: T38;
    F3C: T3C;
    procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
    function dep_00539090(var X: TA): Boolean;
    function sub_00539318(var P: TA): Boolean;
  end;
function dep_0051F578: TObject;
implementation
function dep_0051F578: TObject; begin Result := nil; end;
function TA.dep_0051F238: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TA.dep_0051F47C: Boolean; begin Result := False; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
procedure T3C.dep_00517C98; begin end;
function T38.dep_00530E4C: TA; begin Result := nil; end;
function T38.dep_00530F90(C: TA): Boolean; begin Result := False; end;
function T38.dep_00530E8C(C: TA): Boolean; begin Result := False; end;
function T38.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function T38.dep_00532D38(L: TA; X: TObject; C: TA): Boolean; begin Result := False; end;
function T38.dep_0053365C(L: TA; X: TObject; C: TA): Boolean; begin Result := False; end;
function T38.dep_00530D0C(X: TObject; Y: TObject): Boolean; begin Result := False; end;
function T38.dep_0053464C(L: TA; X: TObject): Boolean; begin Result := False; end;
function T38.dep_00534C80: Boolean; begin Result := False; end;
function T38.dep_00534CB4: Boolean; begin Result := False; end;
procedure TX.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TX.dep_00539090(var X: TA): Boolean; begin Result := False; end;
function TX.sub_00539318(var P: TA): Boolean;
const S = 'Syntax error: Line: %d, Column: %d: Boolean type expected';
var Op: Byte; L8, LC, L10, L14, L18: TA;
begin
  Result := dep_00539090(L8);
  Op := F3C.F28.F20;
  while Result and (Op in [$1E..$1F]) and (L8.dep_0051F238 or L8.dep_0051F47C) do
  begin
    F3C.dep_00517C98;
    Result := False;
    LC := F38.dep_00530E4C;
    if Op = $1E then
    begin
      if not L8.dep_0051F238 then
      begin
        if L8.dep_0051F21C then
        begin
          if L8.F24 <> 0 then
            if not F38.dep_00530F90(LC) then Break;
        end
        else
          if not F38.dep_0053365C(L8, F38.dep_00530E14(False, dep_0051F578), LC) then Break;
      end
      else
      begin
        if not F38.dep_00530F90(LC) then Break;
        if not F38.dep_00530E8C(L8) then Break;
      end;
      L8 := nil;
      if not F38.dep_00534C80 then Break;
      if not dep_00539090(P) then Break;
      if not F38.dep_00534CB4 then Break;
      if P.dep_0051F238 then
      begin
        if not F38.dep_00530F90(LC) then Break;
        L8 := P;
      end
      else
      begin
        if not P.dep_0051F47C then
        begin
          V00(S, nil, 0);
          Break;
        end;
        L8 := F38.dep_00530E4C;
        if P.dep_0051F21C then
        begin
          if P.F24 = 0 then
            if not F38.dep_00530F90(L8) then Break;
        end
        else
          if not F38.dep_00532D38(P, F38.dep_00530E14(False, dep_0051F578), L8) then Break;
      end;
    end
    else
    begin
      if L8.dep_0051F238 then
      begin
        if not F38.dep_00530D0C(dep_0051F578, nil) then Break;
        L14 := F38.F28;
        if not F38.dep_0053464C(L14, F38.dep_00530E14(True, dep_0051F578)) then Break;
        L18 := F38.dep_00530E4C;
        if not F38.dep_00530F90(L18) then Break;
        if not F38.dep_00530E8C(L8) then Break;
        if not F38.dep_0053464C(L14, F38.dep_00530E14(False, dep_0051F578)) then Break;
        if not F38.dep_00530E8C(L18) then Break;
        L8 := L14;
      end;
      if not F38.dep_00534C80 then Break;
      if not dep_00539090(P) then Break;
      if not F38.dep_00534CB4 then Break;
      if not (P.dep_0051F238 or P.dep_0051F47C) then
      begin
        V00(S, nil, 0);
        Break;
      end;
      L10 := F38.dep_00530E4C;
      if L8.dep_0051F254 and P.dep_0051F238 then
      begin
        if not F38.dep_00532D38(L8, F38.dep_00530E14(False, dep_0051F578), LC) then Break;
        if not F38.dep_00530F90(L10) then Break;
        if not F38.dep_00530E8C(P) then Break;
        if not F38.dep_00532D38(L8, F38.dep_00530E14(False, dep_0051F578), L10) then Break;
        L8 := L10;
      end
      else if L8.dep_0051F254 and P.dep_0051F254 then
      begin
        L18 := F38.dep_00530E4C;
        if not F38.dep_00532D38(L8, F38.dep_00530E14(False, dep_0051F578), L18) then Break;
        if not F38.dep_00532D38(P, F38.dep_00530E14(False, dep_0051F578), LC) then Break;
        if not F38.dep_00530F90(L10) then Break;
        if not F38.dep_00530E8C(L18) then Break;
        if not F38.dep_00532D38(P, F38.dep_00530E14(False, dep_0051F578), L10) then Break;
        L8 := L10;
      end
      else if L8.dep_0051F254 and P.dep_0051F21C then
      begin
        if P.F24 = 1 then
        begin
          if not F38.dep_0053365C(L8, F38.dep_00530E14(False, dep_0051F578), L10) then Break;
        end
        else
          if not F38.dep_00532D38(L8, F38.dep_00530E14(False, dep_0051F578), L10) then Break;
        L8 := L10;
      end
      else if L8.dep_0051F21C and P.dep_0051F238 then
      begin
        if L8.F24 = 0 then
        begin
          if not F38.dep_00530F90(LC) then Break;
        end
        else
          if not F38.dep_00530F90(L10) then Break;
        if not F38.dep_00530E8C(P) then Break;
        if L8.F24 = 1 then
        begin
          if not F38.dep_00530F90(LC) then Break;
        end
        else
          if not F38.dep_00530F90(L10) then Break;
        L8 := L10;
      end
      else if L8.dep_0051F21C and P.dep_0051F254 then
      begin
        if L8.F24 = 1 then
        begin
          if not F38.dep_0053365C(P, F38.dep_00530E14(False, dep_0051F578), L10) then Break;
        end
        else
          if not F38.dep_00532D38(P, F38.dep_00530E14(False, dep_0051F578), L10) then Break;
        L8 := L10;
      end
      else if L8.dep_0051F21C and P.dep_0051F21C then
        L8 := TA(F38.dep_00530E14(Boolean(L8.F24 xor P.F24), dep_0051F578));
    end;
    if not F38.dep_00530E8C(LC) then Break;
    Op := F3C.F28.F20;
    Result := True;
  end;
  P := L8;
end;
end.
