unit GB004162A8_FC;

{ FastCode CompareMem (Fastcode project), IA-32 version with XOR/OR tests:
  hand-written assembler. Differences are collected with XOR/OR so each pass of
  8 bytes needs one branch; the first dword and the last 8 bytes are tested together. }

interface

function CompareMem_IA32b(P1, P2: Pointer; Length: Integer): Boolean;

implementation

function CompareMem_IA32b(P1, P2: Pointer; Length: Integer): Boolean;
asm
        SUB     ECX, 8
        JL      @@Small                 { fewer than 8 bytes }
        PUSH    EBX
        PUSH    ESI
        MOV     EBX, [EAX]              { first dword ... }
        XOR     EBX, [EDX]
        ADD     EAX, ECX                { EAX/EDX = start of the last 8 bytes }
        ADD     EDX, ECX
        MOV     ESI, [EAX]              { ... and the last 8 bytes }
        XOR     ESI, [EDX]
        OR      EBX, ESI
        MOV     ESI, [EAX+4]
        XOR     ESI, [EDX+4]
        OR      EBX, ESI
        JNZ     @@NotEqualPop
        SUB     ECX, 4
        JLE     @@EqualPop              { 12 bytes or less: done }
        NEG     ECX                     { ECX = dword-aligned negative offset from EAX }
        ADD     ECX, EAX
        AND     ECX, -4
        SUB     ECX, EAX
@@Loop:                                 { 8 bytes per pass up to the last 8 }
        MOV     EBX, [EAX+ECX]
        MOV     ESI, [EAX+ECX+4]
        XOR     EBX, [EDX+ECX]
        XOR     ESI, [EDX+ECX+4]
        OR      EBX, ESI
        JNZ     @@NotEqualPop
        ADD     ECX, 8
        JL      @@Loop
@@EqualPop:
        POP     ESI
        POP     EBX
@@Equal:
        MOV     AL, 1
        RET
@@Small:
        ADD     ECX, 8
        JLE     @@Equal                 { Length <= 0: equal }
@@ByteLoop:                             { CL counts, CH compares }
        MOV     CH, [EAX]
        XOR     CH, [EDX]
        JNZ     @@NotEqual
        ADD     EAX, 1
        ADD     EDX, 1
        SUB     CL, 1
        JNZ     @@ByteLoop
        JMP     @@Equal
@@NotEqualPop:
        POP     ESI
        POP     EBX
@@NotEqual:
        XOR     EAX, EAX
end;

end.
