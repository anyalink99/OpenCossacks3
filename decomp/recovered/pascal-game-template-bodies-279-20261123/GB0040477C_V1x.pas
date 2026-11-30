{$H+,I-,R-,O+,W-}
unit GB0040477C_V1x;
interface
procedure dep_00403490;
procedure dep_0040474C;
procedure       _CallDynaInst;
implementation
procedure dep_00403490;
begin
end;
procedure dep_0040474C;
begin
end;

procedure       _CallDynaInst;
asm
        PUSH    EAX
        PUSH    ECX
        MOV     EAX,[EAX]
        CALL    dep_0040474C
        POP     ECX
        POP     EAX
        JE      @@Abstract
        JMP     ESI
@@Abstract:
        POP     ECX
        JMP     dep_00403490
end;
end.
