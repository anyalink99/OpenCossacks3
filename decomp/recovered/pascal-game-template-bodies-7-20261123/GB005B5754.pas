unit GB005B5754;
interface
type
RC18 = packed record Pad: array[0..23] of Byte; F: Cardinal; end; PRC18 = ^RC18;
RP20 = packed record Pad: array[0..31] of Byte; F: Pointer; end; PRP20 = ^RP20;
procedure sub_005B5754(A: Pointer; V: Cardinal);
implementation
procedure sub_005B5754(A: Pointer; V: Cardinal);
begin PRC18(PRP20(A)^.F)^.F := V; end;
end.
