unit GB00414C68_P6;
//VA 00414C68
//SYM PosExIC
//NOTE BASM: case-insensitive PosEx of the FastCode StringReplace unit (_Unit13), hand-written IA32 (no Delphi frame, pushes inside the body, two-at-a-time unrolled compare loops through the 256-byte upper-case table)
interface
var
  dep_008FF9FC: array[Char] of Char;  { upper-case table built by the unit initialisation 00414B10 }
function PosExIC(const SubStr, S: AnsiString; Offset: Integer): Integer;
implementation
function PosExIC(const SubStr, S: AnsiString; Offset: Integer): Integer;
asm
        { ->    EAX SubStr, EDX S, ECX Offset    <- EAX position or 0 }
        PUSH    EBX
        PUSH    ESI
        PUSH    EDX                   { [ESP] = S, for the result }
        TEST    EAX,EAX
        JE      @@NotFound            { empty SubStr }
        TEST    EDX,EDX
        JE      @@NotFound            { empty S }
        MOV     ESI,ECX
        MOV     ECX,[EDX-4]           { Length(S) }
        MOV     EBX,[EAX-4]           { Length(SubStr) }
        ADD     ECX,EDX
        SUB     ECX,EBX               { ECX = last possible start }
        LEA     EDX,[EDX+ESI-1]       { EDX = @S[Offset] }
        CMP     EDX,ECX
        JG      @@NotFound
        CMP     EBX,1
        JLE     @@SingleChar

        { SubStr of two or more chars: EDI = table, EBX = first char upper-cased }
        PUSH    EDI
        PUSH    EBP
        LEA     EDI,[EBX-2]
        MOV     ESI,EAX
        PUSH    EDI                   { [ESP+4] = Length(SubStr) - 2 }
        PUSH    ECX                   { [ESP]   = last possible start }
        LEA     EDI,dep_008FF9FC
        MOVZX   EBX,BYTE PTR [EAX]
        MOVZX   EBX,BYTE PTR [EDI+EBX]
@@Loop:
        { candidate at EDX }
        MOVZX   EAX,BYTE PTR [EDX]
        MOVZX   EAX,BYTE PTR [EDI+EAX]
        CMP     EAX,EBX
        JNE     @@TryNext
        MOV     EBP,[ESP+4]
@@Compare0:
        { compare the rest backwards, two chars per step }
        MOVZX   EAX,BYTE PTR [EBP+ESI]
        MOVZX   ECX,BYTE PTR [EBP+EDX]
        MOVZX   EAX,BYTE PTR [EDI+EAX]
        MOVZX   ECX,BYTE PTR [EDI+ECX]
        CMP     EAX,ECX
        JNE     @@TryNext
        MOVZX   EAX,BYTE PTR [EBP+ESI+1]
        MOVZX   ECX,BYTE PTR [EBP+EDX+1]
        MOVZX   EAX,BYTE PTR [EDI+EAX]
        MOVZX   ECX,BYTE PTR [EDI+ECX]
        CMP     EAX,ECX
        JNE     @@TryNext
        SUB     EBP,2
        JAE     @@Compare0
        POP     ECX
        POP     EDI
        POP     EBP
        POP     EDI
        JMP     @@Found0
@@TryNext:
        { candidate at EDX + 1 }
        MOVZX   EAX,BYTE PTR [EDX+1]
        MOVZX   EAX,BYTE PTR [EDI+EAX]
        CMP     BL,AL
        JNE     @@Advance
        MOV     EBP,[ESP+4]
@@Compare1:
        MOVZX   EAX,BYTE PTR [EBP+ESI]
        MOVZX   ECX,BYTE PTR [EBP+EDX+1]
        MOVZX   EAX,BYTE PTR [EDI+EAX]
        MOVZX   ECX,BYTE PTR [EDI+ECX]
        CMP     EAX,ECX
        JNE     @@Advance
        MOVZX   EAX,BYTE PTR [EBP+ESI+1]
        MOVZX   ECX,BYTE PTR [EBP+EDX+2]
        MOVZX   EAX,BYTE PTR [EDI+EAX]
        MOVZX   ECX,BYTE PTR [EDI+ECX]
        CMP     EAX,ECX
        JNE     @@Advance
        SUB     EBP,2
        JAE     @@Compare1
        POP     ECX
        POP     EDI
        POP     EBP
        POP     EDI
        JMP     @@Found1
@@Advance:
        ADD     EDX,2
        CMP     EDX,[ESP]
        JLE     @@Loop
        POP     ECX
        POP     EDI
        POP     EBP
        POP     EDI
        JMP     @@NotFound

@@SingleChar:
        { one-char SubStr (flags still from CMP EBX,1) }
        JL      @@NotFound
        LEA     ESI,dep_008FF9FC
        MOVZX   EBX,BYTE PTR [EAX]
        MOVZX   EBX,BYTE PTR [ESI+EBX]
@@CharLoop:
        MOVZX   EAX,BYTE PTR [EDX]
        MOVZX   EAX,BYTE PTR [ESI+EAX]
        CMP     EAX,EBX
        JE      @@Found0
        MOVZX   EAX,BYTE PTR [EDX+1]
        MOVZX   EAX,BYTE PTR [ESI+EAX]
        CMP     EAX,EBX
        JE      @@Found1
        ADD     EDX,2
        CMP     EDX,ECX
        JLE     @@CharLoop
@@NotFound:
        XOR     EAX,EAX
        POP     EDX
        POP     ESI
        POP     EBX
        RET
@@Found1:
        { match at EDX + 1, if still inside S }
        CMP     EDX,ECX
        JGE     @@NotFound
        ADD     EDX,1
@@Found0:
        { Result := EDX - Pointer(S) + 1 }
        POP     ECX
        POP     ESI
        POP     EBX
        NEG     ECX
        LEA     EAX,[EDX+ECX+1]
end;
end.
