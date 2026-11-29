{$H+,I-,R-,O+,W-}
unit GB004049BC_Q3;
interface
type
  TExcDescEntry =
  record
    vTable:  Pointer;
    handler: Pointer;
  end;
var
  dep_008F202C: Byte platform;
procedure       dep_004049A4;
procedure       NotifyOnExcept;
implementation
procedure       dep_004049A4;
begin
end;
procedure       NotifyOnExcept;
asm

        CMP     BYTE PTR dep_008F202C,1
        JBE     @@1
        PUSH    EAX
        PUSH    [EBX].TExcDescEntry.handler
        JMP     dep_004049A4
@@1:

end;
end.
