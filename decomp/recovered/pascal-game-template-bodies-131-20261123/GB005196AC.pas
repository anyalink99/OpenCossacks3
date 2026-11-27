unit GB005196AC;
interface
type
  TK = class(TObject)
    Pad0: array[0..$2C-5] of Byte;
    F2C: Byte;
    function dep_0051F2C8: Boolean;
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
    function dep_00519CE4(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
    function sub_005196AC(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
  end;
implementation
function TK.dep_0051F2C8: Boolean; begin Result := False; end;
procedure TP1.dep_00517C98; begin end;
function TX.dep_00519CE4(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean; begin Result := False; end;
function TX.sub_005196AC(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
var Op1, Op2: Byte; L10: TK; L20: Variant;
begin
  Result := dep_00519CE4(P1, P2, L10, L20);
  Op1 := P1.F28.F14;
  Op2 := P1.F28.F20;
  while Result and ((Op1 in [$19..$1A]) or ((Op2 in [$1E..$1F]) and L10.dep_0051F2C8)) do
  begin
    P1.dep_00517C98;
    Result := False;
    if not dep_00519CE4(P1, P2, Q, V) then Break;
    case Op1 of
      $19: L20 := L20 + V;
      $1A: L20 := L20 - V;
    else
      case Op2 of
        $1E: L20 := Integer(L20) or Integer(V);
        $1F: L20 := Integer(L20) xor Integer(V);
      end;
    end;
    case L10.F2C of
      4:
        case Q.F2C of
          4: L10 := L10;
        else
          Break;
        end;
      2:
        case Q.F2C of
          2: L10 := L10;
          3: L10 := Q;
        else
          Break;
        end;
      3:
        case Q.F2C of
          2: L10 := L10;
          3: L10 := L10;
        else
          Break;
        end;
    else
      Break;
    end;
    Op1 := P1.F28.F14;
    Op2 := P1.F28.F20;
    Result := True;
  end;
  V := L20;
  Q := L10;
end;
end.
