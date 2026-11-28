unit GB00404794;
interface
procedure dep_0040474C;
procedure       _FindDynaInst;
implementation
procedure dep_0040474C;
begin
end;
procedure       _FindDynaInst;
asm
        PUSH    ESI
        MOV     ESI,EDX
        MOV     EAX,[EAX]
        CALL    dep_0040474C
        MOV     EAX,ESI
        POP     ESI
        JNE     @@exit
        POP     ECX
        JMP System.@AbstractError
@@exit:
end;
end.
