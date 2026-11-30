unit GB004160BC_FC;

{ FastCode CompareMem (Fastcode project), SSE2 version: hand-written assembler.
  Blocks below 32 bytes byte by byte; longer blocks: the first 16 bytes by dwords,
  then 16 bytes at a time with MOVDQU/PCMPEQB/PMOVMSKB, the tail by bytes. }

interface

function CompareMem_SSE2(P1, P2: Pointer; Length: Integer): Boolean;

implementation

function CompareMem_SSE2(P1, P2: Pointer; Length: Integer): Boolean;
const
  SSESIZE = 32;                         { from here: 16-byte SSE2 compares }
asm
        PUSH    EBX
        PUSH    ESI
        PUSH    EDI
        TEST    ECX, ECX
        JLE     @@Equal                 { Length <= 0: equal }
        MOV     EDI, EAX
        MOV     ESI, EDX
        LEA     EAX, [ECX+EDI]          { EAX = end of P1 }
        CMP     ECX, SSESIZE
        JGE     @@Large
@@ByteLoop:
        MOVZX   EDX, BYTE PTR [EDI]
        CMP     DL, [ESI]
        JNE     @@NotEqual
        ADD     EDI, 1
        ADD     ESI, 1
        CMP     EAX, EDI
        JA      @@ByteLoop
        XOR     EAX, EAX
        ADD     EAX, 1
        POP     EDI
        POP     ESI
        POP     EBX
        RET
@@Large:
        MOV     EDX, EDI
        AND     EDX, 15
        MOV     EAX, 16
        SUB     EAX, EDX                { bytes up to the next 16-byte boundary of P1 }
        MOV     EBX, EDI
        MOV     EDX, [EDI]              { compare the first 16 bytes by dwords }
        CMP     EDX, [ESI]
        JNE     @@NotEqual
        MOV     EDX, [EDI+4]
        CMP     EDX, [ESI+4]
        JNE     @@NotEqual
        MOV     EDX, [EDI+8]
        CMP     EDX, [ESI+8]
        JNE     @@NotEqual
        MOV     EDX, [EDI+12]
        CMP     EDX, [ESI+12]
        JNE     @@NotEqual
        ADD     EDI, EAX                { P1 16-byte aligned from here }
        ADD     ESI, EAX
        ADD     ECX, EBX                { ECX = end of P1 }
        SUB     ECX, 16
@@SSELoop:                              { 16 bytes per pass }
        MOVDQU  XMM0, [ESI]
        PCMPEQB XMM0, [EDI]
        PMOVMSKB EBX, XMM0
        CMP     BX, $FFFF               { all 16 bytes equal? }
        JNE     @@NotEqual
        ADD     EDI, 16
        ADD     ESI, 16
        CMP     EDI, ECX
        JLE     @@SSELoop
        ADD     ECX, 16
        CMP     EDI, ECX
        JGE     @@Equal
@@TailLoop:                             { the last 1..15 bytes }
        MOVZX   EDX, BYTE PTR [EDI]
        CMP     DL, [ESI]
        JNE     @@NotEqual
        ADD     EDI, 1
        ADD     ESI, 1
        CMP     ECX, EDI
        JA      @@TailLoop
@@Equal:
        XOR     EAX, EAX
        ADD     EAX, 1
        POP     EDI
        POP     ESI
        POP     EBX
        RET
@@NotEqual:
        XOR     EAX, EAX
        POP     EDI
        POP     ESI
        POP     EBX
        RET
end;

end.
