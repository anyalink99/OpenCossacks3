unit GB004044B0;
interface
procedure       _BoundErr;
implementation
procedure       _BoundErr;
asm
        MOV     AL,reRangeError
        JMP     Error
end;
end.
