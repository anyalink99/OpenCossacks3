unit GB00414708_FC;

{ FastMove (Fastcode project, John O'Harrow): backward move kernel for SSE3 CPUs.
  Hand-written assembler; LDDQU is written as opcode bytes (no SSE3 mnemonics in
  the Delphi 7 assembler). }

interface

procedure dep_00413E00(const Source; var Dest; Count: Integer); { Backwards_IA32 }
procedure dep_00413C48(const Source; var Dest; Count: Integer); { SmallBackwardMove }
procedure Backwards_SSE3(const Source; var Dest; Count: Integer);

implementation

procedure dep_00413E00(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00413C48(const Source; var Dest; Count: Integer);
begin
end;

{ Move ECX bytes from EAX to EDX backwards (Dest > Source) in 32-byte blocks:
  unaligned LDDQU loads, 16-byte aligned MOVDQA stores; moves of up to 64 bytes go
  to the x87 kernel, the remainder below 32 bytes to the small-move jump table. }
procedure Backwards_SSE3(const Source; var Dest; Count: Integer);
const
  TINYSIZE = 64;
asm
        CMP     ECX, TINYSIZE           { short moves: x87 kernel }
        JLE     dep_00413E00
        PUSH    EBX
        DB      $F2, $0F, $F0, $44, $01, $F0 { LDDQU XMM0, [EAX+ECX-16]: last 16 source bytes }
        LEA     EBX, [EDX+ECX]          { align the writes }
        AND     EBX, 15
        SUB     ECX, EBX
        ADD     EBX, ECX                { EBX = original Count }
        SUB     ECX, 32
        ADD     EDI, 0                  { 3-byte filler: aligns the loop }
@@BwdLoop:                              { 32 bytes per pass, from the end down }
        DB      $F2, $0F, $F0, $0C, $01 { LDDQU XMM1, [EAX+ECX] }
        DB      $F2, $0F, $F0, $54, $01, $10 { LDDQU XMM2, [EAX+ECX+16] }
        MOVDQA  [EDX+ECX], XMM1
        MOVDQA  [EDX+ECX+16], XMM2
        SUB     ECX, 32
        JGE     @@BwdLoop
        MOVDQU  [EDX+EBX-16], XMM0      { last 16 bytes }
        ADD     ECX, 32                 { bytes left at the start }
        POP     EBX
        JMP     dep_00413C48
end;

end.
