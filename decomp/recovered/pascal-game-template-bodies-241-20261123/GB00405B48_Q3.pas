{$H+,I-,R-,O+,W-}
unit GB00405B48_Q3;
interface
procedure dep_00401428(const S: WideString); stdcall;
procedure _WStrClr(var S);
implementation
procedure dep_00401428(const S: WideString); stdcall;
begin
end;
procedure _WStrClr(var S);


asm
        { ->    EAX     Pointer to WideString  }

        MOV     EDX,[EAX]
        TEST    EDX,EDX
        JE      @@1
        MOV     DWORD PTR [EAX],0
        PUSH    EAX
        PUSH    EDX
        CALL    dep_00401428
        POP     EAX
@@1:
end;
end.
