unit GB00416528_FC;

{ FastCode CompareText (Fastcode project), IA-32 version with per-byte case folding:
  hand-written assembler. Dwords are compared directly; in a differing dword each
  byte pair is folded to upper case (subtract 'a', a value up to 25 is a lower-case
  letter) and compared in turn, the high bytes as words of AH/CH. }

interface

function CompareText_IA32c(const S1, S2: string): Integer;

implementation

function CompareText_IA32c(const S1, S2: string): Integer;
const
  LowerA     = Ord('a');
  LetterSpan = Ord('z') - Ord('a');
  CaseBit    = Ord('a') - Ord('A');
asm
        TEST    EAX, EAX
        JZ      @@S1Nil
        TEST    EDX, EDX
        JNZ     @@Compare
        MOV     EAX, [EAX-4]            { S2 = '': Length(S1) }
        RET
@@S1Nil:
        TEST    EDX, EDX
        JZ      @@Ret                   { both empty: 0 }
        SUB     EAX, [EDX-4]            { S1 = '': -Length(S2) }
@@Ret:
        RET
@@Compare:
        PUSH    EDI
        PUSH    EBX
        XOR     EDI, EDI
        MOV     EBX, [EAX-4]
        MOV     ECX, EBX
        SUB     EBX, [EDX-4]            { length difference }
        ADC     EDI, -1                 { EDI = -1 if Length(S1) >= Length(S2) }
        PUSH    EBX                     { result if no character differs }
        AND     EBX, EDI
        MOV     EDI, EAX
        SUB     EBX, ECX                { EBX = -Min(Length(S1), Length(S2)) }
        JGE     @@Equal
        SUB     EDI, EBX                { EDI/EDX = end of the compared part }
        SUB     EDX, EBX
@@DwordLoop:                            { four characters per pass }
        MOV     EAX, [EBX+EDI]
        MOV     ECX, [EBX+EDX]
        CMP     EAX, ECX
        JNE     @@Mismatch
@@DwordNext:
        ADD     EBX, 4
        JL      @@DwordLoop
@@Equal:
        POP     EAX                     { the length difference }
        POP     EBX
        POP     EDI
        RET
@@NextDword:                            { re-entry after a dword whose bytes all matched }
        MOV     EAX, [EBX+EDI]
        MOV     ECX, [EBX+EDX]
        CMP     EAX, ECX
        JE      @@DwordNext
@@Mismatch:                             { byte 0 }
        CMP     AL, CL
        JE      @@Byte1
        AND     EAX, $FF
        AND     ECX, $FF
        SUB     EAX, LowerA
        SUB     ECX, LowerA
        CMP     AL, LetterSpan
        JA      @@Upper0A
        SUB     EAX, CaseBit
@@Upper0A:
        CMP     CL, LetterSpan
        JA      @@Upper0B
        SUB     ECX, CaseBit
@@Upper0B:
        SUB     EAX, ECX
        JNZ     @@Exit
        MOV     EAX, [EBX+EDI]
        MOV     ECX, [EBX+EDX]
@@Byte1:                                { byte 1 }
        CMP     AH, CH
        JE      @@Byte2
        AND     EAX, $FF00
        AND     ECX, $FF00
        SUB     EAX, LowerA shl 8
        SUB     ECX, LowerA shl 8
        CMP     AH, LetterSpan
        JA      @@Upper1A
        SUB     EAX, CaseBit shl 8
@@Upper1A:
        CMP     CH, LetterSpan
        JA      @@Upper1B
        SUB     ECX, CaseBit shl 8
@@Upper1B:
        SUB     EAX, ECX
        JNZ     @@Exit
        MOV     EAX, [EBX+EDI]
        MOV     ECX, [EBX+EDX]
@@Byte2:                                { bytes 2 and 3, unless the string ends }
        ADD     EBX, 2
        JGE     @@EqualX
        SHR     EAX, 16
        SHR     ECX, 16
        CMP     AL, CL
        JE      @@Byte3
        AND     EAX, $FF
        AND     ECX, $FF
        SUB     EAX, LowerA
        SUB     ECX, LowerA
        CMP     AL, LetterSpan
        JA      @@Upper2A
        SUB     EAX, CaseBit
@@Upper2A:
        CMP     CL, LetterSpan
        JA      @@Upper2B
        SUB     ECX, CaseBit
@@Upper2B:
        SUB     EAX, ECX
        JNZ     @@Exit
        MOVZX   EAX, WORD PTR [EBX+EDI]
        MOVZX   ECX, WORD PTR [EBX+EDX]
@@Byte3:
        CMP     AH, CH
        JE      @@Next
        AND     EAX, $FF00
        AND     ECX, $FF00
        SUB     EAX, LowerA shl 8
        SUB     ECX, LowerA shl 8
        CMP     AH, LetterSpan
        JA      @@Upper3A
        SUB     EAX, CaseBit shl 8
@@Upper3A:
        CMP     CH, LetterSpan
        JA      @@Upper3B
        SUB     ECX, CaseBit shl 8
@@Upper3B:
        SUB     EAX, ECX
        JNZ     @@Exit
@@Next:
        ADD     EBX, 2
        JL      @@NextDword
@@EqualX:
        POP     EAX                     { the length difference }
        POP     EBX
        POP     EDI
        RET
@@Exit:                                 { EAX = difference of the folded characters }
        POP     ECX
        POP     EBX
        POP     EDI
end;

end.
