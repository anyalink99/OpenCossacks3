unit GB00405CDC;
interface
procedure _WStrFromWArray(var Dest: WideString; Source: PWideChar; Length: Integer);
implementation
procedure _WStrFromWArray(var Dest: WideString; Source: PWideChar; Length: Integer);
asm
        PUSH    EDI
        PUSH    EAX
        PUSH    ECX
        MOV     EDI,EDX
        XOR     EAX,EAX
        REPNE   SCASW
        JNE     @@1
        NOT     ECX
@@1:    POP     EAX
        ADD     ECX,EAX
        POP     EAX
        POP     EDI
        JMP System.@WStrFromPWCharLen
end;
end.
