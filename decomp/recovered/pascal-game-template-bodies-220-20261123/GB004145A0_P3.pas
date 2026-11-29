unit GB004145A0_P3;

interface

procedure LargeUnalignedSSE3Move(const Source; var Dest; Count: Integer);

implementation

{ Hand-written FastMove kernel: forward move of 128-byte blocks with unaligned SSE3 loads (LDDQU), non-temporal stores.
  EAX/EDX point at the ends of the source/destination blocks and ECX is a
  negative multiple of 128 counting up to zero. }
procedure LargeUnalignedSSE3Move(const Source; var Dest; Count: Integer);
asm
@@Loop:
        PREFETCHNTA [EAX+ECX+512]       { fetch ahead without polluting the cache }
        PREFETCHNTA [EAX+ECX+576]
        DB      $F2, $0F, $F0, $04, $01      { LDDQU XMM0, [EAX+ECX] } { first 64 bytes }
        DB      $F2, $0F, $F0, $4C, $01, $10 { LDDQU XMM1, [EAX+ECX+16] }
        DB      $F2, $0F, $F0, $54, $01, $20 { LDDQU XMM2, [EAX+ECX+32] }
        DB      $F2, $0F, $F0, $5C, $01, $30 { LDDQU XMM3, [EAX+ECX+48] }
        MOVNTDQ [EDX+ECX], XMM0
        MOVNTDQ [EDX+ECX+16], XMM1
        MOVNTDQ [EDX+ECX+32], XMM2
        MOVNTDQ [EDX+ECX+48], XMM3
        DB      $F2, $0F, $F0, $64, $01, $40 { LDDQU XMM4, [EAX+ECX+64] } { second 64 bytes }
        DB      $F2, $0F, $F0, $6C, $01, $50 { LDDQU XMM5, [EAX+ECX+80] }
        DB      $F2, $0F, $F0, $74, $01, $60 { LDDQU XMM6, [EAX+ECX+96] }
        DB      $F2, $0F, $F0, $7C, $01, $70 { LDDQU XMM7, [EAX+ECX+112] }
        MOVNTDQ [EDX+ECX+64], XMM4
        MOVNTDQ [EDX+ECX+80], XMM5
        MOVNTDQ [EDX+ECX+96], XMM6
        MOVNTDQ [EDX+ECX+112], XMM7
        ADD     ECX, 128
        JS      @@Loop
        SFENCE                          { order the non-temporal stores }
end;

end.
