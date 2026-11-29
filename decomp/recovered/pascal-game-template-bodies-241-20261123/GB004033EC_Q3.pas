{$H+,I-,R-,O+,W-}
unit GB004033EC_Q3;
interface
var
  dep_008F2024: Word;
procedure Set8087CW(NewCW: Word);
implementation
procedure Set8087CW(NewCW: Word);
begin
  dep_008F2024 := NewCW;
  asm
        FNCLEX  // don't raise pending exceptions enabled by the new flags

        FLDCW   dep_008F2024

  end;
end;
end.
