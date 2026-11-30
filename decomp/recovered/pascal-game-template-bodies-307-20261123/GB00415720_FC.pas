unit GB00415720_FC;

{ FastCode LowerCase (Fastcode project), MMX version: hand-written
  assembler. Converts 16 characters per pass with MMX byte arithmetic, the remaining
  0..15 characters through a 256-byte lower-case table. }

interface

var
  dep_008F2C6C: Int64;                  { $25 in every byte: 'A'..'Z' -> $66..$7F }
  dep_008F2C74: Int64;                  { $65 in every byte: signed compare bound }
  dep_008F2C7C: Int64;                  { $20 in every byte: case bit }
  dep_008F2B6C: array[Char] of Char;    { lower-case translation table }

procedure dep_00405A4C(var S: string; NewLength: Integer); { System.@LStrSetLength }
function LowerCase_MMX(const S: string): string;

implementation

procedure dep_00405A4C(var S: string; NewLength: Integer);
begin
end;

function LowerCase_MMX(const S: string): string;
asm
        XCHG    EAX, EDX                { EAX = @Result, EDX = S }
        TEST    EDX, EDX
        JZ      dep_00405A4C            { S = '': SetLength(Result, 0) }
        MOV     ECX, EDX
        MOV     EDX, [EDX-4]            { Length(S) }
        PUSH    EBX
        PUSH    EDI
        PUSH    ESI
        MOV     EDI, ECX                { EDI = S }
        MOV     ESI, EDX                { ESI = Length(S) }
        MOV     EBX, EAX                { EBX = @Result }
        CALL    dep_00405A4C            { SetLength(Result, Length(S)) }
        MOV     ECX, ESI
        MOV     EAX, EDI
        SUB     ECX, 16
        MOV     EDX, [EBX]              { EDX = Result }
        JL      @@Small                 { fewer than 16 characters }
        MOVQ    MM4, dep_008F2C6C
        MOVQ    MM5, dep_008F2C74
        MOVQ    MM6, dep_008F2C7C
        ADD     EAX, ECX
        ADD     EDX, ECX
        NEG     ECX
@@MMXLoop:                              { 16 characters per pass }
        MOVQ    MM0, [EAX+ECX]
        MOVQ    MM1, [EAX+ECX+8]
        MOVQ    MM2, MM0
        MOVQ    MM3, MM1
        PADDB   MM2, MM4                { upper-case letters become $66..$7F }
        PADDB   MM3, MM4
        PCMPGTB MM2, MM5                { $FF for upper-case letters }
        PCMPGTB MM3, MM5
        PAND    MM2, MM6                { $20 for upper-case letters }
        PAND    MM3, MM6
        PADDB   MM0, MM2                { set the case bit }
        PADDB   MM1, MM3
        MOVQ    [EDX+ECX], MM0
        MOVQ    [EDX+ECX+8], MM1
        ADD     ECX, 16
        JLE     @@MMXLoop
        EMMS
        NEG     ECX                     { ECX = 16 - characters left }
        SUB     EAX, ECX
        SUB     EDX, ECX
@@Small:
        ADD     ECX, 16                 { characters left }
        LEA     EDI, dep_008F2B6C
        JZ      @@Done
@@CharLoop:                             { the rest through the table, last first }
        SUB     ECX, 1
        MOVZX   ESI, BYTE PTR [EAX+ECX]
        MOVZX   EBX, BYTE PTR [EDI+ESI]
        MOV     [EDX+ECX], BL
        JG      @@CharLoop
@@Done:
        POP     ESI
        POP     EDI
        POP     EBX
end;

end.
