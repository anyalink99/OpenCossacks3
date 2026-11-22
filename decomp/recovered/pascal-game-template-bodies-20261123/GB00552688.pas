unit GB00552688;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RPA0 = packed record Pad: array[0..159] of Byte; F: Pointer; end; PRPA0 = ^RPA0;
function sub_00552688(A: Pointer): AnsiString;
implementation
function sub_00552688(A: Pointer): AnsiString;
begin Result := PRA3C(PRPA0(A)^.F)^.F; end;
end.
