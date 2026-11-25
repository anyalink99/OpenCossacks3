unit GB0057A4BC;
interface
type
TRec = packed record
  X, Y: Word;
  Z, T: Byte;
  Pad: array[0..3] of Byte;
end;
TRecArr = array[0..10000] of TRec;
var
  dep_008F701C: Integer;
  dep_00903874: ^TRecArr;
procedure dep_0057A700;
function sub_0057A4BC(A, B, C, D: Integer): Word;
implementation
procedure dep_0057A700; begin end;
function sub_0057A4BC(A, B, C, D: Integer): Word;
var R: Word; I, BX, BY, BZ: Integer;
begin
  dep_0057A700;
  R := 0;
  BX := 9999;
  BY := 9999;
  BZ := 99;
  for I := 1 to dep_008F701C - 1 do
    with dep_00903874^[I] do
      if (A <= X) and (X - A <= BX) and (B <= Y) and (Y - B <= BY) and (C <= Z) and (Z - C <= BZ) then
      begin
        BX := X - A;
        BY := Y - B;
        BZ := Z - C;
        R := I;
        if (D <> 0) and (T = D) and (BX = 0) and (BY = 0) and (BZ = 0) then Break;
      end;
  Result := R;
end;
end.
