unit GB005E291C;
//! F @F
interface
procedure dep_0050ABAC(A, B: Pointer; C: Integer);
procedure F(A, B: Pointer; C: Integer);
implementation
procedure dep_0050ABAC(A, B: Pointer; C: Integer);
begin
end;
procedure F(A, B: Pointer; C: Integer);
begin
  dep_0050ABAC(B, A, C);
end;
end.
