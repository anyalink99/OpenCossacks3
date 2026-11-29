unit GB00414034_P3;

interface

procedure LargeAlignedSSEMove(const Source; var Dest; Count: Integer);

implementation

{ Hand-written FastMove kernel: forward move of 128-byte blocks with aligned SSE
  loads and non-temporal stores; ECX is a negative offset counting up to zero
  from the end of both buffers. }
procedure LargeAlignedSSEMove(const Source; var Dest; Count: Integer);
asm
@@Loop:
        PREFETCHNTA [EAX+ECX+512]       { fetch ahead without polluting the cache }
        PREFETCHNTA [EAX+ECX+576]
        MOVAPS  XMM0, [EAX+ECX]         { first 64 bytes }
        MOVAPS  XMM1, [EAX+ECX+16]
        MOVAPS  XMM2, [EAX+ECX+32]
        MOVAPS  XMM3, [EAX+ECX+48]
        MOVNTPS [EDX+ECX], XMM0
        MOVNTPS [EDX+ECX+16], XMM1
        MOVNTPS [EDX+ECX+32], XMM2
        MOVNTPS [EDX+ECX+48], XMM3
        MOVAPS  XMM4, [EAX+ECX+64]      { second 64 bytes }
        MOVAPS  XMM5, [EAX+ECX+80]
        MOVAPS  XMM6, [EAX+ECX+96]
        MOVAPS  XMM7, [EAX+ECX+112]
        MOVNTPS [EDX+ECX+64], XMM4
        MOVNTPS [EDX+ECX+80], XMM5
        MOVNTPS [EDX+ECX+96], XMM6
        MOVNTPS [EDX+ECX+112], XMM7
        ADD     ECX, 128
        JS      @@Loop
        SFENCE                          { order the non-temporal stores }
end;

end.
