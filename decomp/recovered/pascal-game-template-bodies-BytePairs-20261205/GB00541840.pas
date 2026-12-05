unit GB00541840;
interface
var
  { two 2-byte initialized globals (identifier not evidenced; value, type and placement proved by the compile, owner
    decision Q-DATA9-1): DCC32 starts each initialized global on a 4-byte boundary and fills the two bytes after a
    2-byte one with 8BC0 (native 0x8F6140..0x8F6147: 00 00 8B C0 00 00 8B C0). }
  BytePairA: array[0..1] of Byte = (0, 0);
  BytePairB: array[0..1] of Byte = (0, 0);
procedure sub_00541840;
implementation
procedure sub_00541840;
begin end;
initialization
  BytePairA[0] := 1;
  BytePairA[1] := 0;
  BytePairB[0] := 0;
  BytePairB[1] := 0;
end.
