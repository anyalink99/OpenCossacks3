unit GB0041410C_P3;

interface

var
  dep_008FF9EC: Integer;    { CacheLimit: negative block size above which prefetching kernels are used }

procedure dep_00413F84(const Source; var Dest; Count: Integer); { SmallAlignedSSEMove }
procedure dep_00413FDC(const Source; var Dest; Count: Integer); { SmallUnalignedSSEMove }
procedure dep_00414034(const Source; var Dest; Count: Integer); { LargeAlignedSSEMove }
procedure dep_004140A0(const Source; var Dest; Count: Integer); { LargeUnalignedSSEMove }
procedure LargeSSEMove(const Source; var Dest; Count: Integer);

implementation

procedure dep_00413F84(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00413FDC(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_00414034(const Source; var Dest; Count: Integer);
begin
end;

procedure dep_004140A0(const Source; var Dest; Count: Integer);
begin
end;

{ Hand-written FastMove dispatcher: move Count bytes (a multiple of 16, the
  destination 16-byte aligned) with the 128-byte SSE kernels chosen by size and
  source alignment, then the remaining 16-byte chunks. }
procedure LargeSSEMove(const Source; var Dest; Count: Integer);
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
        CALL    dep_00413F84
        JMP     @@Remainder
@@SmallUnaligned:
        CALL    dep_00413FDC
        JMP     @@Remainder
@@Large:
        TEST    EAX, 15
        JNZ     @@LargeUnaligned
        CALL    dep_00414034
        JMP     @@Remainder
@@LargeUnaligned:
        CALL    dep_004140A0
@@Remainder:
        AND     EBX, 127                { bytes left after the blocks (multiple of 16) }
        JZ      @@Done
        ADD     EAX, EBX
        ADD     EDX, EBX
        NEG     EBX
@@RemainderLoop:
        MOVUPS  XMM0, [EAX+EBX]
        MOVAPS  [EDX+EBX], XMM0
        ADD     EBX, 16
        JNZ     @@RemainderLoop
@@Done:
        POP     EBX
end;

end.
