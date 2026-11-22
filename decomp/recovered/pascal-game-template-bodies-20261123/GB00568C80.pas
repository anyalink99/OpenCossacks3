unit GB00568C80;
interface
type
RPA0 = packed record Pad: array[0..159] of Byte; F: Pointer; end; PRPA0 = ^RPA0;
procedure sub_00568C80(A: Pointer);
procedure dep_0055272C(A: Pointer);
implementation
procedure dep_0055272C(A: Pointer);
begin end;
procedure sub_00568C80(A: Pointer);
begin dep_0055272C(PRPA0(A)^.F); end;
end.
