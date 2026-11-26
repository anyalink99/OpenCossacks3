//0052B00C 530 GB0052B00C.TX.sub_0052B00C @TX.sub_0052B00C
unit GB0052B00C;
interface
type
TSub = packed object
  B: Byte;
  procedure dep_0051B4DC(P: Pointer);
end;
TBase = packed object
  F0, F1, F2, F3: Byte;
  procedure dep_0051B584(B: Byte);
  procedure dep_005290BC;
end;
T25 = packed object(TBase)
  Pad: array[4..$C] of Byte; F0D: TSub; Pad2: array[$E..$13] of Byte; F14: Pointer; F18: Byte;
end;
T32 = packed object(TBase)
  Pad: array[4..$1A] of Byte; F1B: Integer; F1F: Byte;
end;
TE = packed record Pad: array[0..$37] of Byte; F38: Byte; end;
TEA = array[0..0] of TE;
PEA = ^TEA;
TQ = class(TObject)
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
  Pad1: array[$1C..$67] of Byte;
  F68: Pointer;
  Pad2: array[$6C..$73] of Byte;
  F74: TP;
end;
TX = class(TObject)
  F4: PEA;
  F8: Integer;
  function dep_0052988C(P1, P2: TP; var R: T25; A, B: Integer): Boolean;
  function dep_00529754(P1, P3: TP; var R; D: Integer; C: Byte): Boolean;
  function dep_00529208(var R: T25): Boolean;
  function sub_0052B00C(P1: TP; P2: Boolean): Boolean;
end;
procedure dep_0051D174;
function dep_0051F34C(Q: TQ): Boolean;
function dep_0051F2A8(P: TP): Boolean;
function dep_0051F36C(P: TP): Boolean;
function dep_0051F32C(P: TP): Boolean;
function dep_00522100: Integer;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer;
implementation
procedure TSub.dep_0051B4DC(P: Pointer); begin end;
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TBase.dep_005290BC; begin end;
function TX.dep_0052988C(P1, P2: TP; var R: T25; A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00529754(P1, P3: TP; var R; D: Integer; C: Byte): Boolean; begin Result := False; end;
function TX.dep_00529208(var R: T25): Boolean; begin Result := False; end;
procedure dep_0051D174; begin end;
function dep_0051F34C(Q: TQ): Boolean; begin Result := False; end;
function dep_0051F2A8(P: TP): Boolean; begin Result := False; end;
function dep_0051F36C(P: TP): Boolean; begin Result := False; end;
function dep_0051F32C(P: TP): Boolean; begin Result := False; end;
function dep_00522100: Integer; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer; begin Result := 0; end;
function TX.sub_0052B00C(P1: TP; P2: Boolean): Boolean;
var R1: T32; R2: T25; RA: Pointer absolute R1;
begin
  Result := False;
  if P1 = nil then Exit;
  if (F8 > 0) and (F4^[F8 - 1].F38 = 1) or (F8 > 1) and (F4^[F8 - 2].F38 = 1) then begin
    Result := True;
    Exit;
  end;
  if P2 then begin
    R2.dep_005290BC;
    R2.dep_0051B584(1);
    R2.F1 := 3;
    R2.F2 := 1;
    R2.F3 := 5;
    R1.dep_0051B584(0);
    R1.F1B := dep_0052260C(dep_00522100, 'push', R2, R1);
    if not dep_00529208(R2) then Exit;
    R2.dep_0051B584(3);
    R2.F1 := 3;
    R2.F0D.dep_0051B4DC(P1.F68);
    R1.dep_0051B584(0);
    R1.F1B := dep_0052260C(dep_00522100, 'push', R2, R1);
    if not dep_00529208(R2) then Exit;
    R2.dep_0051B584(3);
    R2.F1 := 3;
    R2.F0D.dep_0051B4DC(@dep_0051D174);
    R2.F18 := 1;
    R1.F1B := dep_0052260C(dep_00522100, 'call', R2, R1);
    if not dep_00529208(R2) then Exit;
  end;
  if P1.F74 <> nil then begin
    R2.dep_005290BC;
    if dep_0051F34C(P1.F74.F18) then begin
      if not dep_0052988C(P1, P1.F74, R2, 0, 0) then Exit;
      R1.dep_0051B584(0);
      R1.F1B := dep_0052260C(dep_00522100, 'f.load.f', R2, R1);
      if not dep_00529208(R2) then Exit;
    end else if not dep_0051F2A8(P1.F74) and not dep_0051F36C(P1.F74) and not dep_0051F32C(P1.F74) then
      if not dep_00529754(P1, P1.F74, R2, 0, 0) then Exit;
  end;
  R2.dep_005290BC;
  R2.F14 := P1;
  R1.F1F := 1;
  if not dep_00529208(R2) then Exit;
  Result := True;
end;
end.
