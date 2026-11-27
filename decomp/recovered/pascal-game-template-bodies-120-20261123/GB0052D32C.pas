unit GB0052D32C;
interface
type
{$A-}
TOperand = object
  K: Byte;
  B1, B2, B3: Byte;
  Pad0: array[4..$C] of Byte;
  FD: Integer;
  Pad1: array[$11..$13] of Byte;
  F14: Pointer;
  F18: Byte;
  procedure dep_0051B584(V: Byte);
end;
TInstr = packed record
  Op0: TOperand;
  Op1: TOperand;
  Pad: array[$32..$33] of Byte;
  F34: Integer;
  F38: Byte;
end;
TSet8 = set of (e0, e1, e2, e3, e4, e5, e6, e7);
T18 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TSet8;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  function V2: Integer; virtual; abstract;
end;
TB = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
end;
TA = class(TObject)
end;
TX = class(TObject)
  function dep_00529208(var R: TInstr): Boolean;
  function dep_0052988C(A: TA; B: TB; var O: TOperand; P1, P2: Integer): Boolean;
  function sub_0052D32C(A: TA; B: TB): Boolean;
end;
procedure dep_005290BC(var R: TInstr);
procedure dep_0051B4DC(var D: Integer; V: Integer);
function dep_00522100(var O: TOperand): Integer; stdcall;
function dep_0052260C(V: Integer; const S: AnsiString; var R: TInstr): Integer;
procedure dep_00528F94;
implementation
function TX.dep_00529208(var R: TInstr): Boolean; begin end;
function TX.dep_0052988C(A: TA; B: TB; var O: TOperand; P1, P2: Integer): Boolean; begin end;
procedure dep_005290BC(var R: TInstr); begin end;
procedure TOperand.dep_0051B584(V: Byte); begin end;
procedure dep_0051B4DC(var D: Integer; V: Integer); begin end;
function dep_00522100(var O: TOperand): Integer; stdcall; begin end;
function dep_0052260C(V: Integer; const S: AnsiString; var R: TInstr): Integer; begin end;
procedure dep_00528F94; begin end;
function TX.sub_0052D32C(A: TA; B: TB): Boolean;
var R1, R2: TInstr; IA: Integer absolute R1; IB: Integer absolute R2;
begin
  Self := Self;
  Result := False;
  if (A <> nil) and (B <> nil) and (e2 in B.F18.F10) then
  begin
    dep_005290BC(R1);
    if B.F18.V2 <= 4 then
    begin
      if not dep_0052988C(A, B, R1.Op0, 0, 0) then Exit;
      dep_005290BC(R2);
      R2.Op0.dep_0051B584(1);
      R2.Op0.B2 := 1;
      R2.Op0.B3 := 1;
      R2.Op0.B1 := R1.Op0.B1;
      R2.Op1 := R2.Op0;
      R2.F34 := dep_0052260C(dep_00522100(R2.Op1), 'xor', R2);
      if not dep_00529208(R2) then Exit;
      R1.Op1 := R2.Op0;
      R1.F34 := dep_0052260C(dep_00522100(R1.Op1), 'mov.u', R1);
      if not dep_00529208(R1) then Exit;
    end
    else
    begin
      R1.Op0.dep_0051B584(3);
      R1.Op0.B1 := 3;
      dep_0051B4DC(R1.Op0.FD, B.F18.V2);
      R1.F34 := dep_0052260C(dep_00522100(R1.Op1), 'push', R1);
      if not dep_00529208(R1) then Exit;
      if not dep_0052988C(A, B, R1.Op1, 0, 0) then Exit;
      R1.Op0.dep_0051B584(1);
      R1.Op0.B1 := 3;
      R1.Op0.B2 := 1;
      R1.Op0.B3 := 0;
      R1.F34 := dep_0052260C(dep_00522100(R1.Op1), 'lea', R1);
      if not dep_00529208(R1) then Exit;
      R1.Op1.dep_0051B584(0);
      R1.F34 := dep_0052260C(dep_00522100(R1.Op1), 'push', R1);
      if not dep_00529208(R1) then Exit;
      R1.Op0.dep_0051B584(3);
      R1.Op0.B1 := 3;
      dep_0051B4DC(R1.Op0.FD, Integer(@dep_00528F94));
      R1.Op0.F18 := 1;
      R1.F34 := dep_0052260C(dep_00522100(R1.Op1), 'call', R1);
      if not dep_00529208(R1) then Exit;
    end;
    Result := True;
  end;
end;
end.
