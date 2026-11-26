unit GB0059BC90;
interface
type
TP = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0059BC80(X, Y: Integer): Single;
  function dep_0059B8FC(X, Y: Integer): Single;
  procedure dep_0059B934(X, Y: Integer; V: Single);
  procedure Outer;
end;
implementation
function TP.dep_0059BC80(X, Y: Integer): Single; begin Result := 0; end;
function TP.dep_0059B8FC(X, Y: Integer): Single; begin Result := 0; end;
procedure TP.dep_0059B934(X, Y: Integer; V: Single); begin end;
procedure TP.Outer;
var SA: Pointer absolute Self;
  procedure sub_0059BC90(X, Y: Integer);
  var H, V, A1, A2, A3, A4, A5: Single; A, B: Integer;
  begin
    A := F4 div 2 + X;
    B := F8 div 2 + Y;
    A1 := dep_0059BC80(A - 1, B);
    A2 := dep_0059BC80(A + 1, B);
    A3 := dep_0059BC80(A, B - 1);
    A4 := dep_0059BC80(A, B + 1);
    A5 := dep_0059BC80(A, B);
    H := (A1 + A2) / 2;
    V := (A3 + A4) / 2;
    dep_0059B934(A, B, dep_0059B8FC(A, B) + ((H + V) / 2 - A5) / 2);
  end;
begin
  sub_0059BC90(0, 0);
end;
end.
