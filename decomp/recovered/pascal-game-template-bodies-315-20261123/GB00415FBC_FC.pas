unit GB00415FBC_FC;

{ FastCode CompareMem (Fastcode project), SSE3 version: hand-written assembler.
  Short blocks byte by byte, medium blocks by dwords, blocks of 256 bytes or more
  16 bytes at a time with LDDQU/PCMPEQB/PMOVMSKB (LDDQU as opcode bytes: the Delphi 7
  assembler has no SSE3 mnemonics). }

interface

function CompareMem_SSE3(P1, P2: Pointer; Length: Integer): Boolean;

implementation

function CompareMem_SSE3(P1, P2: Pointer; Length: Integer): Boolean;
const
  DWORDSIZE = 4;                        { below: byte compares }
  SSESIZE   = 256;                      { from here: 16-byte SSE compares }
asm
        PUSH    ESI
        PUSH    EDI
        TEST    ECX, ECX
        JLE     @@Equal                 { Length <= 0: equal }
        CMP     ECX, DWORDSIZE
        JGE     @@Dwords
        MOV     ESI, EDX                { 1..3 bytes }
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
@@Dwords:
        CMP     ECX, SSESIZE
        JGE     @@Large
        SUB     ECX, DWORDSIZE          { ECX = offset of the last dword }
        XOR     ESI, ESI
@@DwordLoop:
        MOV     EDI, [EAX+ESI]
        CMP     EDI, [EDX+ESI]
        JNE     @@NotEqual
        ADD     ESI, 4
        CMP     ESI, ECX
        JB      @@DwordLoop
        MOV     EDI, [EAX+ECX]          { the last dword (may overlap) }
        CMP     EDI, [EDX+ECX]
        JNE     @@NotEqual
@@Equal:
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
        DB      $F2, $0F, $F0, $06      { LDDQU XMM0, [ESI] }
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
@@NotEqual:
        XOR     EAX, EAX
        POP     EDI
        POP     ESI
        RET
end;

end.
