unit GB0052A19C;
interface
type
TSub = packed object A: array[0..6] of Byte;
  procedure dep_0051B4DC(N: Integer); end;
TOperand = packed object
  F0, F1, F2, F3, F4, F5: Byte;
  Pad6: array[0..6] of Byte;
  FD: TSub;
  F14: Pointer;
  F18: Byte;
  procedure dep_0051B584(K: Byte);
end;
TInstr = packed record
  Op1: TOperand;
  Op2: TOperand;
  Pad: array[0..1] of Byte;
  F34: Integer;
  F38: Byte;
end;
TO18 = class(TObject)
  function dep_0051F2C8: Boolean;
end;
TOp = class(TObject)
  Pad0: array[4..$17] of Byte;
  F18: TO18;
  Pad1: array[$1C..$1F] of Byte;
  F20: Integer;
  function dep_0051F270: Boolean;
  function dep_0051F28C: Boolean;
  function dep_0051F254: Boolean;
end;
TX = class(TObject)
  function dep_00529208(var I: TInstr): Boolean;
  function dep_0052988C(P2: Integer; A: TOp; P: Pointer; Z, W: Integer): Boolean;
  function sub_0052A19C(P1: Integer; P2: TOp; A: TOp): Boolean;
end;
procedure dep_005290BC(var I: TInstr);
function dep_00522100(var O: TOperand): Integer; stdcall;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer;
implementation
procedure TOperand.dep_0051B584(K: Byte); begin end;
function TO18.dep_0051F2C8: Boolean; begin Result := False; end;
function TOp.dep_0051F270: Boolean; begin Result := False; end;
function TOp.dep_0051F28C: Boolean; begin Result := False; end;
function TOp.dep_0051F254: Boolean; begin Result := False; end;
function TX.dep_00529208(var I: TInstr): Boolean; begin Result := False; end;
function TX.dep_0052988C(P2: Integer; A: TOp; P: Pointer; Z, W: Integer): Boolean; begin Result := False; end;
procedure dep_005290BC(var I: TInstr); begin end;
function dep_00522100(var O: TOperand): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer; begin Result := 0; end;
procedure TSub.dep_0051B4DC(N: Integer); begin end;
function TX.sub_0052A19C(P1: Integer; P2: TOp; A: TOp): Boolean;
var
  Instr: TInstr;
  IA: Byte absolute Instr;
begin
  Result := False;
  if not P2.dep_0051F270 then Exit;
  if not A.dep_0051F28C then Exit;
  dep_005290BC(Instr);
  if P2.dep_0051F254 then
  begin
    Instr.Op1.dep_0051B584(1);
    Instr.Op1.F1 := 3;
    Instr.Op1.F2 := 1;
    Instr.Op1.F3 := 0;
    Instr.Op2.dep_0051B584(3);
    Instr.Op2.F1 := 3;
    Instr.Op2.F14 := A;
    Instr.Op2.F18 := 5;
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'mov.u', Instr);
    if not dep_00529208(Instr) then Exit;
    if not dep_0052988C(P1, P2, @Instr, 2, 0) then Exit;
    Instr.Op2.dep_0051B584(0);
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'i.mul.u', Instr);
    if not dep_00529208(Instr) then Exit;
    Instr.Op2.dep_0051B584(1);
    Instr.Op2.F1 := 3;
    Instr.Op2.F2 := 1;
    Instr.Op2.F3 := 0;
  end
  else
  begin
    if not P2.F18.dep_0051F2C8 then Exit;
    Instr.Op2.dep_0051B584(3);
    Instr.Op2.F1 := 3;
    Instr.Op2.F14 := A;
    Instr.Op2.FD.dep_0051B4DC(P2.F20);
    Instr.Op2.F18 := 6;
  end;
  Instr.Op1.dep_0051B584(1);
  Instr.Op1.F1 := 3;
  Instr.Op1.F2 := 1;
  Instr.Op1.F3 := 1;
  Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'i.add', Instr);
  if not dep_00529208(Instr) then Exit;
  Result := True;
end;
end.
