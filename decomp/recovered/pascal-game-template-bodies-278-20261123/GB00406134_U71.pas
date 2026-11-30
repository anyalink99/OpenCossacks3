{$H+,I-,R-,O+,W-}
unit GB00406134_U71;
interface
function dep_00401418(P: PWideChar; Len: Integer): PWideChar; stdcall;
procedure dep_00405B18;
function _WStrAddRef(var str: WideString): Pointer;
implementation
function dep_00401418(P: PWideChar; Len: Integer): PWideChar; stdcall;
begin
end;
procedure dep_00405B18;
begin
end;
function _WStrAddRef(var str: WideString): Pointer;
asm
        MOV     EDX,[EAX]
        TEST    EDX,EDX
        JE      @@1
        PUSH    EAX
        MOV     ECX,[EDX-4]
        SHR     ECX,1
        PUSH    ECX
        PUSH    EDX
        CALL    dep_00401418
        POP     EDX
        TEST    EAX,EAX
        JE      dep_00405B18
        MOV     [EDX],EAX
@@1:
end;
end.
