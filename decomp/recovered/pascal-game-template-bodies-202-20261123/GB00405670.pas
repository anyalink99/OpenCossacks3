unit GB00405670;
interface
procedure _LStrFromArray(var Dest: AnsiString; Source: PAnsiChar; Length: Integer);
implementation
procedure _LStrFromArray(var Dest: AnsiString; Source: PAnsiChar; Length: Integer);
asm
        PUSH    EDI
        PUSH    EAX
        PUSH    ECX
        MOV     EDI,EDX
        XOR     EAX,EAX
        REPNE   SCASB
        JNE     @@1
        NOT     ECX
@@1:    POP     EAX
        ADD     ECX,EAX
        POP     EAX
        POP     EDI
        JMP System.@LStrFromPCharLen
end;
end.
