unit GB0041616C_FC;

{ FastCode CompareMem (Fastcode project), SSE2 version with two save levels:
  hand-written assembler. Blocks below 32 bytes are compared two bytes per pass
  with only ESI/EDI saved; longer blocks save EBX as well and compare 16 bytes at
  a time with MOVDQU/PCMPEQB/PMOVMSKB. }

interface

function CompareMem_SSE2_32(P1, P2: Pointer; Length: Integer): Boolean;

implementation

function CompareMem_SSE2_32(P1, P2: Pointer; Length: Integer): Boolean;
const
  SSESIZE = 32;                         { from here: 16-byte SSE2 compares }
asm
        PUSH    ESI
        PUSH    EDI
        TEST    ECX, ECX
        JLE     @@Equal                 { Length <= 0: equal }
        CMP     ECX, SSESIZE
        JGE     @@Large
        MOV     ESI, EDX
        LEA     EDI, [ECX+EAX]          { EDI = end of P1 }
@@ByteLoop:                             { two bytes per pass }
        MOVZX   EDX, BYTE PTR [EAX]
        CMP     DL, [ESI]
        JNE     @@NotEqual
        ADD     EAX, 1
        CMP     EDI, EAX
        JBE     @@ByteEqual
        ADD     ESI, 1
        MOVZX   EDX, BYTE PTR [EAX]
        CMP     DL, [ESI]
        JNE     @@NotEqual
        ADD     EAX, 1
        ADD     ESI, 1
        CMP     EDI, EAX
        JA      @@ByteLoop
@@ByteEqual:
        XOR     EAX, EAX
        ADD     EAX, 1
        POP     EDI
        POP     ESI
        RET
@@Large:
        PUSH    EBX
        MOV     EDI, EAX
        MOV     ESI, EDX
        LEA     EAX, [ECX+EAX]
        MOV     EDX, EDI
        AND     EDX, 15
        MOV     EAX, 16
        SUB     EAX, EDX                { bytes up to the next 16-byte boundary of P1 }
        MOV     EBX, EDI
        MOV     EDX, [EDI]              { compare the first 16 bytes by dwords }
        CMP     EDX, [ESI]
        JNE     @@NotEqualX
        MOV     EDX, [EDI+4]
        CMP     EDX, [ESI+4]
        JNE     @@NotEqualX
        MOV     EDX, [EDI+8]
        CMP     EDX, [ESI+8]
        JNE     @@NotEqualX
        MOV     EDX, [EDI+12]
        CMP     EDX, [ESI+12]
        JNE     @@NotEqualX
        ADD     EDI, EAX                { P1 16-byte aligned from here }
        ADD     ESI, EAX
        ADD     ECX, EBX                { ECX = end of P1 }
        SUB     ECX, 16
@@SSELoop:                              { 16 bytes per pass }
        MOVDQU  XMM0, [ESI]
        PCMPEQB XMM0, [EDI]
        PMOVMSKB EBX, XMM0
        CMP     EBX, $FFFF              { all 16 bytes equal? }
        JNE     @@NotEqualX
        ADD     EDI, 16
        ADD     ESI, 16
        CMP     EDI, ECX
        JLE     @@SSELoop
        ADD     ECX, 16
        CMP     EDI, ECX
        JGE     @@EqualX
@@TailLoop:                             { the last 1..15 bytes }
        MOVZX   EDX, BYTE PTR [EDI]
        CMP     DL, [ESI]
        JNE     @@NotEqualX
        ADD     EDI, 1
        ADD     ESI, 1
        CMP     ECX, EDI
        JA      @@TailLoop
@@EqualX:
        XOR     EAX, EAX
        ADD     EAX, 1
        POP     EBX
        POP     EDI
        POP     ESI
        RET
@@NotEqualX:
        XOR     EAX, EAX
        POP     EBX
        POP     EDI
        POP     ESI
        RET
@@Equal:
        XOR     EAX, EAX
        ADD     EAX, 1
        POP     EDI
        POP     ESI
        RET
@@NotEqual:
        XOR     EAX, EAX
        POP     EDI
        POP     ESI
        RET
end;

end.
