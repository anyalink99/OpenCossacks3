unit GB004CD0D0;
interface
type
RPA0 = packed record Pad: array[0..159] of Byte; F: Pointer; end; PRPA0 = ^RPA0;
procedure sub_004CD0D0(A: Pointer);
procedure dep_004EFD28(A: Pointer);
implementation
procedure dep_004EFD28(A: Pointer);
begin end;
procedure sub_004CD0D0(A: Pointer);
begin dep_004EFD28(PRPA0(A)^.F); end;
end.
