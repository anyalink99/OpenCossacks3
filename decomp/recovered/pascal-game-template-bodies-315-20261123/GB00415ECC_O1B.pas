unit GB00415ECC_O1B;

interface

function CompareStr_IA32_4(const S1, S2: AnsiString): Integer;

implementation

{ FastCode CompareStr, IA-32 version 4: as version 3 for the first four
  characters; the rest of the common length is compared four bytes per
  pass, and the first differing word of a mismatching dword is turned into
  a big-endian number in AX/DX to give the sign. }
function CompareStr_IA32_4(const S1, S2: AnsiString): Integer;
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
        PUSH    EDI
        MOV     EDI, [EAX-4]
        PUSH    ESI
        XOR     ESI, ESI
        MOV     ECX, EDI
        SUB     EDI, [EDX-4]            { Length(S1) - Length(S2): the result when equal }
        ADC     ESI, -1
        AND     ESI, EDI                { Min(0, Length(S1) - Length(S2)) }
        SUB     ESI, ECX                { -Min(Length(S1), Length(S2)) }
        SUB     EAX, ESI                { end of the common part of S1 }
        SUB     EDX, ESI                { end of the common part of S2 }
@@Loop:                                 { four characters per pass }
        ADD     ESI, 4
        JNS     @@Equal
        MOV     EBX, [EAX+ESI]
        MOV     ECX, [EDX+ESI]
        CMP     EBX, ECX
        JE      @@Loop
        CMP     BX, CX
        JE      @@HighWord
@@LowWord:                              { compare the first differing word big-endian }
        MOVZX   EAX, BH
        MOV     AH, BL
        MOVZX   EDX, CH
        MOV     DH, CL
        SUB     EAX, EDX
        POP     ESI
        POP     EDI
        POP     EBX
        RET
@@HighWord:                             { the low words are equal: the high words }
        SHR     EBX, 16
        SHR     ECX, 16
        CMP     ESI, -3
        JLE     @@LowWord               { both lie inside the common part }
@@Equal:                                { common part equal: length difference }
        MOV     EAX, EDI
        POP     ESI
        POP     EDI
        POP     EBX
end;

end.
