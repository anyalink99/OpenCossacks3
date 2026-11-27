unit GB0052AD2C;
interface
type
TSub = record A: array[0..6] of Byte; end;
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
TA = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Integer;
end;
TX = class(TObject)
  function dep_00529208(var I: TInstr): Boolean;
  function sub_0052AD2C(P1: TA; P2: Boolean; X, Y: TObject): Boolean;
end;
procedure dep_005290BC(var I: TInstr);
function dep_00522100(var O: TOperand): Integer; stdcall;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer;
procedure dep_0051D010;
procedure dep_0051B4DC(var S: TSub; N: Integer);
implementation
procedure dep_005290BC(var I: TInstr); begin end;
procedure TOperand.dep_0051B584(K: Byte); begin end;
procedure dep_0051B4DC(var S: TSub; N: Integer); begin end;
function dep_00522100(var O: TOperand): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer; begin Result := 0; end;
procedure dep_0051D010; begin end;
function TX.dep_00529208(var I: TInstr): Boolean; begin Result := False; end;
function TX.sub_0052AD2C(P1: TA; P2: Boolean; X, Y: TObject): Boolean;
var
  Instr: TInstr;
  IA: Byte absolute Instr;
begin
  Result := False;
  if P1 = nil then Exit;
  if not P2 then
  begin
    dep_005290BC(Instr);
    Instr.Op1.dep_0051B584(3);
    Instr.Op1.F1 := 3;
    dep_0051B4DC(Instr.Op1.FD, Integer(Y));
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'push', Instr);
    if not dep_00529208(Instr) then Exit;
    Instr.Op1.dep_0051B584(3);
    Instr.Op1.F1 := 3;
    dep_0051B4DC(Instr.Op1.FD, Integer(X));
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'push', Instr);
    if not dep_00529208(Instr) then Exit;
    Instr.Op1.dep_0051B584(1);
    Instr.Op1.F1 := 3;
    Instr.Op1.F2 := 1;
    Instr.Op1.F3 := 5;
    Instr.Op2.dep_0051B584(0);
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'push', Instr);
    if not dep_00529208(Instr) then Exit;
    Instr.Op1.dep_0051B584(3);
    Instr.Op1.F1 := 3;
    dep_0051B4DC(Instr.Op1.FD, P1.F68);
    Instr.Op2.dep_0051B584(0);
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'push', Instr);
    if not dep_00529208(Instr) then Exit;
    Instr.Op1.dep_0051B584(3);
    Instr.Op1.F1 := 3;
    dep_0051B4DC(Instr.Op1.FD, Integer(@dep_0051D010));
    Instr.Op1.F18 := 1;
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'call', Instr);
    if not dep_00529208(Instr) then Exit;
  end;
  Result := True;
end;
end.
