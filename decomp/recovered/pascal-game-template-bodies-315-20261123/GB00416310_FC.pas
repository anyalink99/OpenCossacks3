unit GB00416310_FC;

{ FastCode CompareMem (Fastcode project), IA-32 version with
  early exits: hand-written assembler. The first dword and the last 8 bytes are
  compared with CMP (ESI is saved only when the middle loop runs); the middle uses
  XOR/OR to test 8 bytes with one branch. }

interface

function CompareMem_IA32c(P1, P2: Pointer; Length: Integer): Boolean;

implementation

function CompareMem_IA32c(P1, P2: Pointer; Length: Integer): Boolean;
asm
        SUB     ECX, 8
        JL      @@Small                 { fewer than 8 bytes }
        PUSH    EBX
        MOV     EBX, [EAX]              { first dword }
        CMP     EBX, [EDX]
        JE      @@FirstEqual
@@NotEqualPop:
        XOR     EAX, EAX
        POP     EBX
        RET
@@FirstEqual:
        ADD     EAX, ECX                { EAX/EDX = start of the last 8 bytes }
        ADD     EDX, ECX
        MOV     EBX, [EAX]
        CMP     EBX, [EDX]
        JNE     @@NotEqualPop
        MOV     EBX, [EAX+4]
        CMP     EBX, [EDX+4]
        JNE     @@NotEqualPop
        SUB     ECX, 4
        JLE     @@EqualPop              { 12 bytes or less: done }
        PUSH    ESI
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
        JNZ     @@NotEqualPop2
        ADD     ECX, 8
        JL      @@Loop
        POP     ESI
@@EqualPop:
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
@@NotEqualPop2:
        POP     ESI
        POP     EBX
@@NotEqual:
        XOR     EAX, EAX
end;

end.
