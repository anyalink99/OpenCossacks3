{$H+,I-,R-,O+,W-}
unit GB00405B18_S71;
interface
procedure dep_00403064(errorCode: TRuntimeError);
procedure WStrError;
implementation
procedure dep_00403064(errorCode: TRuntimeError);
begin
end;
procedure WStrError;
asm
        MOV     AL,reOutOfMemory
        JMP     dep_00403064
end;
end.
