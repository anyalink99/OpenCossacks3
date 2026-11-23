unit GB00742AB0;
interface
type
RS110 = packed record Pad: array[0..271] of Byte; F: Single; end; PRS110 = ^RS110;
procedure sub_00742AB0(A: Pointer; V: Single);
implementation
procedure sub_00742AB0(A: Pointer; V: Single);
begin PRS110(A)^.F := V; end;
end.
