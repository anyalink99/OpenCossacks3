unit GB00414538_P3;

interface

procedure SmallUnalignedSSE3Move(const Source; var Dest; Count: Integer);

implementation

{ Hand-written FastMove kernel: forward move of 128-byte blocks with unaligned SSE3 loads (LDDQU), aligned stores.
  EAX/EDX point at the ends of the source/destination blocks and ECX is a
  negative multiple of 128 counting up to zero. }
procedure SmallUnalignedSSE3Move(const Source; var Dest; Count: Integer);
asm
@@Loop:
        DB      $F2, $0F, $F0, $04, $01      { LDDQU XMM0, [EAX+ECX] } { first 64 bytes }
        DB      $F2, $0F, $F0, $4C, $01, $10 { LDDQU XMM1, [EAX+ECX+16] }
        DB      $F2, $0F, $F0, $54, $01, $20 { LDDQU XMM2, [EAX+ECX+32] }
        DB      $F2, $0F, $F0, $5C, $01, $30 { LDDQU XMM3, [EAX+ECX+48] }
        MOVDQA  [EDX+ECX], XMM0
        MOVDQA  [EDX+ECX+16], XMM1
        MOVDQA  [EDX+ECX+32], XMM2
        MOVDQA  [EDX+ECX+48], XMM3
        DB      $F2, $0F, $F0, $64, $01, $40 { LDDQU XMM4, [EAX+ECX+64] } { second 64 bytes }
        DB      $F2, $0F, $F0, $6C, $01, $50 { LDDQU XMM5, [EAX+ECX+80] }
        DB      $F2, $0F, $F0, $74, $01, $60 { LDDQU XMM6, [EAX+ECX+96] }
        DB      $F2, $0F, $F0, $7C, $01, $70 { LDDQU XMM7, [EAX+ECX+112] }
        MOVDQA  [EDX+ECX+64], XMM4
        MOVDQA  [EDX+ECX+80], XMM5
        MOVDQA  [EDX+ECX+96], XMM6
        MOVDQA  [EDX+ECX+112], XMM7
        ADD     ECX, 128
        JS      @@Loop
end;

end.
