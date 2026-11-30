unit GB00413F2C_G1;

interface

procedure dep_00413E00(const Source; var Dest; Count: Integer); { Backwards_IA32 }
procedure dep_00413C48(const Source; var Dest; Count: Integer); { SmallBackwardMove }
procedure Backwards_MMX(const Source; var Dest; Count: Integer);

implementation

procedure dep_00413E00(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00413C48(const Source; var Dest; Count: Integer);
begin
end;

{ Hand-written FastMove kernel: backward move (Dest > Source) of Count bytes in
  32-byte MMX blocks with qword-aligned writes; the remainder (< 32 bytes) goes
  to the small-move jump table. }
procedure Backwards_MMX(const Source; var Dest; Count: Integer);
asm
        CMP     ECX, 64                 { short moves: x87 kernel }
        JL      dep_00413E00
        PUSH    EBX
        MOVQ    MM0, [EAX+ECX-8]        { last 8 source bytes }
        LEA     EBX, [EDX+ECX]
        AND     EBX, 7                  { misalignment of the destination end }
        SUB     ECX, EBX
        ADD     EBX, ECX                { EBX = original Count }
        SUB     ECX, 32
@@Loop:                                 { 32 bytes per pass, from the end down }
        MOVQ    MM1, [EAX+ECX]
        MOVQ    MM2, [EAX+ECX+8]
        MOVQ    MM3, [EAX+ECX+16]
        MOVQ    MM4, [EAX+ECX+24]
        MOVQ    [EDX+ECX+24], MM4
        MOVQ    [EDX+ECX+16], MM3
        MOVQ    [EDX+ECX+8], MM2
        MOVQ    [EDX+ECX], MM1
        SUB     ECX, 32
        JGE     @@Loop
        MOVQ    [EDX+EBX-8], MM0        { last 8 bytes }
        EMMS
        ADD     ECX, 32                 { bytes left at the start }
        POP     EBX
        JMP     dep_00413C48
end;

end.
