unit GB005CFF34;
interface
type
RP90 = packed record Pad: array[0..143] of Byte; F: Pointer; end; PRP90 = ^RP90;
procedure sub_005CFF34(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFF34(A: Pointer);
begin dep_005CF6A4(A, @PRP90(A)^.F); end;
end.
