unit GB005199B4;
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
    function dep_005196AC(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
    function sub_005199B4(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
  end;
function dep_0051F578: TObject;
implementation
function dep_0051F578: TObject; begin Result := nil; end;
function TK.dep_0051F2C8: Boolean; begin Result := False; end;
procedure TP1.dep_00517C98; begin end;
function TX.dep_005196AC(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean; begin Result := False; end;
function TX.sub_005199B4(P1: TP1; P2: TObject; var Q: TK; var V: Variant): Boolean;
var Op: Byte; L10: TK; L20: Variant;
begin
  Result := dep_005196AC(P1, P2, L10, L20);
  Op := P1.F28.F14;
  while Result and (Op in [8..13]) do
  begin
    P1.dep_00517C98;
    Result := False;
    if not dep_005196AC(P1, P2, Q, V) then Break;
    case L10.F2C of
      4:
        case Q.F2C of
          4: ;
        else
          Break;
        end;
      2:
        case Q.F2C of
          2: ;
          3: ;
        else
          Break;
        end;
      3:
        case Q.F2C of
          2: ;
          3: ;
        else
          Break;
        end;
      5:
        case Q.F2C of
          5: ;
        else
          Break;
        end;
    else
      Break;
    end;
    case Op of
      8: L20 := L20 = V;
      10: L20 := L20 < V;
      11: L20 := L20 > V;
      12: L20 := L20 <= V;
      13: L20 := L20 >= V;
      9: L20 := L20 <> V;
    end;
    L10 := TK(dep_0051F578);
    Op := P1.F28.F14;
    Result := True;
  end;
  V := L20;
  Q := L10;
end;
end.
