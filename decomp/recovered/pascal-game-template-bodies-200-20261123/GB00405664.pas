unit GB00405664;
interface
procedure _LStrFromString(var Dest: AnsiString; const Source: ShortString);
implementation
procedure _LStrFromString(var Dest: AnsiString; const Source: ShortString);
asm
        XOR     ECX,ECX
        MOV     CL,[EDX]
        INC     EDX
        JMP System.@LStrFromPCharLen
end;
end.
