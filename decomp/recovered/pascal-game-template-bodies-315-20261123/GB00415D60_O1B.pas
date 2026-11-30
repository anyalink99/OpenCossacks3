unit GB00415D60_O1B;

interface

function CompareStr_IA32_1(const S1, S2: AnsiString): Integer;

implementation

{ FastCode CompareStr, IA-32 version: < 0, 0 or > 0 as S1 sorts before,
  equal to or after S2 (case-sensitive, by byte value).  The first
  characters are compared directly; when they match, the common length is
  compared four bytes per pass from its end backwards (ECX counts up to 0),
  the first differing byte decides, else the length difference. }
function CompareStr_IA32_1(const S1, S2: AnsiString): Integer;
asm
        CMP     EAX, EDX
        JE      @@Same                  { the same string (or both nil) }
        TEST    EAX, EDX
        JZ      @@CheckNil              { S1 or S2 may be nil }
@@Compare:
        MOVZX   ECX, BYTE PTR [EDX]
        CMP     CL, [EAX]
        JE      @@SameFirst
        MOVZX   EAX, BYTE PTR [EAX]     { the first characters differ }
        SUB     EAX, ECX
        RET
@@SameFirst:
        PUSH    EBX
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
        MOV     EBX, [EAX+ECX]
        XOR     EBX, [EDX+ECX]
        JNZ     @@Mismatch
        ADD     ECX, 4
        JS      @@Loop
@@Equal:                                { common part equal: length difference }
        POP     EAX
        POP     EBX
        RET
@@Mismatch:                             { index of the first differing byte }
        BSF     EBX, EBX
        SHR     EBX, 3
        ADD     ECX, EBX
        JNS     @@Equal                 { the difference lies past the common part }
        MOVZX   EAX, BYTE PTR [EAX+ECX]
        MOVZX   EDX, BYTE PTR [EDX+ECX]
        SUB     EAX, EDX
        POP     EBX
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
end;

end.
