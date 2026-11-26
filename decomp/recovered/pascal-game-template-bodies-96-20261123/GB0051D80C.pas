unit GB0051D80C;
//va=51D80C
//size=110
//sym=TX.Create
//keep=@TX.Create
//binds={"GB0051D80C.TP.Create": 5371668}
interface
type
TS = set of 0..31;
TP = class(TObject)
  F4, F8, FC: Integer;
  F10: TS;
  Pad: array[0..$2C-$14-1] of Byte;
  F2C: Byte;
  Pad2: array[0..$60-$2D-1] of Byte;
  constructor Create(A: Pointer; P1, P2: Integer);
end;
{$A1}
TX = class(TP)
  F60: Byte;
  F61: TS;
  F65: TS;
  constructor Create(A: Pointer; P1, P2: Integer);
end;
{$A8}
implementation
constructor TP.Create(A: Pointer; P1, P2: Integer); begin end;
constructor TX.Create(A: Pointer; P1, P2: Integer);
begin
  F60 := 3;
  F61 := [];
  F65 := [1, 4, 5, 7, 8, 10];
  inherited Create(A, P1, P2);
  F10 := F10 - [2];
  F2C := 7;
end;
end.
