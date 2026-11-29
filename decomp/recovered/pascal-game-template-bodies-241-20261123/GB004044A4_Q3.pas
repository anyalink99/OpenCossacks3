{$H+,I-,R-,O+,W-}
unit GB004044A4_Q3;
interface
var
  dep_008F2024: Word;
procedure       _FpuInit;
implementation
procedure       _FpuInit;
asm
        FNINIT
        FWAIT

        FLDCW   dep_008F2024

end;
end.
