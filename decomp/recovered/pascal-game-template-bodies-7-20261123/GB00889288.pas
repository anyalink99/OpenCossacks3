unit GB00889288;
interface
type
RP54 = packed record Pad: array[0..83] of Byte; F: Pointer; end; PRP54 = ^RP54;
procedure sub_00889288(A: Pointer);
procedure dep_00424EEC(A: Pointer);
implementation
procedure dep_00424EEC(A: Pointer);
begin end;
procedure sub_00889288(A: Pointer);
begin dep_00424EEC(PRP54(A)^.F); end;
end.
