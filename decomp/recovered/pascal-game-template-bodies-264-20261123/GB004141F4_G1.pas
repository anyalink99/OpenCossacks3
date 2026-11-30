unit GB004141F4_G1;

interface

procedure dep_00413E00(const Source; var Dest; Count: Integer); { FastMove Backwards_IA32 }
procedure dep_00413C48(const Source; var Dest; Count: Integer); { FastMove SmallBackwardMove }
procedure Backwards_SSE(const Source; var Dest; Count: Integer);

implementation

procedure dep_00413E00(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00413C48(const Source; var Dest; Count: Integer);
begin
end;

{ Hand-written FastMove kernel: move ECX bytes from EAX to EDX backwards
  (Dest > Source) in 32-byte blocks with unaligned SSE loads and 16-byte
  aligned stores; moves of up to 64 bytes go to the x87 kernel, the
  remainder below 32 bytes to the small-move jump table. }
procedure Backwards_SSE(const Source; var Dest; Count: Integer);
const
  SMALLSIZE = 64;
asm
        CMP     ECX, SMALLSIZE          { short moves: x87 kernel }
        JLE     dep_00413E00
        PUSH    EBX
        MOVUPS  XMM0, [EAX+ECX-16]      { last 16 source bytes }
        LEA     EBX, [EDX+ECX]          { align the writes }
        AND     EBX, 15
        SUB     ECX, EBX
        ADD     EBX, ECX                { EBX = original Count }
        SUB     ECX, 32
@@BackwardLoop:                         { 32 bytes per pass, from the end down }
        MOVUPS  XMM1, [EAX+ECX]
        MOVUPS  XMM2, [EAX+ECX+16]
        MOVAPS  [EDX+ECX], XMM1
        MOVAPS  [EDX+ECX+16], XMM2
        SUB     ECX, 32
        JGE     @@BackwardLoop
        MOVUPS  [EDX+EBX-16], XMM0      { last 16 bytes }
        ADD     ECX, 32                 { bytes left at the start }
        POP     EBX
        JMP     dep_00413C48
end;

end.
