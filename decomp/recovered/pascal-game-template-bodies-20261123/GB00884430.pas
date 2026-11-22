unit GB00884430;
interface
type
RPA0 = packed record Pad: array[0..159] of Byte; F: Pointer; end; PRPA0 = ^RPA0;
procedure sub_00884430(A: Pointer);
procedure dep_0089E038(A: Pointer);
implementation
procedure dep_0089E038(A: Pointer);
begin end;
procedure sub_00884430(A: Pointer);
begin dep_0089E038(PRPA0(A)^.F); end;
end.
