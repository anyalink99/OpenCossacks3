unit GB00414164_O1;

interface

procedure dep_00413DD4(const Source; var Dest; Count: Integer); { FastMove Forwards_IA32 }
procedure dep_00413AB4(const Source; var Dest; Count: Integer); { FastMove SmallForwardMove }
procedure dep_0041410C(const Source; var Dest; Count: Integer); { FastMove LargeSSEMove }
procedure Forwards_SSE(const Source; var Dest; Count: Integer);

implementation

procedure dep_00413DD4(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00413AB4(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_0041410C(const Source; var Dest; Count: Integer);
begin
end;

{ Hand-written FastMove kernel: move ECX bytes from EAX to EDX forwards
  (Dest < Source) in 32-byte blocks with unaligned SSE loads and 16-byte aligned stores;
  moves of up to 64 bytes go to the IA-32 kernel, moves of 2 KB or more to the
  large 128-byte kernel, the remainder below 32 bytes to the small-move table. }
procedure Forwards_SSE(const Source; var Dest; Count: Integer);
const
  TINYSIZE = 64;
  LARGESIZE = 2048;
asm
        CMP     ECX, TINYSIZE           { short moves: IA-32 kernel }
        JLE     dep_00413DD4
        PUSH    EBX
        CMP     ECX, LARGESIZE
        JGE     @@FwdLargeMove
        MOVUPS  XMM0, [EAX]            { first 16 bytes }
        MOV     EBX, EDX
        ADD     EAX, ECX                { align the writes }
        ADD     ECX, EDX
        AND     EDX, -16
        ADD     EDX, 48
        SUB     ECX, EDX
        ADD     EDX, ECX
        NEG     ECX
        NOP                             { align the loop }
@@FwdLoop:                             { 32 bytes per pass }
        MOVUPS  XMM1, [EAX+ECX-32]
        MOVUPS  XMM2, [EAX+ECX-16]
        MOVAPS  [EDX+ECX-32], XMM1
        MOVAPS  [EDX+ECX-16], XMM2
        ADD     ECX, 32
        JLE     @@FwdLoop
        MOVUPS  [EBX], XMM0            { store the first 16 bytes last }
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
        CALL    dep_0041410C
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
