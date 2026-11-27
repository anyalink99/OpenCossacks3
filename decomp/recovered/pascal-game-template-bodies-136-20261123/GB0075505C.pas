unit GB0075505C;
interface
type
TCell = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
end;
TRow = array[0..0] of TCell;
PRow = ^TRow;
TRows = array[0..0] of PRow;
PRows = ^TRows;
TM = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: PRows;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Byte;
  F65: Boolean;
  procedure dep_007D9694(A, B, V: Integer);
end;
T4 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: TM;
end;
TX = class(TObject)
  F4: T4;
  procedure sub_0075505C(X, Y, V: Integer);
end;
implementation
procedure TM.dep_007D9694(A, B, V: Integer); begin end;
procedure TX.sub_0075505C(X, Y, V: Integer);
var M: TM; W, B, A: Integer;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  M := F4.F14;
  M := M; M := M; M := M; M := M; M := M; M := M;
  W := M.F8; W := W; W := W; W := W;
  if (X > -W div 2) and (X < W div 2) and (Y > -M.F4 div 2) and (Y < M.F4 div 2) then
  begin
    A := X + W div 2;
    B := Y + M.F4 div 2; B := B; B := B;
    if M.F65 then
      TM(Integer(M) * 1).dep_007D9694(A, B, V);
    F4.F14.FC^[A]^[B].F1C := V;
  end;
end;
end.
