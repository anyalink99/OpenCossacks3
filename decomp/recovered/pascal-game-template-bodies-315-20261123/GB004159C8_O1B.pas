unit GB004159C8_O1B;

interface

const
  { paddb/pcmpgtb/pand masks of the MMX kernel: after adding 5 exactly the
    characters 'a'..'z' compare greater than $65; their case bit is $20 }
  dep_008F2CDC: array[0..7] of Byte = ($05, $05, $05, $05, $05, $05, $05, $05);
  dep_008F2CE4: array[0..7] of Byte = ($65, $65, $65, $65, $65, $65, $65, $65);
  dep_008F2CEC: array[0..7] of Byte = ($20, $20, $20, $20, $20, $20, $20, $20);

function UpperCase_JOH_SSE(const S: AnsiString): AnsiString;

implementation

{ FastCode UpperCase (John O'Harrow), SSE version: ASCII 'a'..'z' to
  'A'..'Z', every other character unchanged.  Up to 32 characters are
  converted four at a time with the 32-bit mask trick, longer strings
  sixteen at a time in two MMX registers (PSHUFW copies a register in one
  instruction): the first and the last 16 characters unaligned, the rest
  with the writes aligned to 16 bytes. }
function UpperCase_JOH_SSE(const S: AnsiString): AnsiString;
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
        MOVQ    MM4, dep_008F2CDC       { 8 x $05 }
        MOVQ    MM5, dep_008F2CE4       { 8 x $65 }
        MOVQ    MM6, dep_008F2CEC       { 8 x $20 }
        MOVQ    MM0, [ESI]              { the first 16 characters }
        MOVQ    MM1, [ESI+8]
        PSHUFW  MM2, MM0, $E4
        PSHUFW  MM3, MM1, $E4
        PADDB   MM2, MM4
        PADDB   MM3, MM4
        PCMPGTB MM2, MM5
        PCMPGTB MM3, MM5
        PAND    MM2, MM6
        PAND    MM3, MM6
        PSUBB   MM0, MM2
        PSUBB   MM1, MM3
        MOVQ    [EDI], MM0
        MOVQ    [EDI+8], MM1
        SUB     EBX, 16                 { the last 16 characters }
        MOVQ    MM0, [ESI+EBX]
        MOVQ    MM1, [ESI+EBX+8]
        PSHUFW  MM2, MM0, $E4
        PSHUFW  MM3, MM1, $E4
        PADDB   MM2, MM4
        PADDB   MM3, MM4
        PCMPGTB MM2, MM5
        PCMPGTB MM3, MM5
        PAND    MM2, MM6
        PAND    MM3, MM6
        PSUBB   MM0, MM2
        PSUBB   MM1, MM3
        MOVQ    [EDI+EBX], MM0
        MOVQ    [EDI+EBX+8], MM1
        MOV     ECX, EDI                { align the writes to 16 bytes }
        ADD     ESI, EBX
        ADD     EBX, EDI
        AND     EDI, -16
        SUB     EBX, EDI
        ADD     EDI, EBX
        SUB     EBX, 16
        NEG     EBX
@@LargeLoop:                            { sixteen characters per pass }
        MOVQ    MM0, [ESI+EBX]
        MOVQ    MM1, [ESI+EBX+8]
        PSHUFW  MM2, MM0, $E4
        PSHUFW  MM3, MM1, $E4
        PADDB   MM2, MM4
        PADDB   MM3, MM4
        PCMPGTB MM2, MM5
        PCMPGTB MM3, MM5
        PAND    MM2, MM6
        PAND    MM3, MM6
        PSUBB   MM0, MM2
        PSUBB   MM1, MM3
        MOVQ    [EDI+EBX], MM0
        MOVQ    [EDI+EBX+8], MM1
        ADD     EBX, 16
        JL      @@LargeLoop
        EMMS
        POP     ESI
        POP     EDI
        POP     EBX
end;

end.
