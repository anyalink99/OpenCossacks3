unit GB00416DE8_FC;

{ FastCode FillChar (Fastcode project), SSE2 version: hand-written assembler.
  Fills of 1..31 bytes jump through a table to straight-line word stores (no loop,
  no branch after the dispatch); longer fills replicate the byte into XMM0, store
  the first 16 bytes unaligned, the 16-byte aligned middle with MOVDQA (MOVNTDQ
  above 1 MB, bypassing the cache) and the last 16 bytes unaligned. }

interface

procedure FillChar_SSE2(var Dest; Count: Integer; Value: Char);

implementation

procedure FillChar_SSE2(var Dest; Count: Integer; Value: Char);
const
  SMALLSIZE    = 31;                    { largest fill done through the jump table }
  NONTEMPORAL  = 1024 * 1024;           { from here: non-temporal stores }
asm
        TEST    EDX, EDX
        JLE     @@Exit                  { Count <= 0: nothing to do }
        CMP     EDX, SMALLSIZE
        JA      @@Large
        JMP     DWORD PTR [@@JumpTable+EDX*4]
@@Fill00:
        RET
@@Fill01:
        MOV     [EAX], CL
        RET
@@Fill02:
        MOV     CH, CL                  { CX = Value in both bytes }
        MOV     [EAX], CX
        RET
@@Fill03:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CL
        RET
@@Fill04:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        RET
@@Fill05:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CL
        RET
@@Fill06:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        RET
@@Fill07:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CL
        RET
@@Fill08:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        RET
@@Fill09:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CL
        RET
@@Fill10:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        RET
@@Fill11:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CL
        RET
@@Fill12:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        RET
@@Fill13:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CL
        RET
@@Fill14:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        RET
@@Fill15:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CL
        RET
@@Fill16:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        RET
@@Fill17:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CL
        RET
@@Fill18:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        RET
@@Fill19:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CL
        RET
@@Fill20:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        RET
@@Fill21:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CL
        RET
@@Fill22:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        RET
@@Fill23:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CL
        RET
@@Fill24:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        RET
@@Fill25:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        MOV     [EAX+24], CL
        RET
@@Fill26:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        MOV     [EAX+24], CX
        RET
@@Fill27:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        MOV     [EAX+24], CX
        MOV     [EAX+26], CL
        RET
@@Fill28:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        MOV     [EAX+24], CX
        MOV     [EAX+26], CX
        RET
@@Fill29:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        MOV     [EAX+24], CX
        MOV     [EAX+26], CX
        MOV     [EAX+28], CL
        RET
@@Fill30:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        MOV     [EAX+24], CX
        MOV     [EAX+26], CX
        MOV     [EAX+28], CX
        RET
@@Fill31:
        MOV     CH, CL
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        MOV     [EAX+8], CX
        MOV     [EAX+10], CX
        MOV     [EAX+12], CX
        MOV     [EAX+14], CX
        MOV     [EAX+16], CX
        MOV     [EAX+18], CX
        MOV     [EAX+20], CX
        MOV     [EAX+22], CX
        MOV     [EAX+24], CX
        MOV     [EAX+26], CX
        MOV     [EAX+28], CX
        MOV     [EAX+30], CL
        RET
        NOP                             { align @@Large }
        NOP
        NOP
        NOP
        NOP
@@Large:                                { 32 bytes or more }
        PUSH    ESI
        PUSH    EDI
        MOV     CH, CL
        MOVD    XMM0, ECX               { Value in all 16 bytes of XMM0 }
        PSHUFLW XMM0, XMM0, 0
        PSHUFD  XMM0, XMM0, 0
        MOVDQU  [EAX], XMM0             { first 16 bytes, unaligned }
        LEA     ECX, [EAX+EDX]          { ECX = end of Dest }
        MOV     EDI, EAX
        AND     EDI, 15
        MOV     ESI, 16
        SUB     ESI, EDI
        ADD     EAX, ESI                { EAX = first 16-byte boundary after Dest }
        SUB     EDX, ESI
        XOR     ESI, ESI
        SUB     EDX, 15
        CMP     EDX, NONTEMPORAL
        JA      @@NonTemporalLoop
@@AlignedLoop:                          { 16 aligned bytes per pass }
        MOVDQA  [EAX+ESI], XMM0
        ADD     ESI, 16
        CMP     ESI, EDX
        JL      @@AlignedLoop
        JMP     @@Last
        NOP
        NOP
@@NonTemporalLoop:                      { large fills: bypass the cache }
        MOVNTDQ [EAX+ESI], XMM0
        ADD     ESI, 16
        CMP     ESI, EDX
        JL      @@NonTemporalLoop
@@Last:
        MOVDQU  [ECX-16], XMM0          { last 16 bytes, unaligned }
        POP     EDI
        POP     ESI
@@Exit:
        RET
        NOP                             { align the jump table }
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
@@JumpTable:
        DD      @@Fill00, @@Fill01, @@Fill02, @@Fill03, @@Fill04, @@Fill05, @@Fill06, @@Fill07
        DD      @@Fill08, @@Fill09, @@Fill10, @@Fill11, @@Fill12, @@Fill13, @@Fill14, @@Fill15
        DD      @@Fill16, @@Fill17, @@Fill18, @@Fill19, @@Fill20, @@Fill21, @@Fill22, @@Fill23
        DD      @@Fill24, @@Fill25, @@Fill26, @@Fill27, @@Fill28, @@Fill29, @@Fill30, @@Fill31
end;

end.
