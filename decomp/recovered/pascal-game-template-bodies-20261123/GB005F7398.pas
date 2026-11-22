unit GB005F7398;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP1A0 = packed record Pad: array[0..415] of Byte; F: Pointer; end; PRP1A0 = ^RP1A0;
function sub_005F7398(A: Pointer): AnsiString;
implementation
function sub_005F7398(A: Pointer): AnsiString;
begin Result := PRA3C(PRP1A0(A)^.F)^.F; end;
end.
