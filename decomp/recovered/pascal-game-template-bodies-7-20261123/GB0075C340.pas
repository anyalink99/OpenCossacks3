unit GB0075C340;
interface
type
RA24 = packed record Pad: array[0..35] of Byte; F: AnsiString; end; PRA24 = ^RA24;
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
function sub_0075C340(A: Pointer): AnsiString;
implementation
function sub_0075C340(A: Pointer): AnsiString;
begin Result := PRA24(PRP4(A)^.F)^.F; end;
end.
