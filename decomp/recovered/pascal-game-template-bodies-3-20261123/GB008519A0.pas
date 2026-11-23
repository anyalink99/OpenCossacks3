unit GB008519A0;
interface
type
TV4 = array[0..3] of Single;
procedure sub_008519A0(A: Pointer; var V: TV4);
implementation
procedure sub_008519A0(A: Pointer; var V: TV4);
begin V[0] := 0.5; V[1] := 0.5; V[2] := 0.5; V[3] := 0; end;
end.
