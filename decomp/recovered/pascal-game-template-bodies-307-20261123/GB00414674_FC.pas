unit GB00414674_FC;

{ FastMove (Fastcode project, John O'Harrow): forward move kernel for SSE3 CPUs.
  Hand-written assembler. Delphi 7's assembler has no SSE3 mnemonics, so LDDQU
  (unaligned 16-byte load) is written as its opcode bytes. }

interface

procedure dep_00413DD4(const Source; var Dest; Count: Integer); { Forwards_IA32 }
procedure dep_00413AB4(const Source; var Dest; Count: Integer); { SmallForwardMove }
procedure dep_0041461C(const Source; var Dest; Count: Integer); { LargeSSE3Move }
procedure Forwards_SSE3(const Source; var Dest; Count: Integer);

implementation

procedure dep_00413DD4(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00413AB4(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_0041461C(const Source; var Dest; Count: Integer);
begin
end;

{ Move ECX bytes from EAX to EDX forwards (Dest < Source) in 32-byte blocks:
  unaligned LDDQU loads, 16-byte aligned MOVDQA stores. Moves of up to 64 bytes
  go to the x87 kernel, moves of 2 KB or more to the 128-byte LargeSSE3Move
  kernel; the remainder below 32 bytes goes to the small-move jump table. }
procedure Forwards_SSE3(const Source; var Dest; Count: Integer);
const
  TINYSIZE  = 64;
  LARGESIZE = 2048;
asm
        CMP     ECX, TINYSIZE           { short moves: x87 kernel }
        JLE     dep_00413DD4
        PUSH    EBX
        CMP     ECX, LARGESIZE
        JGE     @@FwdLargeMove
        DB      $F2, $0F, $F0, $00      { LDDQU XMM0, [EAX]: first 16 bytes }
        MOV     EBX, EDX
        ADD     EAX, ECX                { align the writes }
        ADD     ECX, EDX
        AND     EDX, -16
        ADD     EDX, 48
        SUB     ECX, EDX
        ADD     EDX, ECX
        NEG     ECX
@@FwdLoop:                              { 32 bytes per pass }
        DB      $F2, $0F, $F0, $4C, $01, $E0 { LDDQU XMM1, [EAX+ECX-32] }
        DB      $F2, $0F, $F0, $54, $01, $F0 { LDDQU XMM2, [EAX+ECX-16] }
        MOVDQA  [EDX+ECX-32], XMM1
        MOVDQA  [EDX+ECX-16], XMM2
        ADD     ECX, 32
        JLE     @@FwdLoop
        MOVDQU  [EBX], XMM0             { store the first 16 bytes last }
        NEG     ECX
        ADD     ECX, 32                 { bytes left (below 32) }
        POP     EBX
        JMP     dep_00413AB4
@@FwdLargeMove:
        MOV     EBX, ECX
        TEST    EDX, 15                 { destination already 16-byte aligned? }
        JZ      @@FwdAligned
        LEA     ECX, [EDX+15]           { move the bytes up to the next 16-byte boundary }
        AND     ECX, -16
        SUB     ECX, EDX
        ADD     EAX, ECX
        ADD     EDX, ECX
        SUB     EBX, ECX
        CALL    dep_00413AB4
        MOV     ECX, EBX
@@FwdAligned:
        AND     ECX, -16                { whole 16-byte chunks: large kernel }
        SUB     EBX, ECX
        PUSH    EDX
        PUSH    EAX
        PUSH    ECX
        CALL    dep_0041461C
        POP     ECX
        POP     EAX
        POP     EDX
        ADD     ECX, EBX
        ADD     EAX, ECX
        ADD     EDX, ECX
        MOV     ECX, EBX                { the tail below 16 bytes }
        POP     EBX
        JMP     dep_00413AB4
end;

end.
