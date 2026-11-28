unit GB004033FC;
interface
function Get8087CW: Word;
implementation
function Get8087CW: Word;
asm
        PUSH    0
        FNSTCW  [ESP].Word
        POP     EAX
end;
end.
