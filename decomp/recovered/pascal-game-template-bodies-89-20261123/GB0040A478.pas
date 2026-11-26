unit GB0040A478;
interface
type
PNode = ^TNode;
TNode = record F0: PNode; F4: PNode; end;
TTabRec = record F0, F4: Integer; F8, FC: Pointer; F10, F14, F18, F1C: Integer; end;
var
  dep_008FD7D0: TNode;
  dep_008FF874: TNode;
  dep_008F20D8: array[0..55] of TTabRec;
  dep_008FD870: array[0..1023] of TNode;
  dep_008FD7EC: Integer;
  dep_008FD7E8: Integer;
  dep_008FD7F0: array[0..127] of Byte;
function dep_00408444(P: Pointer; Size, F: Cardinal): LongBool; stdcall;
procedure sub_0040A478;
implementation
function dep_00408444(P: Pointer; Size, F: Cardinal): LongBool; stdcall; begin Result := False; end;
procedure sub_0040A478;
var R1, R2, P, N, M: PNode; I: Integer;
begin
  R1 := @dep_008FD7D0;
  R2 := @dep_008FF874;
  P := R1.F4;
  while Cardinal(P) <> Cardinal(R1) do
  begin
    N := P.F4;
    dep_00408444(P, 0, $8000);
    P := N;
  end;
  for I := 0 to 55 do
  begin
    dep_008F20D8[I].FC := @dep_008F20D8[I];
    dep_008F20D8[I].F8 := @dep_008F20D8[I];
    dep_008F20D8[I].F10 := 1;
    dep_008F20D8[I].F14 := 0;
  end;
  R1.F0 := R1;
  R1.F4 := R1;
  for I := 0 to 1023 do
  begin
    P := @dep_008FD870[I];
    P.F0 := P;
    P.F4 := P;
  end;
  dep_008FD7EC := 0;
  FillChar(dep_008FD7F0, 128, 0);
  dep_008FD7E8 := 0;
  P := R2.F4;
  while Cardinal(P) <> Cardinal(R2) do
  begin
    M := P.F4;
    dep_00408444(P, 0, $8000);
    P := M;
  end;
  R2.F0 := R2;
  R2.F4 := R2;
end;
end.
