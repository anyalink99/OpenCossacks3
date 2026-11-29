unit GB00406710_P7;
interface
procedure dep_00403064;   { Error(errorCode: TRuntimeError) }
procedure _DispCallByIDError;
implementation
const
  reVarDispatch = 17;
procedure dep_00403064; begin end;
{ Late-bound dispatch call without a handler: runtime error reVarDispatch. }
procedure _DispCallByIDError;
asm
        MOV     AL,reVarDispatch
        JMP     dep_00403064
end;
end.
