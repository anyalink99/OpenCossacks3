unit GB007D5A40;
interface
type
TQ = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TP = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TQ;
  procedure dep_007D5A50(A, B: Integer);
  procedure M(A: Integer);
end;
implementation
procedure TP.dep_007D5A50(A, B: Integer); begin end;
procedure TP.M(A: Integer);
var
  K, C: Integer;
begin
  C := A;
  K := FC.FC;
  dep_007D5A50(K, C);
end;
end.
