{$H+,I-,R-,O+,W-}
unit GB00405B84_IDX1;
interface
function dep_00401420(var S: WideString; P: PWideChar;
  Len: Integer): LongBool; stdcall;
procedure dep_00405B18;
procedure dep_00405B48(var S);
procedure _WStrAsg(var Dest: WideString; const Source: WideString);
implementation
function dep_00401420(var S: WideString; P: PWideChar;
  Len: Integer): LongBool; stdcall;
begin
end;
procedure dep_00405B18;
begin
end;
procedure dep_00405B48(var S);
begin
end;
procedure _WStrAsg(var Dest: WideString; const Source: WideString);
asm
        { ->    EAX     Pointer to WideString }
        {       EDX     Pointer to data       }
        TEST    EDX,EDX
        JE      dep_00405B48
        MOV     ECX,[EDX-4]
        SHR     ECX,1
        JE      dep_00405B48
        PUSH    ECX
        PUSH    EDX
        PUSH    EAX
        CALL    dep_00401420
        TEST    EAX,EAX
        JE      dep_00405B18
end;
end.
