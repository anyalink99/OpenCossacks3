unit GB004C21B8_P6;
//VA 004C21B8
//SYM BGR24ToRGBA32
//NOTE BASM: GLScene GLGraphics.BGR24ToRGBA32 is a hand-written asm routine (bswap pixel loop, no prologue); OSWGraphics port
interface
procedure BGR24ToRGBA32(src, dest : Pointer; pixelCount : Integer); register;
implementation
procedure BGR24ToRGBA32(src, dest : Pointer; pixelCount : Integer); register;
// EAX stores src
// EDX stores dest
// ECX stores pixelCount
asm
         push  edi
         cmp   ecx, 0
         jle   @@Done
         mov   edi, eax
         dec   ecx
         jz    @@Last
@@Loop:
         { BGR -> RGBA with opaque alpha; reads one byte past the pixel }
         mov   eax, [edi]
         shl   eax, 8
         or    eax, $FF
         bswap eax
         mov   [edx], eax
         add   edi, 3
         add   edx, 4
         dec   ecx
         jnz   @@Loop
@@Last:
         { last pixel: read exactly three bytes }
         mov   cx, [edi+1]
         shl   ecx, 16
         mov   ah, [edi]
         mov   al, $FF
         and   eax, $FFFF
         or    eax, ecx
         bswap eax
         mov   [edx], eax
@@Done:
         pop   edi
end;
end.
