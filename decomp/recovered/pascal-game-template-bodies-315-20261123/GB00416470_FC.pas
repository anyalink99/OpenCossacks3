unit GB00416470_FC;

{ FastCode CompareText (Fastcode project), IA-32 version (minimum length taken from
  S2's side): hand-written assembler. Compares four characters per pass; a differing
  dword is folded to upper case with a branch-free bit trick and resolved byte by
  byte. }

interface

function CompareText_IA32b(const S1, S2: string): Integer;

implementation

function CompareText_IA32b(const S1, S2: string): Integer;
asm
        CMP     EAX, EDX
        JE      @@Same                  { same string (or both nil) }
        TEST    EAX, EDX                { both non-nil: compare }
        JNZ     @@Compare
        TEST    EAX, EAX
        JZ      @@S1Nil
        TEST    EDX, EDX
        JNZ     @@Compare
        MOV     EAX, [EAX-4]            { S2 = '': Length(S1) }
        RET
@@Same:
        XOR     EAX, EAX
        RET
@@S1Nil:                                { S1 = '': -Length(S2) }
        SUB     EAX, [EDX-4]
        RET
@@Compare:
        PUSH    EBX
        PUSH    EBP
        PUSH    EDI
        PUSH    ESI
        MOV     EBX, [EAX-4]
        SUB     EBX, [EDX-4]            { length difference: result if no character differs }
        PUSH    EBX
        SBB     EBP, EBP
        AND     EBP, EBX
        ADD     EBP, [EDX-4]            { EBP = Min(Length(S1), Length(S2)) }
        ADD     EAX, EBP                { EAX/EDX = end of the compared part }
        ADD     EDX, EBP
        NEG     EBP
@@Loop:                                 { four characters per pass }
        MOV     EBX, [EBP+EAX]
        MOV     ECX, [EBP+EDX]
        CMP     EBX, ECX
        JE      @@Next
        MOV     ESI, EBX                { upper case of EBX }
        OR      EBX, $80808080
        MOV     EDI, EBX
        SUB     EBX, $7B7B7B7B
        XOR     EDI, ESI
        OR      EBX, $80808080
        SUB     EBX, $66666666
        AND     EBX, EDI
        SHR     EBX, 2                  { $20 for 'a'..'z' }
        XOR     EBX, ESI
        MOV     ESI, ECX                { upper case of ECX }
        OR      ECX, $80808080
        MOV     EDI, ECX
        SUB     ECX, $7B7B7B7B
        XOR     EDI, ESI
        OR      ECX, $80808080
        SUB     ECX, $66666666
        AND     ECX, EDI
        SHR     ECX, 2
        XOR     ECX, ESI
        CMP     EBX, ECX
        JNE     @@Differ
@@Next:
        ADD     EBP, 4
        JL      @@Loop
        POP     EAX                     { equal: the length difference }
        JMP     @@Exit
@@Differ:
        POP     EAX
@@ByteLoop:                             { find the differing character }
        CMP     CL, BL
        JNE     @@ByteDiffer
        ADD     EBP, 1
        JZ      @@Exit                  { past the shorter string: length difference }
        SHR     ECX, 8
        SHR     EBX, 8
        JMP     @@ByteLoop
@@ByteDiffer:
        MOVZX   EAX, BL
        AND     ECX, $FF
        SUB     EAX, ECX
@@Exit:
        POP     ESI
        POP     EDI
        POP     EBP
        POP     EBX
end;

end.
