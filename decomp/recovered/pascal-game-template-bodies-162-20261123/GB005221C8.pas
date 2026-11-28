unit GB005221C8;
interface
type
TP = class(TObject)
end;
procedure dep_00522184(A: TP; B: Integer);
function M(A: TP; B: Integer): TP;
implementation
procedure dep_00522184(A: TP; B: Integer); begin end;
function M(A: TP; B: Integer): TP;
begin
  Result := A;
  dep_00522184(A, B);
end;
end.
