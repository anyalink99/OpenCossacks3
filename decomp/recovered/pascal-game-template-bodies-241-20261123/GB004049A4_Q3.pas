{$H+,I-,R-,O+,W-}
unit GB004049A4_Q3;
interface
const
  cContinuable        = 0;
  cDelphiExcept       = $0EEDFAE0;
var
  dep_008FD014: Pointer;
procedure       NotifyExcept;
implementation
procedure       NotifyExcept;
asm

        PUSH    ESP
        PUSH    1
        PUSH    cContinuable
        PUSH    cDelphiExcept           { our magic exception code }
        CALL    dep_008FD014
        ADD     ESP,4
        POP     EAX

end;
end.
