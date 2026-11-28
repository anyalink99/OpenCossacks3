unit GB00519CE4;
interface
type
  TK = class(TObject)
  end;
  T28 = class(TObject)
    Pad0: array[0..$14-5] of Byte;
    F14: Byte;
    Pad1: array[0..$20-$15-1] of Byte;
    F20: Byte;
  end;
  TP1 = class(TObject)
    Pad0: array[0..$28-5] of Byte;
    F28: T28;
    procedure dep_00517C98;
  end;
  TX = class(TObject)
    function dep_00519F94(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
    function sub_00519CE4(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
  end;
function dep_0051F2E8(N: TK): Boolean;
function dep_0051F2C8(N: TK): Boolean;
function dep_0051F34C(N: TK): Boolean;
function dep_0051F580: TK;
implementation
procedure TP1.dep_00517C98; begin end;
function TX.dep_00519F94(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean; begin Result := False; end;
function dep_0051F2E8(N: TK): Boolean; begin Result := False; end;
function dep_0051F2C8(N: TK): Boolean; begin Result := False; end;
function dep_0051F34C(N: TK): Boolean; begin Result := False; end;
function dep_0051F580: TK; begin Result := nil; end;
function TX.sub_00519CE4(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
var Op1, Op2: Byte; L10: TK; L20: Variant;
begin
  Result := dep_00519F94(P1, P2, L10, L20);
  Op1 := P1.F28.F14;
  Op2 := P1.F28.F20;
  while Result and ((Op1 in [$17..$18]) or (Op2 in [$21..$22]) or ((Op2 in [$1D, $23..$24]) and dep_0051F2C8(L10))) do
  begin
    P1.dep_00517C98;
    Result := False;
    if not dep_00519F94(P1, P2, Q, V) then Break;
    if not dep_0051F2E8(L10) then Break;
    if not dep_0051F2E8(Q) then Break;
    case Op1 of
      $17: L20 := L20 * V;
      $18: L20 := L20 div V;
    else
      if not dep_0051F2C8(L10) then Break;
      if not dep_0051F2C8(Q) then Break;
      case Op2 of
        $21: L20 := Integer(L20) div Integer(V);
        $22: L20 := Integer(L20) mod Integer(V);
        $1D: L20 := Integer(L20) and Integer(V);
        $23: L20 := Integer(L20) shl Integer(V);
        $24: L20 := Integer(L20) shr Integer(V);
      end;
    end;
    if dep_0051F34C(L10) or dep_0051F34C(Q) then
      L10 := dep_0051F580;
    Op1 := P1.F28.F14;
    Op2 := P1.F28.F20;
    Result := True;
  end;
  V := L20;
  Q := L10;
end;
end.
