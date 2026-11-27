unit GB00539E40;
interface
type
TT18 = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
end;
TObj = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TT18;
  function dep_0051F270: Boolean;
end;
PObj = ^TObj;
TTok = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
  Pad1: array[0..$20-$15-1] of Byte;
  F20: Byte;
end;
TF3C = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TTok;
  procedure dep_00517C98;
end;
TF38 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TObj;
  function dep_00530FC8(A: TObj; B: TObj): Boolean;
  function dep_0053136C(A: TObj; B: TObj): Boolean;
  function dep_00531F34(A: TObj; B: TObj): Boolean;
  function dep_00531CD0(A: TObj; B: TObj): Boolean;
  function dep_005325E4(A: TObj; B: TObj): Boolean;
  function dep_005321D0(A: TObj; B: TObj): Boolean;
  function dep_005323E8(A: TObj; B: TObj): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TF38;
  F3C: TF3C;
  function dep_00539FE4(var O: TObj): Boolean;
  function sub_00539E40(var P: TObj): Boolean;
end;
implementation
function TObj.dep_0051F270: Boolean; begin Result := False; end;
procedure TF3C.dep_00517C98; begin end;
function TF38.dep_00530FC8(A: TObj; B: TObj): Boolean; begin Result := False; end;
function TF38.dep_0053136C(A: TObj; B: TObj): Boolean; begin Result := False; end;
function TF38.dep_00531F34(A: TObj; B: TObj): Boolean; begin Result := False; end;
function TF38.dep_00531CD0(A: TObj; B: TObj): Boolean; begin Result := False; end;
function TF38.dep_005325E4(A: TObj; B: TObj): Boolean; begin Result := False; end;
function TF38.dep_005321D0(A: TObj; B: TObj): Boolean; begin Result := False; end;
function TF38.dep_005323E8(A: TObj; B: TObj): Boolean; begin Result := False; end;
function TX.dep_00539FE4(var O: TObj): Boolean; begin Result := False; end;
function TX.sub_00539E40(var P: TObj): Boolean;
var T1, T2: Byte; L: TObj;
begin
  Result := dep_00539FE4(L);
  with F3C.F28 do
  begin
    T1 := F14;
    T2 := F20;
  end;
  while Result and ((T1 in [$17, $18]) or (T2 in [$21, $22]) or
    ((T2 in [$1D, $23, $24]) and L.dep_0051F270 and (L.F18.F2C = 2))) do
  begin
    F3C.dep_00517C98;
    if not L.dep_0051F270 then
    begin
      Result := False;
      Break;
    end;
    Result := dep_00539FE4(P);
    if not Result then
      Break;
    if not P.dep_0051F270 then
    begin
      Result := False;
      Break;
    end;
    case T1 of
      $17: Result := F38.dep_00530FC8(L, P);
      $18: Result := F38.dep_0053136C(L, P);
    else
      case T2 of
        $21: Result := F38.dep_00531F34(L, P);
        $22: Result := F38.dep_00531CD0(L, P);
        $1D: Result := F38.dep_005325E4(L, P);
        $23: Result := F38.dep_005321D0(L, P);
        $24: Result := F38.dep_005323E8(L, P);
      end;
    end;
    L := F38.F28;
    with F3C.F28 do
    begin
      T1 := F14;
      T2 := F20;
    end;
  end;
  P := L;
end;
end.
