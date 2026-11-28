unit GB00405AB0;
interface
procedure _LStrOfChar{ c: Char; count: Integer): AnsiString };
implementation
procedure       _LStrOfChar{ c: Char; count: Integer): AnsiString };
asm
        { ->    AL      c               }
        {       EDX     count           }
        {       ECX     result  }

        PUSH    EBX
        PUSH    ESI
        PUSH    EDI

        MOV     EBX,EAX
        MOV     ESI,EDX
        MOV     EDI,ECX

        MOV     EAX,ECX
        CALL System.@LStrClr

        TEST    ESI,ESI
        JLE     @@exit

        MOV     EAX,ESI
        CALL System.@NewAnsiString

        MOV     [EDI],EAX

        MOV     EDX,ESI
        MOV     CL,BL

        CALL System.@FillChar

@@exit:
        POP     EDI
        POP     ESI
        POP     EBX

end;
end.
