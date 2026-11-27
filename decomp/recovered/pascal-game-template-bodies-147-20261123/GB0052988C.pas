unit GB0052988C;
interface
type
TSet8 = set of 0..7;
TL3 = packed object
  F0: Integer;
  procedure dep_0051B4DC(V: Integer);
end;
TOperand = packed object
  F0: Byte;
  F1: Byte;
  F2: Byte;
  F3: Byte;
  F4: Byte;
  F5: Byte;
  Pad0: array[6..8] of Byte;
  F9: TL3;
  Pad1: array[$D..$13] of Byte;
  F14: Pointer;
  F18: Byte;
  procedure dep_0051B584(K: Byte);
end;
POperand = ^TOperand;
TInstr = packed record
  Op0: TOperand;
  Op1: TOperand;
  Pad0: array[$32..$33] of Byte;
  F34: Integer;
  Pad1: Byte;
end;
TO18 = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TSet8;
  function V0: Integer; virtual;
  function V1: Integer; virtual;
  function V2: Integer; virtual;
  function dep_0051F2A8: Boolean;
  function dep_0051F32C: Boolean;
  function dep_0051F36C: Boolean;
end;
TOp = class(TObject)
  Pad0: array[4..$B] of Byte;
  F0C: Integer;
  Pad1: Byte;
  F11: TSet8;
  Pad2: array[$12..$17] of Byte;
  F18: TO18;
  function V0: Integer; virtual;
  function V1: Integer; virtual;
  function dep_0051F254: Boolean;
  function dep_0051F3C8: Boolean;
  function dep_0051F3F4: Boolean;
end;
TP = class(TObject)
  Pad0: array[4..$3B] of Byte;
  F3C: TO18;
  function V0: Integer; virtual;
  function V1: Integer; virtual;
end;
TX = class(TObject)
  function dep_00529208(var I: TInstr): Boolean;
  function sub_0052988C(P2: TP; A: TOp; P: POperand; Z: Byte; W: Integer): Boolean;
end;
procedure dep_005290BC(var I: TInstr);
function dep_00517E6C(X: Integer): Byte;
function dep_00522100(var R: TOperand): Integer; stdcall;
function dep_0052260C(X: Integer; const S: AnsiString; var I: TInstr): Integer;
implementation
procedure TL3.dep_0051B4DC(V: Integer); begin end;
function TO18.V0: Integer; begin Result := 0; end;
function TO18.V1: Integer; begin Result := 0; end;
function TO18.V2: Integer; begin Result := 0; end;
function TO18.dep_0051F2A8: Boolean; begin Result := False; end;
function TO18.dep_0051F32C: Boolean; begin Result := False; end;
function TO18.dep_0051F36C: Boolean; begin Result := False; end;
function TOp.V0: Integer; begin Result := 0; end;
function TOp.V1: Integer; begin Result := 0; end;
function TOp.dep_0051F254: Boolean; begin Result := False; end;
function TOp.dep_0051F3C8: Boolean; begin Result := False; end;
function TOp.dep_0051F3F4: Boolean; begin Result := False; end;
function TP.V0: Integer; begin Result := 0; end;
function TP.V1: Integer; begin Result := 0; end;
function TX.dep_00529208(var I: TInstr): Boolean; begin Result := False; end;
procedure dep_005290BC(var I: TInstr); begin end;
procedure TOperand.dep_0051B584(K: Byte); begin end;
function dep_00517E6C(X: Integer): Byte; begin Result := 0; end;
function dep_00522100(var R: TOperand): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(X: Integer; const S: AnsiString; var I: TInstr): Integer; begin Result := 0; end;
function TX.sub_0052988C(P2: TP; A: TOp; P: POperand; Z: Byte; W: Integer): Boolean;
var
  Instr: TInstr;
  Count: Integer;
  Kind: Byte;
  I: Integer;
  IA: Pointer absolute Instr;
begin
  Result := False;
  if (P2 = nil) or not A.dep_0051F254 then Exit;
  if W = -1 then W := A.F0C + 1;
  W := W;
  W := W;
  if (W > A.F0C + 1) or (W < 0) then Exit;
  if ((2 in A.F18.F10) = False) and not A.F18.dep_0051F2A8 then Exit;
  if (W <> 0) or A.dep_0051F3C8 or A.dep_0051F3F4 then
    Kind := 3
  else
    Kind := dep_00517E6C(A.F18.V2);
  if Kind = 0 then Exit;
  dep_005290BC(Instr);
  if 0 in A.F11 then
  begin
    P^.dep_0051B584(2);
    P.F1 := Kind;
    P.F14 := A;
    P.F18 := 4;
  end
  else
  begin
    if not (2 in A.F11) then Exit;
    if P2.V1 <> A.V1 then
    begin
      if P2.V1 < A.V1 then Exit;
      Count := P2.V1 - A.V1 + 1;
      if P2.F3C.dep_0051F2A8 or P2.F3C.dep_0051F32C or P2.F3C.dep_0051F36C then Inc(Count);
      Instr.Op0.dep_0051B584(1);
      Instr.Op0.F1 := 3;
      Instr.Op0.F2 := 1;
      Instr.Op0.F3 := Z;
      Instr.Op1.dep_0051B584(2);
      Instr.Op1.F1 := 3;
      Instr.Op1.F4 := 1;
      Instr.Op1.F5 := 5;
      Instr.Op1.F9.dep_0051B4DC(Count shl 2);
      Instr.F34 := dep_0052260C(dep_00522100(Instr.Op1), 'mov.u', Instr);
      if not dep_00529208(Instr) then Exit;
      P^.dep_0051B584(2);
      P.F1 := Kind;
      P.F4 := 1;
      P.F5 := Z;
      P.F14 := A;
      P.F18 := 4;
    end
    else
    begin
      P^.dep_0051B584(2);
      P.F1 := Kind;
      P.F4 := 1;
      P.F5 := 5;
      P.F14 := A;
      P.F18 := 4;
    end;
  end;
  if (W <> A.F0C) and (W < A.F0C) then
  begin
    Instr.Op0.dep_0051B584(1);
    Instr.Op0.F1 := 3;
    Instr.Op0.F2 := 1;
    Instr.Op0.F3 := Z;
    Instr.Op1 := P^;
    Instr.Op1.F1 := 3;
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op1), 'mov.u', Instr);
    if not dep_00529208(Instr) then Exit;
    Instr.Op1.dep_0051B584(2);
    Instr.Op1.F1 := 3;
    Instr.Op1.F4 := 1;
    Instr.Op1.F5 := Z;
    Instr.F34 := dep_0052260C(dep_00522100(Instr.Op1), 'mov.u', Instr);
    for I := A.F0C - 2 downto W do
      if not dep_00529208(Instr) then Exit;
    P^.dep_0051B584(2);
    P.F4 := 1;
    P.F5 := Z;
    P.F1 := Kind;
  end;
  Result := True;
end;
end.
