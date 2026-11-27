unit GB00539090;
interface
type
  TA = class(TObject)
    Pad0: array[0..$24-5] of Byte;
    F24: Byte;
    function dep_0051F238: Boolean;
    function dep_0051F21C: Boolean;
    function dep_0051F47C: Boolean;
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
    function dep_00530E4C: TA;
    function dep_00530F90(C: TA): Boolean;
    function dep_00530E8C(C: TA): Boolean;
    function dep_00530E14(const V: Variant; X: TObject): TObject;
    function dep_00532D38(L: TA; X: TObject; C: TA): Boolean;
    function dep_00534C80: Boolean;
    function dep_00534CB4: Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$38-5] of Byte;
    F38: T38;
    F3C: T3C;
    procedure V00(const S: AnsiString; P: Pointer; I: Integer); virtual;
    function dep_00539B14(var X: TA): Boolean;
    function sub_00539090(var P: TA): Boolean;
  end;
function dep_0051F578: TObject;
implementation
function dep_0051F578: TObject; begin Result := nil; end;
function TA.dep_0051F238: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TA.dep_0051F47C: Boolean; begin Result := False; end;
procedure T3C.dep_00517C98; begin end;
function T38.dep_00530E4C: TA; begin Result := nil; end;
function T38.dep_00530F90(C: TA): Boolean; begin Result := False; end;
function T38.dep_00530E8C(C: TA): Boolean; begin Result := False; end;
function T38.dep_00530E14(const V: Variant; X: TObject): TObject; begin Result := nil; end;
function T38.dep_00532D38(L: TA; X: TObject; C: TA): Boolean; begin Result := False; end;
function T38.dep_00534C80: Boolean; begin Result := False; end;
function T38.dep_00534CB4: Boolean; begin Result := False; end;
procedure TX.V00(const S: AnsiString; P: Pointer; I: Integer); begin end;
function TX.dep_00539B14(var X: TA): Boolean; begin Result := False; end;
function TX.sub_00539090(var P: TA): Boolean;
var Op: Byte; L8, C: TA;
begin
  Result := dep_00539B14(L8);
  Op := F3C.F28.F20;
  while Result and (Op in [$1D]) and (L8.dep_0051F238 or L8.dep_0051F47C) do
  begin
    F3C.dep_00517C98;
    Result := False;
    if not L8.dep_0051F238 then
    begin
      C := F38.dep_00530E4C;
      if L8.dep_0051F21C then
      begin
        if L8.F24 = 0 then
          if not F38.dep_00530F90(C) then Break;
      end
      else
        if not F38.dep_00532D38(L8, F38.dep_00530E14(False, dep_0051F578), C) then Break;
      L8 := C;
    end;
    if not F38.dep_00534C80 then Break;
    if not dep_00539B14(P) then Break;
    if not F38.dep_00534CB4 then Break;
    if P.dep_0051F238 then
    begin
      C := F38.dep_00530E4C;
      if not F38.dep_00530F90(C) then Break;
      if not F38.dep_00530E8C(P) then Break;
      if not F38.dep_00530F90(L8) then Break;
      if not F38.dep_00530E8C(C) then Break;
    end
    else
    begin
      if not P.dep_0051F47C then
      begin
        V00('Syntax error: Line: %d, Column: %d: Boolean type expected', nil, 0);
        Break;
      end;
      if P.dep_0051F21C then
      begin
        if P.F24 = 0 then
          if not F38.dep_00530F90(L8) then Break;
      end
      else
        if not F38.dep_00532D38(P, F38.dep_00530E14(False, dep_0051F578), L8) then Break;
    end;
    Op := F3C.F28.F20;
    Result := True;
  end;
  P := L8;
end;
end.
