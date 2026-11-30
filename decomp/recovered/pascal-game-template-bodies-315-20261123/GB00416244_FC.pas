unit GB00416244_FC;

{ FastCode CompareMem (Fastcode project), IA-32 version: hand-written assembler.
  Compares the first dword and the last 8 bytes, then the dword-aligned middle two
  dwords per pass; blocks below 8 bytes byte by byte. }

interface

function CompareMem_IA32(P1, P2: Pointer; Length: Integer): Boolean;

implementation

function CompareMem_IA32(P1, P2: Pointer; Length: Integer): Boolean;
asm
        PUSH    EBX
        SUB     ECX, 8
        JL      @@Small                 { fewer than 8 bytes }
        MOV     EBX, [EAX]              { first dword }
        CMP     EBX, [EDX]
        JNE     @@NotEqual
        LEA     EBX, [EAX+ECX]          { EBX/EDX = start of the last 8 bytes }
        ADD     EDX, ECX
        MOV     EAX, [EBX]              { last 8 bytes }
        CMP     EAX, [EDX]
        JNE     @@NotEqual
        MOV     EAX, [EBX+4]
        CMP     EAX, [EDX+4]
        JNE     @@NotEqual
        SUB     ECX, 4
        JLE     @@Equal                 { 12 bytes or less: done }
        NEG     ECX                     { ECX = dword-aligned negative offset from EBX }
        ADD     ECX, EBX
        AND     ECX, -4
        SUB     ECX, EBX
@@Loop:                                 { 8 bytes per pass up to the last 8 }
        MOV     EAX, [EBX+ECX]
        CMP     EAX, [EDX+ECX]
        JNE     @@NotEqual
        MOV     EAX, [EBX+ECX+4]
        CMP     EAX, [EDX+ECX+4]
        JNE     @@NotEqual
        ADD     ECX, 8
        JL      @@Loop
@@Equal:
        MOV     EAX, 1
        POP     EBX
        RET
@@Small:
        ADD     ECX, 8
        JLE     @@Equal                 { Length <= 0: equal }
@@ByteLoop:
        MOV     BL, [EAX]
        CMP     BL, [EDX]
        JNE     @@NotEqual
        INC     EAX
        INC     EDX
        DEC     ECX
        JNZ     @@ByteLoop
        JMP     @@Equal
@@NotEqual:
        XOR     EAX, EAX
        POP     EBX
end;

end.
