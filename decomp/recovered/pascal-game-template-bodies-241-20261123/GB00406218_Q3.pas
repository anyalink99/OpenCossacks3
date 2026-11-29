{$H+,I-,R-,O+,W-}
unit GB00406218_Q3;
interface
procedure       _Initialize(p: Pointer; typeInfo: Pointer);
implementation
procedure       _Initialize(p: Pointer; typeInfo: Pointer);

asm
        MOV     ECX,1
        JMP System.@InitializeArray
end;
end.
