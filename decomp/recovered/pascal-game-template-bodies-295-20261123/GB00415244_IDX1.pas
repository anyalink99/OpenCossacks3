unit GB00415244_IDX1;
{@KEY 00415244} {@SYM FastPos} {@NOTE BASM: Fastcode-style SSE2 Pos replacement (hand-written assembler): a first-character
 scan with SSE2 16-byte compares and two tail jump tables, then a two-characters-at-a-time compare of the rest of SubStr}
interface
function FastPos(const SubStr: AnsiString; const Str: AnsiString): Integer;
implementation
function FastPos(const SubStr: AnsiString; const Str: AnsiString): Integer;
asm
  {On entry: eax = SubStr, edx = Str}
  test    eax, eax
  jz      @@Ret                 {SubStr = '': Result = 0 (eax is nil)}
  test    edx, edx
  jz      @@NotFound            {Str = ''}
  mov     ecx, [edx - 4]        {ecx = Length(Str)}
  cmp     dword ptr [eax - 4], 1
  je      @@SingleChar          {one-character SubStr: plain character scan}
  jl      @@NotFound
  sub     ecx, [eax - 4]        {ecx = Length(Str) - Length(SubStr)}
  jl      @@NotFound
  push    esi
  push    edi
  push    ebx
  push    ebp
  mov     esi, eax              {esi = SubStr}
  lea     edi, [ecx + 1]        {edi = start positions left to try}
  mov     eax, [eax]            {first character of SubStr in al}
  mov     ebp, edx              {ebp = Str}
  mov     ebx, eax
@@Loop:
  {Find the next occurrence of the first character}
  mov     eax, ebx
  mov     ecx, edi
  push    edx
  call    @@CharPos
  pop     edx
  test    eax, eax
  jz      @@Exit                {not found: Result = 0}
  mov     ecx, [esi - 4]
  add     edx, eax              {edx = position after the matching first character}
  sub     edi, eax
  sub     ecx, 1
@@Compare:
  {Compare the rest of SubStr two characters at a time, from its end}
  mov     ax, [edx + ecx - 2]
  cmp     ax, [esi + ecx - 1]
  jne     @@Loop
  sub     ecx, 2
  jg      @@Compare
  mov     eax, edx              {Result = position of the match}
  sub     eax, ebp
@@Exit:
  pop     ebp
  pop     ebx
  pop     edi
  pop     esi
  ret
@@NotFound:
  xor     eax, eax
@@Ret:
  ret
@@SingleChar:
  mov     al, [eax]
@@CharPos:
  {al = character, edx = string, ecx = length: eax = 1-based position, 0 if not found}
  push    ebx
  mov     ebx, eax
  cmp     ecx, 16
  jl      @@Small
  mov     ah, al                {fill each byte of xmm1 with the character}
  movd    xmm1, eax
  pshuflw xmm1, xmm1, 0
  pshufd  xmm1, xmm1, 0
  movups  xmm0, [edx]           {compare the first 16 characters (unaligned)}
  pcmpeqb xmm0, xmm1
  pmovmskb eax, xmm0
  test    eax, eax
  jnz     @@FoundStart
  cmp     ecx, 32
  jl      @@Medium              {fewer than 32 characters: check the remainder}
  sub     ecx, 16               {align the block reads}
  push    ecx
  mov     eax, edx
  neg     eax
  and     eax, 15
  add     edx, ecx
  neg     ecx
  add     ecx, eax
@@SSELoop:
  movaps  xmm0, [edx + ecx]     {compare the next 16 characters (aligned)}
  pcmpeqb xmm0, xmm1
  pmovmskb eax, xmm0
  test    eax, eax
  jnz     @@Found
  add     ecx, 16
  jle     @@SSELoop
  pop     eax                   {check the remaining characters}
  add     edx, 16
  add     eax, ecx              {count from the end of the last block}
  jmp     dword ptr [@@JumpTable2 + ecx * 4]
  xor     eax, eax
  ret
@@FoundStart:
  bsf     eax, eax              {match in the first 16 characters}
  pop     ebx
  add     eax, 1
  ret
@@Found:
  pop     edx                   {match in an aligned block}
  bsf     eax, eax
  add     edx, ecx
  pop     ebx
  lea     eax, [eax + edx + 1]
  ret
@@Medium:
  add     edx, ecx              {end of the string}
  mov     eax, 16               {count from 16}
  jmp     dword ptr [@@JumpTable1 - 64 + ecx * 4]
@@Small:
  add     edx, ecx              {end of the string}
  xor     eax, eax              {count from 0}
  jmp     dword ptr [@@JumpTable1 + ecx * 4]
  nop
  nop
@@JumpTable1:
  {indexed by the number of characters left: check them from the end of the string}
  dd      @@NotFoundChar, @@Check1, @@Check2, @@Check3, @@Check4, @@Check5, @@Check6, @@Check7, @@Check8, @@Check9, @@Check10, @@Check11, @@Check12, @@Check13, @@Check14, @@Check15, @@Check16
@@JumpTable2:
  dd      @@Check16, @@Check15, @@Check14, @@Check13, @@Check12, @@Check11, @@Check10, @@Check9, @@Check8, @@Check7, @@Check6, @@Check5, @@Check4, @@Check3, @@Check2, @@Check1, @@NotFoundChar
@@Check16:
  add     eax, 1
  cmp     bl, [edx - 16]
  je      @@CharDone
@@Check15:
  add     eax, 1
  cmp     bl, [edx - 15]
  je      @@CharDone
@@Check14:
  add     eax, 1
  cmp     bl, [edx - 14]
  je      @@CharDone
@@Check13:
  add     eax, 1
  cmp     bl, [edx - 13]
  je      @@CharDone
@@Check12:
  add     eax, 1
  cmp     bl, [edx - 12]
  je      @@CharDone
@@Check11:
  add     eax, 1
  cmp     bl, [edx - 11]
  je      @@CharDone
@@Check10:
  add     eax, 1
  cmp     bl, [edx - 10]
  je      @@CharDone
@@Check9:
  add     eax, 1
  cmp     bl, [edx - 9]
  je      @@CharDone
@@Check8:
  add     eax, 1
  cmp     bl, [edx - 8]
  je      @@CharDone
@@Check7:
  add     eax, 1
  cmp     bl, [edx - 7]
  je      @@CharDone
@@Check6:
  add     eax, 1
  cmp     bl, [edx - 6]
  je      @@CharDone
@@Check5:
  add     eax, 1
  cmp     bl, [edx - 5]
  je      @@CharDone
@@Check4:
  add     eax, 1
  cmp     bl, [edx - 4]
  je      @@CharDone
@@Check3:
  add     eax, 1
  cmp     bl, [edx - 3]
  je      @@CharDone
@@Check2:
  add     eax, 1
  cmp     bl, [edx - 2]
  je      @@CharDone
@@Check1:
  add     eax, 1
  cmp     bl, [edx - 1]
  je      @@CharDone
@@NotFoundChar:
  xor     eax, eax
@@CharDone:
  pop     ebx
end;
end.
