unit GB00419F90;
//! F @F
interface
procedure dep_0041D88C(A, B: Pointer; C: Integer);
procedure F(A, B: Pointer; C: Integer);
implementation
procedure dep_0041D88C(A, B: Pointer; C: Integer);
begin
end;
procedure F(A, B: Pointer; C: Integer);
begin
  dep_0041D88C(B, A, C);
end;
end.
