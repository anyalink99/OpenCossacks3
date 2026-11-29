unit GB004131A4_P3;

interface

function IsFPU_Available: Boolean;

implementation

{ Hand-written x87 presence test: FNINIT/FNSTSW must give a zero status word and
  the control word must read back with the default exception masks. }
function IsFPU_Available: Boolean;
var
  ControlWord, StatusWord: Word;
asm
        MOV     EAX, False          { assume no FPU }
        MOV     StatusWord, $5A5A   { non-zero marker }
        FNINIT                      { non-waiting forms only }
        FNSTSW  StatusWord
        CMP     StatusWord, 0       { status must read as zero }
        JNE     @Exit
        FNSTCW  ControlWord
        MOV     DX, ControlWord
        AND     DX, $103F           { keep the exception mask bits }
        CMP     DX, $3F             { all masked after FNINIT? }
        JNE     @Exit
        MOV     EAX, True           { FPU present }
@Exit:
end;

end.
