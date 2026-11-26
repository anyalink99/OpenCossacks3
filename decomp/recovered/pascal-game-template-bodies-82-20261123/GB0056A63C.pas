unit GB0056A63C;
interface
type
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  procedure sub_0056A63C(A: Single);
end;
function dep_004A698C(X: Single): Integer;
implementation
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
procedure TX.sub_0056A63C(A: Single);
var N: Integer;
begin
  N := FB0 - FAC;
  FB4 := dep_004A698C(N * A - 1) mod N + FAC + 1;
  FB8 := 0;
end;
end.
