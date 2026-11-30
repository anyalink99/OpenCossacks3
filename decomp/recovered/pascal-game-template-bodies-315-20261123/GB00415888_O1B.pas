unit GB00415888_O1B;

interface

const
  { paddb/pcmpgtb/pand masks of the SSE2 kernel: after adding 5 exactly the
    characters 'a'..'z' compare greater than $65; their case bit is $20 }
  dep_008F2CAC: array[0..15] of Byte =
    ($05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05);
  dep_008F2CBC: array[0..15] of Byte =
    ($65, $65, $65, $65, $65, $65, $65, $65, $65, $65, $65, $65, $65, $65, $65, $65);
  dep_008F2CCC: array[0..15] of Byte =
    ($20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20);

function UpperCase_JOH_SSE2(const S: AnsiString): AnsiString;

implementation

{ FastCode UpperCase (John O'Harrow), SSE2 version: ASCII 'a'..'z' to
  'A'..'Z', every other character unchanged.  Up to 32 characters are
  converted four at a time with the 32-bit mask trick (bit 7 of each byte
  set for 'a'..'z' after the masked additions, shifted down to the case
  bit), longer strings sixteen at a time with SSE2: the first and the last
  16 characters unaligned, the rest with 16-byte aligned stores. }
function UpperCase_JOH_SSE2(const S: AnsiString): AnsiString;
asm
        PUSH    EBX
        PUSH    EDI
        PUSH    ESI
        TEST    EAX, EAX                { S = nil? }
        MOV     ESI, EAX                { @S[1] }
        MOV     EDI, EDX                { @Result }
        MOV     EAX, EDX
        JZ      @@Null
        MOV     EDX, [ESI-4]            { Length(S) }
        TEST    EDX, EDX
        JZ      @@Null
        MOV     EBX, EDX
        CALL    System.@LStrSetLength   { SetLength(Result, Length(S)) }
        MOV     EDI, [EDI]              { @Result[1] }
        CMP     EBX, 32
        JG      @@Large
@@Small:                                { the last four characters first }
        MOV     EAX, [ESI+EBX-4]
        MOV     ECX, $7F7F7F7F
        MOV     EDX, EAX
        NOT     EDX
        AND     ECX, EAX
        AND     EDX, $80808080
        ADD     ECX, $05050505
        AND     ECX, $7F7F7F7F
        ADD     ECX, $1A1A1A1A
        AND     ECX, EDX
        SHR     ECX, 2                  { $20 in each byte that holds 'a'..'z' }
        XOR     EAX, ECX
        MOV     [EDI+EBX-4], EAX
        SUB     EBX, 1
        AND     EBX, -4                 { whole dwords before them }
        JZ      @@Done
        ADD     ESI, EBX
        ADD     EDI, EBX
        NEG     EBX
@@SmallLoop:                            { four characters per pass }
        MOV     EAX, [ESI+EBX]
        MOV     ECX, $7F7F7F7F
        MOV     EDX, EAX
        NOT     EDX
        AND     ECX, EAX
        AND     EDX, $80808080
        ADD     ECX, $05050505
        AND     ECX, $7F7F7F7F
        ADD     ECX, $1A1A1A1A
        AND     ECX, EDX
        SHR     ECX, 2
        XOR     EAX, ECX
        MOV     [EDI+EBX], EAX
        ADD     EBX, 4
        JNZ     @@SmallLoop
@@Done:
        POP     ESI
        POP     EDI
        POP     EBX
        RET
@@Null:                                 { empty S: Result := '' }
        POP     ESI
        POP     EDI
        POP     EBX
        JMP     System.@LStrClr
@@Large:
        MOVDQU  XMM2, dep_008F2CAC      { 16 x $05 }
        MOVDQU  XMM3, dep_008F2CBC      { 16 x $65 }
        MOVDQU  XMM4, dep_008F2CCC      { 16 x $20 }
        MOVDQU  XMM0, [ESI]             { the first 16 characters }
        MOVDQU  XMM1, XMM0
        PADDB   XMM1, XMM2
        PCMPGTB XMM1, XMM3
        PAND    XMM1, XMM4
        PSUBB   XMM0, XMM1
        MOVDQU  [EDI], XMM0
        SUB     EBX, 16                 { the last 16 characters }
        MOVDQU  XMM0, [ESI+EBX]
        MOVDQU  XMM1, XMM0
        PADDB   XMM1, XMM2
        PCMPGTB XMM1, XMM3
        PAND    XMM1, XMM4
        PSUBB   XMM0, XMM1
        MOVDQU  [EDI+EBX], XMM0
        MOV     ECX, EDI                { align the writes to 16 bytes }
        ADD     ESI, EBX
        ADD     EBX, EDI
        AND     EDI, -16
        SUB     EBX, EDI
        ADD     EDI, EBX
        SUB     EBX, 16
        NEG     EBX
@@LargeLoop:                            { sixteen characters per pass }
        MOVDQU  XMM0, [ESI+EBX]
        MOVDQA  XMM1, XMM0
        PADDB   XMM1, XMM2
        PCMPGTB XMM1, XMM3
        PAND    XMM1, XMM4
        PSUBB   XMM0, XMM1
        MOVDQA  [EDI+EBX], XMM0
        ADD     EBX, 16
        JL      @@LargeLoop
        POP     ESI
        POP     EDI
        POP     EBX
end;

end.
