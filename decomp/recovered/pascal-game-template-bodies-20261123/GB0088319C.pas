unit GB0088319C;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP68 = packed record Pad: array[0..103] of Byte; F: Pointer; end; PRP68 = ^RP68;
function sub_0088319C(A: Pointer): AnsiString;
implementation
function sub_0088319C(A: Pointer): AnsiString;
begin Result := PRA3C(PRP68(A)^.F)^.F; end;
end.
