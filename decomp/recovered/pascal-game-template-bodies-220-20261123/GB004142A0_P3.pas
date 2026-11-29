unit GB004142A0_P3;

interface

procedure SmallUnalignedSSE2Move(const Source; var Dest; Count: Integer);

implementation

{ Hand-written FastMove kernel: forward move of 128-byte blocks with unaligned SSE2 loads, aligned stores.
  EAX/EDX point at the ends of the source/destination blocks and ECX is a
  negative multiple of 128 counting up to zero. }
procedure SmallUnalignedSSE2Move(const Source; var Dest; Count: Integer);
asm
@@Loop:
        MOVDQU  XMM0, [EAX+ECX]         { first 64 bytes }
        MOVDQU  XMM1, [EAX+ECX+16]
        MOVDQU  XMM2, [EAX+ECX+32]
        MOVDQU  XMM3, [EAX+ECX+48]
        MOVDQA  [EDX+ECX], XMM0
        MOVDQA  [EDX+ECX+16], XMM1
        MOVDQA  [EDX+ECX+32], XMM2
        MOVDQA  [EDX+ECX+48], XMM3
        MOVDQU  XMM4, [EAX+ECX+64]      { second 64 bytes }
        MOVDQU  XMM5, [EAX+ECX+80]
        MOVDQU  XMM6, [EAX+ECX+96]
        MOVDQU  XMM7, [EAX+ECX+112]
        MOVDQA  [EDX+ECX+64], XMM4
        MOVDQA  [EDX+ECX+80], XMM5
        MOVDQA  [EDX+ECX+96], XMM6
        MOVDQA  [EDX+ECX+112], XMM7
        ADD     ECX, 128
        JS      @@Loop
end;

end.
