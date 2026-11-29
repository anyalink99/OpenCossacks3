unit GB00414308_P3;

interface

procedure LargeAlignedSSE2Move(const Source; var Dest; Count: Integer);

implementation

{ Hand-written FastMove kernel: forward move of 128-byte blocks with aligned SSE2 loads, non-temporal stores.
  EAX/EDX point at the ends of the source/destination blocks and ECX is a
  negative multiple of 128 counting up to zero. }
procedure LargeAlignedSSE2Move(const Source; var Dest; Count: Integer);
asm
@@Loop:
        PREFETCHNTA [EAX+ECX+512]       { fetch ahead without polluting the cache }
        PREFETCHNTA [EAX+ECX+576]
        MOVDQA  XMM0, [EAX+ECX]         { first 64 bytes }
        MOVDQA  XMM1, [EAX+ECX+16]
        MOVDQA  XMM2, [EAX+ECX+32]
        MOVDQA  XMM3, [EAX+ECX+48]
        MOVNTDQ [EDX+ECX], XMM0
        MOVNTDQ [EDX+ECX+16], XMM1
        MOVNTDQ [EDX+ECX+32], XMM2
        MOVNTDQ [EDX+ECX+48], XMM3
        MOVDQA  XMM4, [EAX+ECX+64]      { second 64 bytes }
        MOVDQA  XMM5, [EAX+ECX+80]
        MOVDQA  XMM6, [EAX+ECX+96]
        MOVDQA  XMM7, [EAX+ECX+112]
        MOVNTDQ [EDX+ECX+64], XMM4
        MOVNTDQ [EDX+ECX+80], XMM5
        MOVNTDQ [EDX+ECX+96], XMM6
        MOVNTDQ [EDX+ECX+112], XMM7
        ADD     ECX, 128
        JS      @@Loop
        SFENCE                          { order the non-temporal stores }
end;

end.
