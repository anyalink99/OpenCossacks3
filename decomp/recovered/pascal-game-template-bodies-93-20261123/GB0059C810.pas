unit GB0059C810;
interface
type
TCell = record
  F0: array[0..1, 0..1] of Byte;
  F4: Byte;
  Pad: array[0..18] of Byte;
end;
PCell = ^TCell;
TRow = array[0..1023] of TCell;
PRow = ^TRow;
TRows = array[0..1023] of PRow;
PRows = ^TRows;
TP = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: PRows;
  function dep_0059B7CC(X, Y: Integer): Boolean;
  procedure dep_0059CA20(X, Y: Integer; K: Integer);
  procedure Outer;
end;
implementation
procedure dep_0082DFF4(X, K: Integer; var A, B: Integer); begin end;
function TP.dep_0059B7CC(X, Y: Integer): Boolean; begin Result := False; end;
procedure TP.dep_0059CA20(X, Y: Integer; K: Integer); begin end;
procedure TP.Outer;
  procedure sub_0059C810(X, Y: Integer; V: Byte);
  var A, B, C, D: Integer; I, J: Integer;
  begin
    if dep_0059B7CC(X, Y) then
    begin
      dep_0082DFF4(X, 0, A, B);
      dep_0082DFF4(Y, 0, C, D);
      for I := A + X to X + B do
        for J := Y + C to Y + D do
          if dep_0059B7CC(I, J) then
          begin
            with F10^[I shr 1]^[J shr 1] do
            begin
              F0[I and 1, J and 1] := V;
              F4 := Random(256);
            end;
            dep_0059CA20(I shr 1, J shr 1, 1);
          end;
    end;
  end;
begin
  sub_0059C810(0, 0, 0);
end;
end.
