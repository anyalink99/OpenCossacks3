unit GB004C21F4_P6;
//VA 004C21F4
//SYM BGRA32ToRGBA32
//NOTE BASM: GLScene GLGraphics.BGRA32ToRGBA32 is a hand-written asm routine (bswap pixel loop, no prologue); OSWGraphics port
interface
procedure BGRA32ToRGBA32(src, dest : Pointer; pixelCount : Integer); register;
implementation
procedure BGRA32ToRGBA32(src, dest : Pointer; pixelCount : Integer); register;
// EAX stores src
// EDX stores dest
// ECX stores pixelCount
asm
         push  edi
         cmp   ecx, 0
         jle   @@Done
         mov   edi, eax
@@Loop:
         { BGRA -> RGBA: rotate the colour bytes, keep alpha }
         mov   eax, [edi]
         shl   eax, 8
         mov   al, [edi+3]
         bswap eax
         mov   [edx], eax
         add   edi, 4
         add   edx, 4
         dec   ecx
         jnz   @@Loop
@@Done:
         pop   edi
end;
end.
