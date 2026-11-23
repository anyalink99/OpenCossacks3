unit GB0075C358;
interface
type
RA28 = packed record Pad: array[0..39] of Byte; F: AnsiString; end; PRA28 = ^RA28;
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
function sub_0075C358(A: Pointer): AnsiString;
implementation
function sub_0075C358(A: Pointer): AnsiString;
begin Result := PRA28(PRP4(A)^.F)^.F; end;
end.
