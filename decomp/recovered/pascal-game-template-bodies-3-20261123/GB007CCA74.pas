unit GB007CCA74;
interface
procedure sub_007CCA74(A: Pointer; V: Single);
procedure dep_004CB27C(A: Pointer; V: Single);
implementation
procedure dep_004CB27C(A: Pointer; V: Single);
begin end;
procedure sub_007CCA74(A: Pointer; V: Single);
begin dep_004CB27C(A, V); end;
end.
