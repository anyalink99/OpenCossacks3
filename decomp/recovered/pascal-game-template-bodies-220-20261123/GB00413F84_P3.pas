unit GB00413F84_P3;

interface

procedure SmallAlignedSSEMove(const Source; var Dest; Count: Integer);

implementation

{ Hand-written FastMove kernel: forward move of 128-byte blocks with aligned SSE loads and stores.
  EAX/EDX point at the ends of the source/destination blocks and ECX is a
  negative multiple of 128 counting up to zero. }
procedure SmallAlignedSSEMove(const Source; var Dest; Count: Integer);
asm
@@Loop:
        MOVAPS  XMM0, [EAX+ECX]         { first 64 bytes }
        MOVAPS  XMM1, [EAX+ECX+16]
        MOVAPS  XMM2, [EAX+ECX+32]
        MOVAPS  XMM3, [EAX+ECX+48]
        MOVAPS  [EDX+ECX], XMM0
        MOVAPS  [EDX+ECX+16], XMM1
        MOVAPS  [EDX+ECX+32], XMM2
        MOVAPS  [EDX+ECX+48], XMM3
        MOVAPS  XMM4, [EAX+ECX+64]      { second 64 bytes }
        MOVAPS  XMM5, [EAX+ECX+80]
        MOVAPS  XMM6, [EAX+ECX+96]
        MOVAPS  XMM7, [EAX+ECX+112]
        MOVAPS  [EDX+ECX+64], XMM4
        MOVAPS  [EDX+ECX+80], XMM5
        MOVAPS  [EDX+ECX+96], XMM6
        MOVAPS  [EDX+ECX+112], XMM7
        ADD     ECX, 128
        JS      @@Loop
end;

end.
