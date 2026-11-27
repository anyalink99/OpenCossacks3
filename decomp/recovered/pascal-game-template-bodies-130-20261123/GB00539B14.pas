unit GB00539B14;
interface
type
  TN = class(TObject)
    function dep_0051F238: Boolean;
  end;
  T28 = class(TObject)
    Pad0: array[0..$14-5] of Byte;
    F14: Byte;
  end;
  T3C = class(TObject)
    Pad0: array[0..$28-5] of Byte;
    F28: T28;
    procedure dep_00517C98;
  end;
  T38 = class(TObject)
    Pad0: array[0..$28-5] of Byte;
    F28: TN;
    function dep_00534C80: Boolean;
    function dep_00534510(N: TN): Boolean;
    function dep_00534CB4: Boolean;
    function dep_00530E4C: Integer;
    function dep_0053365C(A, B: TN; C: Integer): Boolean;
    function dep_00533488(A, B: TN; C: Integer): Boolean;
    function dep_005330E0(A, B: TN; C: Integer): Boolean;
    function dep_005332B4(A, B: TN; C: Integer): Boolean;
    function dep_00532F0C(A, B: TN; C: Integer): Boolean;
    function dep_00532D38(A, B: TN; C: Integer): Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$38-5] of Byte;
    F38: T38;
    F3C: T3C;
    function dep_00539CD4(var N: TN): Boolean;
    function sub_00539B14(var P1: TN): Boolean;
  end;
implementation
function TN.dep_0051F238: Boolean; begin Result := False; end;
procedure T3C.dep_00517C98; begin end;
function T38.dep_00534C80: Boolean; begin Result := False; end;
function T38.dep_00534510(N: TN): Boolean; begin Result := False; end;
function T38.dep_00534CB4: Boolean; begin Result := False; end;
function T38.dep_00530E4C: Integer; begin Result := 0; end;
function T38.dep_0053365C(A, B: TN; C: Integer): Boolean; begin Result := False; end;
function T38.dep_00533488(A, B: TN; C: Integer): Boolean; begin Result := False; end;
function T38.dep_005330E0(A, B: TN; C: Integer): Boolean; begin Result := False; end;
function T38.dep_005332B4(A, B: TN; C: Integer): Boolean; begin Result := False; end;
function T38.dep_00532F0C(A, B: TN; C: Integer): Boolean; begin Result := False; end;
function T38.dep_00532D38(A, B: TN; C: Integer): Boolean; begin Result := False; end;
function TX.dep_00539CD4(var N: TN): Boolean; begin Result := False; end;
function TX.sub_00539B14(var P1: TN): Boolean;
var
  K: Byte;
  L0: TN;
begin
  Result := dep_00539CD4(L0);
  K := F3C.F28.F14;
  while Result and (K in [8..13]) do
  begin
    F3C.dep_00517C98;
    Result := False;
    if not F38.dep_00534C80 then Break;
    if L0.dep_0051F238 then
    begin
      if not F38.dep_00534510(L0) then Break;
      L0 := F38.F28;
    end;
    if not dep_00539CD4(P1) then Break;
    if P1.dep_0051F238 then
    begin
      if not F38.dep_00534510(P1) then Break;
      P1 := F38.F28;
    end;
    case K of
      8: Result := F38.dep_0053365C(L0, P1, F38.dep_00530E4C);
      10: Result := F38.dep_00533488(L0, P1, F38.dep_00530E4C);
      11: Result := F38.dep_005330E0(L0, P1, F38.dep_00530E4C);
      12: Result := F38.dep_005332B4(L0, P1, F38.dep_00530E4C);
      13: Result := F38.dep_00532F0C(L0, P1, F38.dep_00530E4C);
      9: Result := F38.dep_00532D38(L0, P1, F38.dep_00530E4C);
    end;
    if not Result then Break;
    Result := False;
    if not F38.dep_00534CB4 then Break;
    L0 := F38.F28;
    K := F3C.F28.F14;
    Result := True;
  end;
  P1 := L0;
end;
end.
