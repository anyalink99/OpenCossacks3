{$H+,I-,R-,O+,W-}
unit GB00403A0C_Q3;
interface
var
  dep_008F2008: Longint;
procedure       _RandInt;
implementation
procedure       _RandInt;
asm
{     ->EAX     Range   }
{     <-EAX     Result  }
        PUSH    EBX

        XOR     EBX, EBX
        IMUL    EDX,[EBX].dep_008F2008,08088405H
        INC     EDX
        MOV     [EBX].dep_008F2008,EDX

        MUL     EDX
        MOV     EAX,EDX
        POP     EBX
end;
end.
