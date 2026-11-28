unit GB00403B84;
interface
procedure _ReadLString(var t: TTextRec; var s: AnsiString);
implementation
procedure _ReadLString(var t: TTextRec; var s: AnsiString);
asm
        { ->    EAX     pointer to Text         }
        {       EDX     pointer to AnsiString   }

        PUSH    EBX
        PUSH    ESI
        MOV     EBX,EAX
        MOV     ESI,EDX

        MOV     EAX,EDX
        CALL System.@LStrClr

        SUB     ESP,256

        MOV     EAX,EBX
        MOV     EDX,ESP
        MOV     ECX,255
        CALL System.@ReadString

        MOV     EAX,ESI
        MOV     EDX,ESP
        CALL System.@LStrFromString

        CMP     byte ptr [ESP],255
        JNE     @@exit
@@loop:

        MOV     EAX,EBX
        MOV     EDX,ESP
        MOV     ECX,255
        CALL System.@ReadString

        MOV     EDX,ESP
        PUSH    0
        MOV     EAX,ESP
        CALL System.@LStrFromString

        MOV     EAX,ESI
        MOV     EDX,[ESP]
        CALL System.@LStrCat

        MOV     EAX,ESP
        CALL System.@LStrClr
        POP     EAX

        CMP     byte ptr [ESP],255
        JE      @@loop

@@exit:
        ADD     ESP,256
        POP     ESI
        POP     EBX
end;
end.
