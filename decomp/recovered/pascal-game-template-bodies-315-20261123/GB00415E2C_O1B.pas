unit GB00415E2C_O1B;

interface

function CompareStr_IA32_3(const S1, S2: AnsiString): Integer;

implementation

{ FastCode CompareStr, IA-32 version 3: the first four characters of both
  strings are loaded at once; a difference in the first two characters is
  answered from those registers (BSWAP turns the first four bytes into a
  comparable big-endian number when both strings are longer than two),
  otherwise the common length is compared four bytes per pass. }
function CompareStr_IA32_3(const S1, S2: AnsiString): Integer;
asm
        CMP     EAX, EDX
        JE      @@Same                  { the same string (or both nil) }
        TEST    EAX, EDX
        JZ      @@CheckNil              { S1 or S2 may be nil }
@@Compare:
        MOV     ECX, [EDX]              { the first four characters of S2 }
        CMP     CL, [EAX]
        JE      @@SameFirst
        MOVZX   EAX, BYTE PTR [EAX]     { the first characters differ }
        MOVZX   ECX, CL
        SUB     EAX, ECX
        RET
@@SameFirst:
        PUSH    EBX
        MOV     EBX, [EAX]              { the first four characters of S1 }
        CMP     EBX, ECX
        JE      @@SameFour
        MOV     EAX, [EAX-4]            { Length(S1) }
        MOV     EDX, [EDX-4]            { Length(S2) }
        CMP     CH, BH
        JE      @@SameSecond
        TEST    EAX, EAX                { the second characters differ: }
        JZ      @@Result                { unless a string ends there }
        TEST    EDX, EDX
        JZ      @@Result
        MOVZX   EAX, BH
        MOVZX   EDX, CH
@@Result:
        SUB     EAX, EDX
        POP     EBX
        RET
@@SameSecond:                           { the difference is in characters 3..4 }
        CMP     EAX, 2
        JBE     @@Result                { S1 ends before it }
        CMP     EDX, 2
        JBE     @@Result                { S2 ends before it }
        MOV     EAX, EBX
        BSWAP   EAX
        BSWAP   ECX
        SUB     EAX, ECX
        POP     EBX
        RET
@@Same:
        XOR     EAX, EAX
        RET
@@CheckNil:
        TEST    EAX, EAX
        JZ      @@Nil1                  { S1 = '' }
        TEST    EDX, EDX
        JNZ     @@Compare               { neither is nil after all }
        MOV     EAX, [EAX-4]            { S2 = '': Length(S1) }
        RET
@@Nil1:                                 { S1 = '': -Length(S2) }
        SUB     EAX, [EDX-4]
        RET
@@SameFour:                             { the first four characters are equal }
        MOV     EBX, [EAX-4]
        XOR     ECX, ECX
        SUB     EBX, [EDX-4]            { Length(S1) - Length(S2) }
        PUSH    EBX                     { the result when the common part is equal }
        ADC     ECX, -1
        AND     ECX, EBX                { Min(0, Length(S1) - Length(S2)) }
        SUB     ECX, [EAX-4]            { -Min(Length(S1), Length(S2)) }
        SUB     EAX, ECX                { end of the common part of S1 }
        SUB     EDX, ECX                { end of the common part of S2 }
@@Loop:                                 { four characters per pass }
        ADD     ECX, 4
        JNS     @@Equal
        MOV     EBX, [EAX+ECX]
        XOR     EBX, [EDX+ECX]
        JZ      @@Loop
        BSF     EBX, EBX                { index of the first differing byte }
        SHR     EBX, 3
        ADD     ECX, EBX
        JNS     @@Equal                 { the difference lies past the common part }
        MOVZX   EAX, BYTE PTR [EAX+ECX]
        MOVZX   EDX, BYTE PTR [EDX+ECX]
        SUB     EAX, EDX
        POP     EBX
        POP     EBX
        RET
@@Equal:                                { common part equal: length difference }
        POP     EAX
        POP     EBX
end;

end.
