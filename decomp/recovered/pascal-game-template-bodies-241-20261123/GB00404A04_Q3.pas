{$H+,I-,R-,O+,W-}
unit GB00404A04_Q3;
interface
const
  cContinuable        = 0;
  cDelphiFinally      = $0EEDFAE1;
var
  dep_008F202C: Byte platform;
  dep_008FD014: Pointer;
procedure       dep_004049E4;
procedure       NotifyExceptFinally;
implementation
procedure       dep_004049E4;
begin
end;
procedure       NotifyExceptFinally;
asm

        CMP     BYTE PTR dep_008F202C,1
        JBE     @@1
        PUSH    EAX
        PUSH    EDX
        PUSH    ECX
        CALL    dep_004049E4
        PUSH    ECX
        PUSH    ESP                     { pass pointer to arguments }
        PUSH    1                       { there is 1 argument }
        PUSH    cContinuable            { continuable execution }
        PUSH    cDelphiFinally          { our magic exception code }
        CALL    dep_008FD014
        POP     ECX
        POP     ECX
        POP     EDX
        POP     EAX
@@1:

end;
end.
