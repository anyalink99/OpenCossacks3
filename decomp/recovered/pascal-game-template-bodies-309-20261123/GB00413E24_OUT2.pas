unit GB00413E24_OUT2;

interface

procedure dep_00413DD4(const Source; var Dest; Count: Integer);
procedure dep_00413AB4(const Source; var Dest; Count: Integer);
procedure Forwards_MMX(const Source; var Dest; Count: Integer);

implementation

{ FastMove forward move of 8..63 bytes through the x87 stack (Forwards_IA32). }
procedure dep_00413DD4(const Source; var Dest; Count: Integer);
begin
end;

{ FastMove small forward move (up to 36 bytes, jump table on Count). }
procedure dep_00413AB4(const Source; var Dest; Count: Integer);
begin
end;

{ Hand-written FastMove kernel (MMX): move Count bytes forwards, Dest below
  Source.  Under 64 bytes the IA32 kernel is used.  Up to 2 KB: 32-byte MMX
  blocks to a qword aligned Dest, the first qword stored last, and the last
  0..32 bytes by the small move.  2 KB and more: Dest is first 16-byte
  aligned, 64-byte MMX blocks follow, and REP MOVSD / MOVSB finish. }
procedure Forwards_MMX(const Source; var Dest; Count: Integer);
asm
        CMP     ECX, 64
        JL      dep_00413DD4            { small: IA32 kernel }
        CMP     ECX, 2048
        JGE     @@Large
        PUSH    EBX
        MOV     EBX, EDX                { Dest for the first qword }
        MOVQ    MM0, [EAX]              { first 8 source bytes }
        ADD     EAX, ECX
        ADD     ECX, EDX
        AND     EDX, -8                 { align the writes }
        ADD     EDX, 40
        SUB     ECX, EDX
        ADD     EDX, ECX
        NEG     ECX
        NOP
@@Loop32:                               { 32 bytes per pass }
        MOVQ    MM1, [EAX+ECX-32]
        MOVQ    MM2, [EAX+ECX-24]
        MOVQ    MM3, [EAX+ECX-16]
        MOVQ    MM4, [EAX+ECX-8]
        MOVQ    [EDX+ECX-32], MM1
        MOVQ    [EDX+ECX-24], MM2
        MOVQ    [EDX+ECX-16], MM3
        MOVQ    [EDX+ECX-8], MM4
        ADD     ECX, 32
        JLE     @@Loop32
        MOVQ    [EBX], MM0              { first 8 bytes }
        EMMS
        POP     EBX
        NEG     ECX
        ADD     ECX, 32
        JMP     dep_00413AB4            { the remaining bytes }
        NOP
        NOP
@@Large:
        PUSH    EBX
        MOV     EBX, ECX
        TEST    EDX, 15
        JZ      @@Aligned
        LEA     ECX, [EDX+15]           { move up to a 16-byte boundary }
        AND     ECX, -16
        SUB     ECX, EDX
        ADD     EAX, ECX
        ADD     EDX, ECX
        SUB     EBX, ECX
        CALL    dep_00413AB4
@@Aligned:
        MOV     ECX, EBX
        AND     ECX, -16
        SUB     EBX, ECX                { 0..15 bytes left after the blocks }
        PUSH    ESI
        PUSH    EDI
        MOV     ESI, EAX
        MOV     EDI, EDX
        MOV     EAX, ECX
        AND     EAX, -64
        AND     ECX, 63
        ADD     ESI, EAX
        ADD     EDI, EAX
        NEG     EAX
@@Loop64:                               { 64 bytes per pass }
        MOVQ    MM0, [ESI+EAX]
        MOVQ    MM1, [ESI+EAX+8]
        MOVQ    MM2, [ESI+EAX+16]
        MOVQ    MM3, [ESI+EAX+24]
        MOVQ    MM4, [ESI+EAX+32]
        MOVQ    MM5, [ESI+EAX+40]
        MOVQ    MM6, [ESI+EAX+48]
        MOVQ    MM7, [ESI+EAX+56]
        MOVQ    [EDI+EAX], MM0
        MOVQ    [EDI+EAX+8], MM1
        MOVQ    [EDI+EAX+16], MM2
        MOVQ    [EDI+EAX+24], MM3
        MOVQ    [EDI+EAX+32], MM4
        MOVQ    [EDI+EAX+40], MM5
        MOVQ    [EDI+EAX+48], MM6
        MOVQ    [EDI+EAX+56], MM7
        ADD     EAX, 64
        JNZ     @@Loop64
        EMMS
        ADD     ECX, EBX                { the rest: dwords, then bytes }
        SHR     ECX, 2
        REP     MOVSD
        MOV     ECX, EBX
        AND     ECX, 3
        REP     MOVSB
        POP     EDI
        POP     ESI
        POP     EBX
end;

end.
