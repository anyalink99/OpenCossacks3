unit GB0052BB38;
interface
type
TArg = packed object
  F0, F1, F2, F3: Byte;
  Pad: array[0..20] of Byte;
  procedure dep_0051B584(B: Byte);
end;
TOp = packed record
  A1: TArg;
  A2: TArg;
  Pad: array[0..1] of Byte;
  F34: Integer;
  F38: Byte;
end;
T18 = class(TObject)
  Pad0: array[0..$27] of Byte;
  F2C: Byte;
end;
TOpnd = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: T18;
end;
TV0052BB38 = class(TObject)
  function dep_00529718(A: TOpnd): Byte;
  function dep_00529754(P: Pointer; A: TOpnd; var R; X, Y: Integer): Boolean;
  function dep_0052988C(P: Pointer; A: TOpnd; var R; X, Y: Integer): Boolean;
  function dep_00529208(var Op: TOp): Boolean;
  function sub_0052BB38(P: Pointer; A, B: TOpnd): Boolean;
end;
function dep_0051F254(A: TOpnd): Boolean;
function dep_0051F270(A: TOpnd): Boolean;
function dep_0051F44C(A: TOpnd): Boolean;
function dep_0051F1E8(A: TOpnd): Boolean;
function dep_0051F21C(A: TOpnd): Boolean;
procedure dep_005290BC(var Op: TOp);
function dep_00522100(const A: TArg): Pointer; stdcall;
function dep_0052260C(P: Pointer; const S: AnsiString; var Op: TOp): Integer;
implementation
function dep_0051F254(A: TOpnd): Boolean; begin Result := False; end;
function dep_0051F270(A: TOpnd): Boolean; begin Result := False; end;
function dep_0051F44C(A: TOpnd): Boolean; begin Result := False; end;
function dep_0051F1E8(A: TOpnd): Boolean; begin Result := False; end;
function dep_0051F21C(A: TOpnd): Boolean; begin Result := False; end;
procedure dep_005290BC(var Op: TOp); begin end;
procedure TArg.dep_0051B584(B: Byte); begin end;
function dep_00522100(const A: TArg): Pointer; stdcall; begin Result := nil; end;
function dep_0052260C(P: Pointer; const S: AnsiString; var Op: TOp): Integer; begin Result := 0; end;
function TV0052BB38.dep_00529718(A: TOpnd): Byte; begin Result := 0; end;
function TV0052BB38.dep_00529754(P: Pointer; A: TOpnd; var R; X, Y: Integer): Boolean; begin Result := False; end;
function TV0052BB38.dep_0052988C(P: Pointer; A: TOpnd; var R; X, Y: Integer): Boolean; begin Result := False; end;
function TV0052BB38.dep_00529208(var Op: TOp): Boolean; begin Result := False; end;
function TV0052BB38.sub_0052BB38(P: Pointer; A, B: TOpnd): Boolean;
var Op: TOp; Arg: TArg; OA: Integer absolute Op;
begin
  Result := False;
  if not dep_0051F254(A) then Exit;
  if not dep_0051F270(B) then Exit;
  if not dep_0051F44C(A) then Exit;
  if not dep_0051F44C(B) then Exit;
  dep_005290BC(Op);
  if A.F18.F2C = 3 then Exit;
  if B.F18.F2C = 3 then Exit;
  if dep_00529718(A) = 1 then
  begin
    if not dep_00529754(P, A, Arg, 0, 2) then Exit;
  end
  else if not dep_00529754(P, A, Arg, 0, 0) then Exit;
  if dep_0051F1E8(A) and (Arg.F1 > 1) then
  begin
    Op.A1.dep_0051B584(1);
    Op.A1.F1 := Arg.F1;
    Op.A1.F2 := 1;
    Op.A1.F3 := 0;
    Op.A2.dep_0051B584(0);
    Op.F34 := dep_0052260C(dep_00522100(Op.A2), 'i.extend.s', Op);
    if not dep_00529208(Op) then Exit;
  end
  else
  begin
    Op.A1.dep_0051B584(1);
    Op.A1.F1 := 3;
    Op.A1.F2 := 1;
    Op.A1.F3 := 2;
    Op.A2 := Op.A2;
    Op.F34 := dep_0052260C(dep_00522100(Op.A2), 'xor', Op);
    if not dep_00529208(Op) then Exit;
  end;
  if dep_0051F21C(B) then
  begin
    if not dep_00529754(P, B, Op, 1, 0) then Exit;
  end
  else if not dep_0052988C(P, B, Op, 1, 0) then Exit;
  Op.A2.dep_0051B584(0);
  if dep_0051F1E8(A) then
    Op.F34 := dep_0052260C(dep_00522100(Op.A2), 'i.div.s', Op)
  else
    Op.F34 := dep_0052260C(dep_00522100(Op.A2), 'i.div.u', Op);
  if not dep_00529208(Op) then Exit;
  if not dep_0052988C(P, A, Op, 1, 0) then Exit;
  Op.A2.dep_0051B584(1);
  Op.A2.F1 := Op.A1.F1;
  Op.A2.F2 := 1;
  Op.A2.F3 := 2;
  Op.F34 := dep_0052260C(dep_00522100(Op.A2), 'mov.u', Op);
  if not dep_00529208(Op) then Exit;
  Result := True;
end;
end.
