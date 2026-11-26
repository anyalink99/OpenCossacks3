//0052B254 515 GB0052B254.TX.sub_0052B254 @TX.sub_0052B254
unit GB0052B254;
interface
type
TBase = packed object
  F0, F1: Byte;
  procedure dep_0051B584(B: Byte);
  procedure dep_005290BC;
end;
T25 = packed object(TBase)
  Pad: array[2..$13] of Byte; F14: Integer; F18: Byte;
end;
PT25 = ^T25;
T32 = packed object(TBase)
  Pad: array[2..$1A] of Byte; F1B: Integer; F1F: Byte;
end;
TQ = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
end;
TX = class(TObject)
  function dep_0052988C(P1, P2: TP; var R: T25; A, B: Integer): Boolean;
  function dep_005292CC(P1, P2: TP; A: Integer; B: PT25): Boolean;
  function dep_00529294(P3: TP; var R: T32; C: Byte): Boolean;
  function dep_00529754(P1, P3: TP; var R: T32; D: Integer; C: Byte): Boolean;
  function dep_00529208(var R: T25): Boolean;
  function sub_0052B254(P1, P2, P3: TP): Boolean;
end;
function dep_0051F254(P: TP): Boolean;
function dep_0051F270(P: TP): Boolean;
function dep_0051F44C(P: TP): Boolean;
function dep_0051F500(P: TP): Boolean;
function dep_0051F21C(P: TP): Boolean;
function dep_0051F34C(Q: TQ): Boolean;
function dep_00522100: Integer;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer;
implementation
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TBase.dep_005290BC; begin end;
function TX.dep_0052988C(P1, P2: TP; var R: T25; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_005292CC(P1, P2: TP; A: Integer; B: PT25): Boolean; begin Result := False; end;
function TX.dep_00529294(P3: TP; var R: T32; C: Byte): Boolean; begin Result := False; end;
function TX.dep_00529754(P1, P3: TP; var R: T32; D: Integer; C: Byte): Boolean; begin Result := False; end;
function TX.dep_00529208(var R: T25): Boolean; begin Result := False; end;
function dep_0051F254(P: TP): Boolean; begin Result := False; end;
function dep_0051F270(P: TP): Boolean; begin Result := False; end;
function dep_0051F44C(P: TP): Boolean; begin Result := False; end;
function dep_0051F500(P: TP): Boolean; begin Result := False; end;
function dep_0051F21C(P: TP): Boolean; begin Result := False; end;
function dep_0051F34C(Q: TQ): Boolean; begin Result := False; end;
function dep_00522100: Integer; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer; begin Result := 0; end;
function TX.sub_0052B254(P1, P2, P3: TP): Boolean;
var R1: T32; R2: T25; RA: Pointer absolute R1;
begin
  Result := False;
  if not dep_0051F254(P2) then Exit;
  if not dep_0051F270(P3) then Exit;
  if not (dep_0051F44C(P2) or dep_0051F500(P2)) then Exit;
  if not (dep_0051F44C(P3) or dep_0051F500(P3)) then Exit;
  R2.dep_005290BC;
  if (P2.F18.F2C = 3) or (P3.F18.F2C = 3) then begin
    if not dep_005292CC(P1, P2, 0, nil) then Exit;
    if not dep_005292CC(P1, P3, 0, @R2) then Exit;
    if dep_0051F34C(P3.F18) then
      R1.F1B := dep_0052260C(dep_00522100, 'f.add.f', R2, R1)
    else
      R1.F1B := dep_0052260C(dep_00522100, 'f.add.i', R2, R1);
    if not dep_00529208(R2) then Exit;
    if not dep_005292CC(P1, P2, 0, @R2) then Exit;
    if dep_0051F34C(P2.F18) then
      R1.F1B := dep_0052260C(dep_00522100, 'f.store.f.pop', R2, R1)
    else
      R1.F1B := dep_0052260C(dep_00522100, 'f.store.i.pop', R2, R1);
    if not dep_00529208(R2) then Exit;
  end else begin
    if not dep_0052988C(P1, P2, R2, 0, 0) then Exit;
    if dep_0051F21C(P3) then begin
      if not dep_00529294(P3, R1, R2.F1) then Exit;
    end else
      if not dep_00529754(P1, P3, R1, 1, R2.F1) then Exit;
    R1.F1B := dep_0052260C(dep_00522100, 'i.add', R2, R1);
    if not dep_00529208(R2) then Exit;
  end;
  Result := True;
end;
end.
