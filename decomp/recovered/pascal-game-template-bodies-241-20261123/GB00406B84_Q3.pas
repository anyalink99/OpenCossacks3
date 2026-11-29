{$H+,I-,R-,O+,W-}
unit GB00406B84_Q3;
interface
procedure       dep_004065A4{ dest, source, typeInfo: Pointer; cnt: Integer };
procedure CopyArray(dest, source, typeInfo: Pointer; cnt: Integer);
implementation
procedure       dep_004065A4{ dest, source, typeInfo: Pointer; cnt: Integer };
begin
end;
procedure CopyArray(dest, source, typeInfo: Pointer; cnt: Integer);
asm
        PUSH    dword ptr [EBP+8]
        CALL dep_004065A4
end;
end.
