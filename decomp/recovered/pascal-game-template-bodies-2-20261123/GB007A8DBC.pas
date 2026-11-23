unit GB007A8DBC;
interface
type
RS1CC = packed record Pad: array[0..459] of Byte; F: Single; end; PRS1CC = ^RS1CC;
procedure sub_007A8DBC(A: Pointer; V: Single);
implementation
procedure sub_007A8DBC(A: Pointer; V: Single);
begin PRS1CC(A)^.F := V; end;
end.
