unit GB008618DC;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_008618DC(A: Pointer);
procedure dep_00514CE0(A: Pointer);
implementation
procedure dep_00514CE0(A: Pointer);
begin end;
procedure sub_008618DC(A: Pointer);
begin dep_00514CE0(PRP30(A)^.F); end;
end.
