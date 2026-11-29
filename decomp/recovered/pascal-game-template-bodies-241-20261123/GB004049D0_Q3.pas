{$H+,I-,R-,O+,W-}
unit GB004049D0_Q3;
interface
var
  dep_008F202C: Byte platform;
procedure       dep_004049A4;
procedure       NotifyAnyExcept;
implementation
procedure       dep_004049A4;
begin
end;
procedure       NotifyAnyExcept;
asm
        CMP     BYTE PTR dep_008F202C,1
        JBE     @@1
        PUSH    EAX
        PUSH    EBX
        JMP     dep_004049A4
@@1:
end;
end.
