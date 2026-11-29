{$H+,I-,R-,O+,W-}
unit GB00406B9C_Q3;
interface
procedure DynArrayClear(var a: Pointer; typeInfo: Pointer);
implementation
procedure DynArrayClear(var a: Pointer; typeInfo: Pointer);
asm
  CALL System.@DynArrayClear
end;
end.
