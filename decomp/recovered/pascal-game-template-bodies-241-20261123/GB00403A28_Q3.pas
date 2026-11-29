{$H+,I-,R-,O+,W-}
unit GB00403A28_Q3;
interface
var
  dep_008F2008: Longint;
procedure       _RandExt;
implementation
procedure       _RandExt;
const dep_008F206C: double = ((1.0/$10000) / $10000);  // 2^-32
asm
{       FUNCTION _RandExt: Extended;    }

        PUSH    EBX

        XOR     EBX, EBX
        IMUL    EDX,[EBX].dep_008F2008,08088405H
        INC     EDX
        MOV     [EBX].dep_008F2008,EDX


        FLD     [EBX].dep_008F206C
        PUSH    0
        PUSH    EDX
        FILD    qword ptr [ESP]
        ADD     ESP,8
        FMULP   ST(1), ST(0)
        POP     EBX
end;
end.
