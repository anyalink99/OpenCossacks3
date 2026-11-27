//keep ["TC0051CAB0"]
unit GB0052EA54;
interface
type
TC0051CAB0 = class(TObject) end;
TSub = object A: array[0..10] of Byte; end;
TOperand = packed object
  F0, F1, F2, F3, F4, F5: Byte;
  Pad6: array[0..2] of Byte;
  F9: TSub;
  F14: TObject;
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
PInstr = ^TInstr;
TInstrArr = array[0..0] of TInstr;
PInstrArr = ^TInstrArr;
TP = class(TObject)
  procedure dep_0052C76C(O: TC0051CAB0);
  function dep_0052AD2C(O: TC0051CAB0; B: Byte; X, Y: Integer): Boolean;
  function dep_00529208(var I: TInstr): Boolean;
end;
TX = class(TObject)
  F4: PInstrArr;
  F8: Integer;
  PadC: Integer;
  F10: TObject;
  function dep_0052B00C(O: TC0051CAB0; B: Byte): Boolean;
  function sub_0052EA54(P1: TP): Boolean;
end;
var
  dep_008F6134: Boolean;
  dep_008F6138: Boolean;
procedure dep_005290BC(var I: TInstr);
function dep_00522100(var O: TOperand): Integer; stdcall;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer;
implementation
procedure TOperand.dep_0051B584(K: Byte); begin end;
procedure TP.dep_0052C76C(O: TC0051CAB0); begin end;
function TP.dep_0052AD2C(O: TC0051CAB0; B: Byte; X, Y: Integer): Boolean; begin Result := False; end;
function TP.dep_00529208(var I: TInstr): Boolean; begin Result := False; end;
function TX.dep_0052B00C(O: TC0051CAB0; B: Byte): Boolean; begin Result := False; end;
procedure dep_005290BC(var I: TInstr); begin end;
function dep_00522100(var O: TOperand): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer; begin Result := 0; end;
function TX.sub_0052EA54(P1: TP): Boolean;
var
  Instr: TInstr;
  IA: Byte absolute Instr;
  PI: PInstr;
  I: Integer;
  L44: TC0051CAB0;
  K: Integer;
begin
  PI := @Instr;
  Result := False;
  if not (F10 is TC0051CAB0) then
  begin
    Result := True;
    Exit;
  end;
  L44 := F10 as TC0051CAB0;
  P1.dep_0052C76C(L44);
  K := F8;
  if (K = 0) or (F4^[K - 1].F38 <> 1) then
    if not dep_0052B00C(L44, 0) then Exit;
  if dep_008F6134 then
    if not P1.dep_0052AD2C(L44, 1, 0, 0) then Exit;
  dep_005290BC(PI^);
  PI^.Op1.dep_0051B584(1);
  PI^.Op1.F1 := 3;
  PI^.Op1.F2 := 1;
  PI^.Op1.F3 := 5;
  PI^.F34 := dep_0052260C(dep_00522100(PI^.Op2), 'push', PI^);
  if not P1.dep_00529208(PI^) then Exit;
  PI^.Op2.dep_0051B584(1);
  PI^.Op2.F1 := 3;
  PI^.Op2.F2 := 1;
  PI^.Op2.F3 := 4;
  PI^.F34 := dep_0052260C(dep_00522100(PI^.Op2), 'mov.u', PI^);
  if not P1.dep_00529208(PI^) then Exit;
  PI^.Op1 := PI^.Op2;
  PI^.Op2.dep_0051B584(3);
  PI^.Op2.F1 := 3;
  PI^.Op2.F14 := L44;
  PI^.Op2.F18 := 8;
  PI^.F34 := dep_0052260C(dep_00522100(PI^.Op2), 'i.sub', PI^);
  if not P1.dep_00529208(PI^) then Exit;
  for I := 0 to F8 - 1 do
  begin
    Self := Self;
    P1 := P1;
    if F4^[I].F38 = 1 then
    begin
      if dep_008F6138 then
        if not P1.dep_0052AD2C(L44, 1, 0, 0) then Exit;
      dep_005290BC(PI^);
      PI^.Op1.dep_0051B584(1);
      PI^.Op1.F1 := 3;
      PI^.Op1.F2 := 1;
      PI^.Op1.F3 := 4;
      PI^.Op2.dep_0051B584(1);
      PI^.Op2.F1 := 3;
      PI^.Op2.F2 := 1;
      PI^.Op2.F3 := 5;
      PI^.F34 := dep_0052260C(dep_00522100(PI^.Op2), 'mov.u', PI^);
      if not P1.dep_00529208(PI^) then Exit;
      PI^.Op1 := PI^.Op2;
      PI^.Op2.dep_0051B584(0);
      PI^.F34 := dep_0052260C(dep_00522100(PI^.Op2), 'pop', PI^);
      if not P1.dep_00529208(PI^) then Exit;
      dep_005290BC(PI^);
      PI^.Op1.dep_0051B584(3);
      PI^.Op1.F1 := 2;
      PI^.Op1.F14 := L44;
      PI^.Op1.F18 := 9;
      PI^.F34 := dep_0052260C(dep_00522100(PI^.Op2), 'ret', PI^);
      if not P1.dep_00529208(PI^) then Exit;
    end
    else if not P1.dep_00529208(F4^[I]) then Exit;
  end;
  Result := True;
end;
end.
