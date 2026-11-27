unit GB0052A4E8;
interface
type
TSub = object A: array[0..10] of Byte;
  procedure dep_0051B4DC(N: Integer); end;
TOperand = packed object
  F0, F1, F2, F3, F4, F5: Byte;
  Pad6: array[0..2] of Byte;
  F9: TSub;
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
TSet32 = set of 0..31;
TV = class(TObject)
  procedure U0; virtual; abstract;
  function V1: Integer; virtual; abstract;
end;
TT = class(TObject)
  function dep_0051F2A8: Boolean;
  function dep_0051F32C: Boolean;
  function dep_0051F36C: Boolean;
  function dep_0051F34C: Boolean;
  function dep_0051F1E8: Boolean;
end;
TB = class(TV)
  Pad0: array[0..$10-5] of Byte;
  F10: TSet32;
  Pad1: array[0..$3C-$14-1] of Byte;
  F3C: TT;
end;
TA = class(TV)
end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TT;
end;
TX = class(TObject)
  function dep_00529208(var I: TInstr): Boolean;
  function dep_0052A980(P1: TA; A1: TC; T: TT; N: Integer): Boolean;
  function dep_0052988C(P1: TA; A1: TC; var I: TInstr; N, M: Integer): Boolean;
  function dep_00529718(T: TT): Byte;
  function sub_0052A4E8(P1: TA; P2: TB; A1: TC): Boolean;
end;
const
  dep_0052A904: TSet32 = [8, 11];
  dep_0052A908: TSet32 = [];
procedure dep_005290BC(var I: TInstr);
function dep_00522100(var O: TOperand): Integer; stdcall;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer;
implementation
procedure dep_005290BC(var I: TInstr); begin end;
procedure TOperand.dep_0051B584(K: Byte); begin end;
procedure TSub.dep_0051B4DC(N: Integer); begin end;
function dep_00522100(var O: TOperand): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(X: Integer; const S: string; var I: TInstr): Integer; begin Result := 0; end;
function TT.dep_0051F2A8: Boolean; begin Result := False; end;
function TT.dep_0051F32C: Boolean; begin Result := False; end;
function TT.dep_0051F36C: Boolean; begin Result := False; end;
function TT.dep_0051F34C: Boolean; begin Result := False; end;
function TT.dep_0051F1E8: Boolean; begin Result := False; end;
function TX.dep_00529208(var I: TInstr): Boolean; begin Result := False; end;
function TX.dep_0052A980(P1: TA; A1: TC; T: TT; N: Integer): Boolean; begin Result := False; end;
function TX.dep_0052988C(P1: TA; A1: TC; var I: TInstr; N, M: Integer): Boolean; begin Result := False; end;
function TX.dep_00529718(T: TT): Byte; begin Result := 0; end;
function TX.sub_0052A4E8(P1: TA; P2: TB; A1: TC): Boolean;
var
  Instr: TInstr;
  IA: Byte absolute Instr;
  F, I: Integer;
begin
  Result := False;
  if (P1 = nil) or (P2 = nil) then Exit;
  if (P2.F3C <> nil) and (A1 <> nil) and (P2.F3C <> A1.F18) then Exit;
  dep_005290BC(Instr);
  F := 0;
  if (P2.F3C <> nil) and (P2.F3C.dep_0051F2A8 or P2.F3C.dep_0051F32C or P2.F3C.dep_0051F36C) then
    F := 1;
  if dep_0052A904 * P2.F10 = dep_0052A908 then
  begin
    if P2.V1 = 0 then Exit;
    dep_005290BC(Instr);
    Instr.Op1.dep_0051B584(2);
    Instr.Op1.F1 := 3;
    Instr.Op1.F4 := 1;
    Instr.Op1.F5 := 5;
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'push', Instr);
    if P1.V1 >= P2.V1 then
    begin
      for I := P2.V1 - 1 downto 0 do
      begin
        Instr.Op1.F9.dep_0051B4DC((F + I + 2) * 4);
        if not dep_00529208(Instr) then Exit;
      end;
    end
    else
    begin
      if P1.V1 + 1 <> P2.V1 then Exit;
      for I := P1.V1 - 1 downto 0 do
      begin
        Instr.Op1.F9.dep_0051B4DC((F + I + 2) * 4);
        if not dep_00529208(Instr) then Exit;
      end;
      if F = 0 then
      begin
        dep_005290BC(Instr);
        Instr.Op1.dep_0051B584(1);
        Instr.Op1.F1 := 3;
        Instr.Op1.F2 := 1;
        Instr.Op1.F3 := 5;
      end
      else
      begin
        dep_005290BC(Instr);
        Instr.Op1.dep_0051B584(1);
        Instr.Op1.F1 := 3;
        Instr.Op1.F2 := 1;
        Instr.Op1.F3 := 0;
        Instr.Op2.dep_0051B584(2);
        Instr.Op2.F1 := 3;
        Instr.Op2.F4 := 1;
        Instr.Op2.F5 := 5;
        Instr.Op1.F9.dep_0051B4DC((F + 0) * 4);
        Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'lea', Instr);
        if not dep_00529208(Instr) then Exit;
        dep_005290BC(Instr);
        Instr.Op1.dep_0051B584(1);
        Instr.Op1.F1 := 3;
        Instr.Op1.F2 := 1;
        Instr.Op1.F3 := 0;
      end;
      Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'push', Instr);
      if not dep_00529208(Instr) then Exit;
    end;
  end;
  if F <> 0 then
  begin
    if A1 = nil then Exit;
    if not dep_0052A980(P1, A1, P2.F3C, 1) then Exit;
  end;
  Instr.Op1.dep_0051B584(3);
  Instr.Op1.F1 := 3;
  Instr.Op1.F14 := P2;
  Instr.Op1.F18 := 2;
  Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'call', Instr);
  if not dep_00529208(Instr) then Exit;
  if (P2.F3C <> nil) and (F = 0) then
  begin
    dep_005290BC(Instr);
    if A1 <> nil then
    begin
      if not dep_0052988C(P1, A1, Instr, 1, 0) then Exit;
      if P2.F3C.dep_0051F34C then
      begin
        Instr.Op2.dep_0051B584(0);
        Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'f.store.f.pop', Instr);
        if not dep_00529208(Instr) then Exit;
      end
      else
      begin
        Instr.Op2.dep_0051B584(1);
        Instr.Op2.F1 := dep_00529718(P2.F3C);
        Instr.Op2.F2 := 1;
        Instr.Op2.F3 := 0;
        if P2.F3C.dep_0051F1E8 then
          Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'mov.s', Instr)
        else
          Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'mov.u', Instr);
        if not dep_00529208(Instr) then Exit;
      end;
    end
    else if P2.F3C.dep_0051F34C then
    begin
      Instr.Op1.dep_0051B584(1);
      Instr.Op1.F2 := 4;
      Instr.Op1.F3 := 0;
      Instr.F34 := dep_0052260C(dep_00522100(Instr.Op2), 'f.free', Instr);
      if not dep_00529208(Instr) then Exit;
    end;
  end;
  Result := True;
end;
end.
