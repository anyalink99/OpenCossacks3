unit GB00414400_P3;

interface

var
  dep_008FF9EC: Integer;    { CacheLimit: negative block size above which prefetching kernels are used }

procedure dep_00414238(const Source; var Dest; Count: Integer); { SmallAlignedSSE2Move }
procedure dep_004142A0(const Source; var Dest; Count: Integer); { SmallUnalignedSSE2Move }
procedure dep_00414308(const Source; var Dest; Count: Integer); { LargeAlignedSSE2Move }
procedure dep_00414384(const Source; var Dest; Count: Integer); { LargeUnalignedSSE2Move }
procedure LargeSSE2Move(const Source; var Dest; Count: Integer);

implementation

procedure dep_00414238(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_004142A0(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00414308(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00414384(const Source; var Dest; Count: Integer);
begin
end;

{ Hand-written FastMove dispatcher: move Count bytes (a multiple of 16, the
  destination 16-byte aligned) with the 128-byte SSE2 kernels chosen by size and
  source alignment, then the remaining 16-byte chunks. }
procedure LargeSSE2Move(const Source; var Dest; Count: Integer);
asm
        PUSH    EBX
        MOV     EBX, ECX
        AND     ECX, -128               { bytes moved in 128-byte blocks }
        ADD     EAX, ECX                { end of the source blocks }
        ADD     EDX, ECX                { end of the destination blocks }
        NEG     ECX
        CMP     ECX, dep_008FF9EC       { larger than the cache limit: prefetch }
        JL      @@Large
        TEST    EAX, 15                 { source 16-byte aligned? }
        JNZ     @@SmallUnaligned
        CALL    dep_00414238
        JMP     @@Remainder
@@SmallUnaligned:
        CALL    dep_004142A0
        JMP     @@Remainder
@@Large:
        TEST    EAX, 15
        JNZ     @@LargeUnaligned
        CALL    dep_00414308
        JMP     @@Remainder
@@LargeUnaligned:
        CALL    dep_00414384
@@Remainder:
        AND     EBX, 127                { bytes left after the blocks (multiple of 16) }
        JZ      @@Done
        ADD     EAX, EBX
        ADD     EDX, EBX
        NEG     EBX
@@RemainderLoop:
        MOVDQU  XMM0, [EAX+EBX]
        MOVDQA  [EDX+EBX], XMM0
        ADD     EBX, 16
        JNZ     @@RemainderLoop
@@Done:
        POP     EBX
end;

end.
