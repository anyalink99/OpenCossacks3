unit GB008321A4;
interface
type
TRec = packed record
  F0: Integer;
  A: array[0..1, 0..1] of Byte;
  F8: Byte;
  Pad: array[0..2] of Byte;
  FC: Byte;
end;
TRow = array[0..65535] of TRec;
PRow = ^TRow;
TRows = array[0..65535] of PRow;
PRows = ^TRows;
TP = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: PRows;
  function dep_0082EB4C(A, B: Integer): Boolean;
  procedure Outer;
end;
procedure dep_0082DFF4(V, K: Integer; var A, B: Integer);
implementation
procedure dep_0082DFF4(V, K: Integer; var A, B: Integer); begin end;
function TP.dep_0082EB4C(A, B: Integer): Boolean; begin Result := False; end;
procedure TP.Outer;
  procedure sub_008321A4(X, Y: Integer; B: Byte);
  var X0, X1, Y0, Y1: Integer; I, J: Integer;
  begin
    dep_0082DFF4(X, 0, X0, X1);
    dep_0082DFF4(Y, 0, Y0, Y1);
    for I := X0 + X to X + X1 do
      for J := Y + Y0 to Y + Y1 do
        if dep_0082EB4C(I, J) then
          with F20^[I shr 1]^[J shr 1] do
          begin
            if A[I and 1, J and 1] = 0 then FC := 1;
            A[I and 1, J and 1] := 1;
            F8 := B;
          end;
  end;
begin
  sub_008321A4(0, 0, 0);
end;
end.
