{$H+,I-,R-,O+,W-}
unit GB00406B94_Q3;
interface
procedure FinalizeArray(p, typeInfo: Pointer; cnt: Integer);
implementation
procedure FinalizeArray(p, typeInfo: Pointer; cnt: Integer);
asm
        JMP System.@FinalizeArray
end;
end.
