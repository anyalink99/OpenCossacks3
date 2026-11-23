unit GB005FB468;
interface
type
RP4C = packed record Pad: array[0..75] of Byte; F: Pointer; end; PRP4C = ^RP4C;
RPD8 = packed record Pad: array[0..215] of Byte; F: Pointer; end; PRPD8 = ^RPD8;
procedure sub_005FB468(V: Single);
function dep_00705944(V: Single): Pointer;
function dep_007101F0(P: Pointer): Pointer;
procedure dep_007775F4(P: Pointer);
implementation
function dep_00705944(V: Single): Pointer;
begin Result := nil; end;
function dep_007101F0(P: Pointer): Pointer;
begin Result := nil; end;
procedure dep_007775F4(P: Pointer);
begin end;
procedure sub_005FB468(V: Single);
begin dep_007775F4(PRPD8(dep_007101F0(PRP4C(dep_00705944(V))^.F))^.F); end;
end.
