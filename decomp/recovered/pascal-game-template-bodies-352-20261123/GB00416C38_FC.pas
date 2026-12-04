unit GB00416C38_FC;

{ FastCode StrIComp (Fastcode project), IA32 version: hand-written assembler.
  All ten target slots of the unit's dispatch table (DATA 0x8F2DD4) point here.
  Compares Str1 and Str2 without regard to case and returns the difference of
  the first two characters that differ after upper-casing through the
  256-byte table (0 when the strings are equal). }

interface

var
  dep_008F2DFC: array[Char] of Char;    { upper-case translation table }

function StrIComp_IA32(const Str1, Str2: PChar): Integer;

implementation

{ EBX holds Str1 - Str2, so one pointer (EDX) walks both strings.  Equal raw
  characters continue unless they are the terminating #0; different ones are
  compared again through the upper-case table. }
function StrIComp_IA32(const Str1, Str2: PChar): Integer;
asm
        PUSH    EBX
        SUB     EAX, EDX                { Str1 - Str2 }
        MOV     EBX, EAX
@@Equal:
        TEST    EAX, EAX                { same pointer, or both characters #0 }
        JZ      @@Done
@@Next:
        MOVZX   EAX, BYTE PTR [EBX+EDX] { Str1^ }
        MOVZX   ECX, BYTE PTR [EDX]     { Str2^ }
        ADD     EDX, 1
        CMP     EAX, ECX
        JE      @@Equal
        MOVZX   EAX, BYTE PTR [EAX+dep_008F2DFC]
        MOVZX   ECX, BYTE PTR [ECX+dep_008F2DFC]
        SUB     EAX, ECX
        JZ      @@Next
@@Done:
        POP     EBX
end;

end.
