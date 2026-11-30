unit GB004155AC_OUT2;

interface

function PosEx_Sha_IA32(const SubStr, S: AnsiString; Offset: Integer = 1): Integer;

implementation

{ Hand-written FastCode PosEx kernel (Sha, IA32): position of SubStr in S at
  or after Offset, 0 when not found.  The first character of SubStr is
  searched eight bytes per pass (two at a time, so that the word compare of
  the rest can test both alignments); each hit compares the rest of SubStr
  by words, walking from its end.  Locals on the stack:
  [ESP] -(Length(SubStr) - 1), [ESP+4] result bias, [ESP+8] search limit. }
function PosEx_Sha_IA32(const SubStr, S: AnsiString; Offset: Integer = 1): Integer;
asm
        TEST    EAX, EAX
        JZ      @@Nil
        TEST    EDX, EDX
        JZ      @@Nil
        DEC     ECX
        JL      @@Nil
        PUSH    ESI
        PUSH    EBX
        MOV     ESI, [EDX-4]            { Length(S) }
        MOV     EBX, [EAX-4]            { Length(SubStr) }
        SUB     ESI, ECX
        ADD     EDX, ECX                { start of the search }
        CMP     ESI, EBX
        JL      @@NotFound
        TEST    EBX, EBX
        JLE     @@NotFound
        ADD     ESP, -12
        ADD     EBX, -1
        ADD     ESI, EDX
        ADD     EDX, EBX
        MOV     [ESP+8], ESI            { limit }
        ADD     EAX, EBX                { last character of SubStr }
        SUB     ECX, EDX
        NEG     EBX
        MOV     [ESP+4], ECX            { result bias }
        MOV     [ESP], EBX
        MOVZX   ECX, BYTE PTR [EAX]
@@Pair:
        CMP     CL, [EDX]
        JE      @@Even
@@Odd0:
        CMP     CL, [EDX+1]
        JE      @@Odd
@@Next8:
        ADD     EDX, 8
        CMP     EDX, [ESP+8]
        JAE     @@Tail
@@Loop8:                                { eight characters per pass }
        CMP     CL, [EDX-6]
        JE      @@Even6
        CMP     CL, [EDX-5]
        JE      @@Odd6
        CMP     CL, [EDX-4]
        JE      @@Even4
        CMP     CL, [EDX-3]
        JE      @@Odd4
        CMP     CL, [EDX-2]
        JE      @@Even2
        CMP     CL, [EDX-1]
        JE      @@Odd2
        CMP     CL, [EDX]
        JE      @@Even
        CMP     CL, [EDX+1]
        JE      @@Odd
        ADD     EDX, 8
        CMP     EDX, [ESP+8]
        JB      @@Loop8
@@Tail:
        ADD     EDX, -6
        CMP     EDX, [ESP+8]
        JB      @@Pair
@@NotFound8:
        ADD     ESP, 12
@@NotFound:
        POP     EBX
        POP     ESI
@@Nil:
        XOR     EAX, EAX
        RET
@@Even6:                                { match at an even position }
        ADD     EDX, -2
@@Even4:
        ADD     EDX, -2
@@Even2:
        ADD     EDX, -2
@@Even:
        MOV     ESI, [ESP]
        TEST    ESI, ESI
        JE      @@FoundEven
@@EvenCompare:
        MOVZX   EBX, WORD PTR [ESI+EAX]
        CMP     BX, [ESI+EDX]
        JNE     @@Odd0
        CMP     ESI, -2
        JGE     @@FoundEven
        MOVZX   EBX, WORD PTR [ESI+EAX+2]
        CMP     BX, [ESI+EDX+2]
        JNE     @@Odd0
        ADD     ESI, 4
        JL      @@EvenCompare
@@FoundEven:
        MOV     EAX, [ESP+4]
        ADD     EDX, 1
        ADD     ESP, 12
        ADD     EAX, EDX
        POP     EBX
        POP     ESI
        RET
@@Odd6:                                 { match at an odd position }
        ADD     EDX, -2
@@Odd4:
        ADD     EDX, -2
@@Odd2:
        ADD     EDX, -2
@@Odd:
        MOV     ESI, [ESP]
        TEST    ESI, ESI
        JE      @@FoundOdd
@@OddCompare:
        MOVZX   EBX, WORD PTR [ESI+EAX]
        CMP     BX, [ESI+EDX+1]
        JNE     @@Next8
        CMP     ESI, -2
        JGE     @@FoundOdd
        MOVZX   EBX, WORD PTR [ESI+EAX+2]
        CMP     BX, [ESI+EDX+3]
        JNE     @@Next8
        ADD     ESI, 4
        JL      @@OddCompare
@@FoundOdd:
        MOV     EAX, [ESP+4]
        ADD     EDX, 2
        CMP     EDX, [ESP+8]
        JA      @@NotFound8
        ADD     ESP, 12
        ADD     EAX, EDX
        POP     EBX
        POP     ESI
end;

end.
