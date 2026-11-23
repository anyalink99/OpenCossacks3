unit GB00742AA0;
interface
type
RS10C = packed record Pad: array[0..267] of Byte; F: Single; end; PRS10C = ^RS10C;
procedure sub_00742AA0(A: Pointer; V: Single);
implementation
procedure sub_00742AA0(A: Pointer; V: Single);
begin PRS10C(A)^.F := V; end;
end.
