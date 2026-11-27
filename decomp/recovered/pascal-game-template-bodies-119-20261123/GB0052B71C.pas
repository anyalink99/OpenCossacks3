unit GB0052B71C;
interface
{$A-}
type
TOperand = object
  F0, F1, F2, F3, F4, F5: Byte;
  Pad: array[6..$13] of Byte;
  F14: Pointer;
  F18: Byte;
  procedure dep_0051B584(K: Byte);
end;
TInstr = packed record
  A, B: TOperand;
  PadB: Word;
  Code: Integer;
  X38: Byte;
end;
PInstr = ^TInstr;
TT = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
  function dep_0051F34C: Boolean;
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TT;
  function dep_0051F254: Boolean;
  function dep_0051F270: Boolean;
  function dep_0051F44C: Boolean;
  function dep_0051F500: Boolean;
  function dep_0051F1E8: Boolean;
  function dep_0051F21C: Boolean;
end;
TX = class(TObject)
  function dep_005292CC(P: TObject; A: TV; N: Integer; I: PInstr): Boolean;
  function dep_00529208(var I: TInstr): Boolean;
  function dep_00529718(A: TV): Byte;
  function dep_00529754(P: TObject; A: TV; var O: TOperand; N1, N2: Integer): Boolean;
  function dep_0052988C(P: TObject; A: TV; var O: TOperand; N1, N2: Integer): Boolean;
  function sub_0052B71C(P: TObject; A: TV; B: TV): Boolean;
end;
procedure dep_005290BC(var I: TInstr);
function dep_00522100(const O: TOperand): Integer; stdcall;
function dep_0052260C(X: Integer; const Name: AnsiString; var I: TInstr): Integer;
implementation
function TT.dep_0051F34C: Boolean; begin Result := False; end;
function TV.dep_0051F254: Boolean; begin Result := False; end;
function TV.dep_0051F270: Boolean; begin Result := False; end;
function TV.dep_0051F44C: Boolean; begin Result := False; end;
function TV.dep_0051F500: Boolean; begin Result := False; end;
function TV.dep_0051F1E8: Boolean; begin Result := False; end;
function TV.dep_0051F21C: Boolean; begin Result := False; end;
function TX.dep_005292CC(P: TObject; A: TV; N: Integer; I: PInstr): Boolean; begin Result := False; end;
function TX.dep_00529208(var I: TInstr): Boolean; begin Result := False; end;
function TX.dep_00529718(A: TV): Byte; begin Result := 0; end;
function TX.dep_00529754(P: TObject; A: TV; var O: TOperand; N1, N2: Integer): Boolean; begin Result := False; end;
function TX.dep_0052988C(P: TObject; A: TV; var O: TOperand; N1, N2: Integer): Boolean; begin Result := False; end;
procedure dep_005290BC(var I: TInstr); begin end;
procedure TOperand.dep_0051B584(K: Byte); begin end;
function dep_00522100(const O: TOperand): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(X: Integer; const Name: AnsiString; var I: TInstr): Integer; begin Result := 0; end;
function TX.sub_0052B71C(P: TObject; A: TV; B: TV): Boolean;
var I: TInstr; IA: Integer absolute I; T: TOperand;
begin
  Self := Self; A := A;
  Result := False;
  if A.dep_0051F254 and B.dep_0051F270 and (A.dep_0051F44C or A.dep_0051F500) and (B.dep_0051F44C or B.dep_0051F500) then begin
    dep_005290BC(I);
    if (A.F18.F2C = 3) or (B.F18.F2C = 3) then begin
      if not dep_005292CC(P, A, 0, nil) then Exit;
      if not dep_005292CC(P, B, 0, @I) then Exit;
      if B.F18.dep_0051F34C then I.Code := dep_0052260C(dep_00522100(I.B), 'f.div.f', I)
      else I.Code := dep_0052260C(dep_00522100(I.B), 'f.div.i', I);
      if not dep_00529208(I) then Exit;
      if not dep_005292CC(P, A, 0, @I) then Exit;
      if A.F18.dep_0051F34C then I.Code := dep_0052260C(dep_00522100(I.B), 'f.store.f.pop', I)
      else I.Code := dep_0052260C(dep_00522100(I.B), 'f.store.i.pop', I);
      if not dep_00529208(I) then Exit;
    end else begin
      if dep_00529718(A) = 1 then begin
        if not dep_00529754(P, A, T, 0, 2) then Exit;
      end else
        if not dep_00529754(P, A, T, 0, 0) then Exit;
      if A.dep_0051F1E8 and (T.F1 > 1) then begin
        I.A.dep_0051B584(1);
        I.A.F1 := T.F1;
        I.A.F2 := 1;
        I.A.F3 := 0;
        I.B.dep_0051B584(0);
        I.Code := dep_0052260C(dep_00522100(I.B), 'i.extend.s', I);
        if not dep_00529208(I) then Exit;
      end else begin
        I.A.dep_0051B584(1);
        I.A.F1 := 3;
        I.A.F2 := 1;
        I.A.F3 := 2;
        I.B := I.B;
        I.Code := dep_0052260C(dep_00522100(I.B), 'xor', I);
        if not dep_00529208(I) then Exit;
      end;
      if B.dep_0051F21C then begin
        if not dep_00529754(P, B, I.A, 1, 0) then Exit;
      end else
        if not dep_0052988C(P, B, I.A, 1, 0) then Exit;
      I.B.dep_0051B584(0);
      if A.dep_0051F1E8 then I.Code := dep_0052260C(dep_00522100(I.B), 'i.div.s', I)
      else I.Code := dep_0052260C(dep_00522100(I.B), 'i.div.u', I);
      if not dep_00529208(I) then Exit;
      if not dep_0052988C(P, A, I.A, 1, 0) then Exit;
      I.B.dep_0051B584(1);
      I.B.F1 := I.A.F1;
      I.B.F2 := 1;
      I.B.F3 := 0;
      I.Code := dep_0052260C(dep_00522100(I.B), 'mov.u', I);
      if not dep_00529208(I) then Exit;
    end;
    Result := True;
  end;
end;
end.
