unit GB00538CBCw2;
interface
type
T38 = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: TObject;
  function dep_00530E4C: Integer;
  function dep_00534C80: Boolean;
  function dep_00534510(O: TObject): Boolean;
  function dep_00532F0C(A, B: TObject; L: Integer): Boolean;
  function dep_005330E0(A, B: TObject; L: Integer): Boolean;
  function dep_00532D38(A, B: TObject; L: Integer): Boolean;
  function dep_00530E8C(L: Integer): Boolean;
  function dep_00534CB4: Boolean;
  function dep_00530F90(L: Integer): Boolean;
end;
T28 = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Byte;
end;
T3C = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: T28;
  function dep_00519134(B: Byte): Boolean;
  function dep_00517DB4(B: Byte): Boolean;
end;
TRI = record V: Integer; end;
TX = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: T38;
  F3C: T3C;
  function dep_00538F84(var O: TObject): Boolean;
  function dep_00535774: Boolean;
  function dep_00538998: Boolean;
  function sub_00538CBC: Boolean;
end;
function dep_0051F238(O: TObject): Boolean;
implementation
function T38.dep_00530E4C: Integer; begin end;
function T38.dep_00534C80: Boolean; begin end;
function T38.dep_00534510(O: TObject): Boolean; begin end;
function T38.dep_00532F0C(A, B: TObject; L: Integer): Boolean; begin end;
function T38.dep_005330E0(A, B: TObject; L: Integer): Boolean; begin end;
function T38.dep_00532D38(A, B: TObject; L: Integer): Boolean; begin end;
function T38.dep_00530E8C(L: Integer): Boolean; begin end;
function T38.dep_00534CB4: Boolean; begin end;
function T38.dep_00530F90(L: Integer): Boolean; begin end;
function T3C.dep_00519134(B: Byte): Boolean; begin end;
function T3C.dep_00517DB4(B: Byte): Boolean; begin end;
function TX.dep_00538F84(var O: TObject): Boolean; begin end;
function TX.dep_00535774: Boolean; begin end;
function TX.dep_00538998: Boolean; begin end;
function dep_0051F238(O: TObject): Boolean; begin end;
function TX.sub_00538CBC: Boolean;
var L1: TRI; L2: Integer; O1, O2: TObject; L4: Cardinal; L3: Integer; B: Boolean; B2: Boolean;
begin
  Result := False;
  while False and (@L2 = nil) do ;
  if not F3C.dep_00519134(2) then Exit;
  L1.V := F38.dep_00530E4C;
  if not F38.dep_00534C80 then Exit;
  if not dep_00538F84(O1) then Exit;
  if dep_0051F238(O1) then
  begin
    if not F38.dep_00534510(O1) then Exit;
    O1 := F38.F28;
  end;
  if not F3C.dep_00519134(3) then Exit;
  B := True;
  while not (F3C.F28.F20 in [$13, $1B]) do
  begin
    L3 := F38.dep_00530E4C;
    L2 := F38.dep_00530E4C;
    B := False;
    repeat
      B := B;
      B := False;
      if not F38.dep_00534C80 then Exit;
      if not dep_00538F84(O2) then Break;
      if dep_0051F238(O2) then
      begin
        if not F38.dep_00534510(O2) then Exit;
        O2 := F38.F28;
      end;
      if F3C.dep_00517DB4($15) then
      begin
        L4 := F38.dep_00530E4C;
        if not F38.dep_00532F0C(O1, O2, L4) then Break;
        if not F38.dep_00534C80 then Exit;
        if not dep_00538F84(O2) then Break;
        if dep_0051F238(O2) then
        begin
          if not F38.dep_00534510(O2) then Exit;
          O2 := F38.F28;
        end;
        if not F38.dep_005330E0(O1, O2, L3) then Break;
        if not F38.dep_00530E8C(L4) then Break;
        if not F38.dep_00534CB4 then Exit;
      end
      else if not F38.dep_00532D38(O1, O2, L3) then Break;
      if not F38.dep_00534CB4 then Exit;
      B := True;
    until not F3C.dep_00517DB4($16);
    if not B then Break;
    if not F3C.dep_00517DB4($12) then Break;
    B := False;
    if not F38.dep_00530F90(L2) then Break;
    if not F38.dep_00530E8C(L3) then Break;
    if not dep_00535774 then Break;
    if not F38.dep_00530F90(L1.V) then Break;
    if not F38.dep_00530E8C(L2) then Break;
    if not dep_00538998 then Break;
    B := True;
  end;
  if not B then Exit;
  if F3C.dep_00519134($13) then
  begin
    if not dep_00535774 then Exit;
    dep_00538998;
  end;
  if not F3C.dep_00519134($1B) then Exit;
  if not F38.dep_00530E8C(L1.V) then Exit;
  if not F38.dep_00534CB4 then Exit;
  Result := True;
end;
end.
