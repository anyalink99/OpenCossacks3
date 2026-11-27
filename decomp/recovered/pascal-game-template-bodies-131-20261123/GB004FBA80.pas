unit GB004FBA80;
interface
type
T8 = record A, B: Integer; end;
TRow = array[0..100000] of T8;
PRow = ^TRow;
TRows = array[0..100000] of PRow;
PRows = ^TRows;
TX = class(TObject)
  Pad0: array[4..$63] of Byte;
  F64: PRows;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  procedure sub_004FBA80;
end;
function dep_0040BC58(Size: Integer): Pointer;
implementation
function dep_0040BC58(Size: Integer): Pointer; begin Result := nil; end;
procedure TX.sub_004FBA80;
var W: Integer; P: PRows; N, I, J, A, B: Integer;
begin
  N := F70 * F6C;
  if N = 0 then begin
    if F64 <> nil then begin
      FreeMem(F64^[0]);
      FreeMem(F64);
      F64 := nil;
    end;
  end else begin
    GetMem(P, F6C * 4);
    P^[0] := dep_0040BC58(N * 8);
    for I := 1 to F6C - 1 do
      P^[I] := PRow(I * 8 * F70 + Integer(P^[0]));
    J := F68; I := F74;
    if I < J then N := I else N := J;
    J := F70; I := F78;
    if I < J then W := I else W := J;
    for I := 0 to N - 1 do
      for J := 0 to W - 1 do
        P^[I]^[J] := F64^[I]^[J];
    if F64 <> nil then begin
      FreeMem(F64^[0]);
      FreeMem(F64);
    end;
    F64 := P;
  end;
  F74 := F68;
  F78 := F70;
end;
end.
