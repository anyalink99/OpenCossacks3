{$H+,I-,R-,O+,W-}
unit GB0040537C_U71;
interface
type
  PThreadRec = ^TThreadRec;
  TThreadRec = record
    Func: TThreadFunc;
    Parameter: Pointer;
  end;
procedure       dep_004044A4;
procedure       dep_00404EB8;
function dep_00402EAC(P: Pointer): Integer;
function ThreadWrapper(Parameter: Pointer): Integer; stdcall;
implementation
procedure       dep_004044A4;
begin
end;
procedure       dep_00404EB8;
begin
end;
function dep_00402EAC(P: Pointer): Integer;
begin
end;
function ThreadWrapper(Parameter: Pointer): Integer; stdcall;
asm
        CALL    dep_004044A4
        PUSH    EBP
        XOR     ECX,ECX
        PUSH    offset dep_00404EB8
        MOV     EDX,FS:[ECX]
        PUSH    EDX
        MOV     FS:[ECX],ESP
        MOV     EAX,Parameter

        MOV     ECX,[EAX].TThreadRec.Parameter
        MOV     EDX,[EAX].TThreadRec.Func
        PUSH    ECX
        PUSH    EDX
        CALL    dep_00402EAC
        POP     EDX
        POP     EAX
        CALL    EDX

        XOR     EDX,EDX
        POP     ECX
        MOV     FS:[EDX],ECX
        POP     ECX
        POP     EBP
end;
end.
