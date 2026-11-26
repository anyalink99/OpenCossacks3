unit GB00505D7C;
//SYM TX.sub_00505D7C
interface
type
TP = record X, Y: Integer; end;
TPA = array[0..100000] of TP;
PPA = ^TPA;
TRows = array[0..100000] of PPA;
TX = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: ^TRows;
  procedure sub_00505D7C(I, J: Integer; A, B: Integer);
end;
implementation
procedure TX.sub_00505D7C(I, J: Integer; A, B: Integer);
begin
  with F64^[I]^[J] do begin
    X := A;
    Y := B;
  end;
end;
end.
