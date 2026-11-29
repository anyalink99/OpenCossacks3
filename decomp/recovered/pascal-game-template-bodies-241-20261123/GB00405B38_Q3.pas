{$H+,I-,R-,O+,W-}
unit GB00405B38_Q3;
interface
procedure dep_00401428(const S: WideString); stdcall;
procedure WStrSet(var S: WideString; P: PWideChar);
implementation
procedure dep_00401428(const S: WideString); stdcall;
begin
end;
procedure WStrSet(var S: WideString; P: PWideChar);

asm


        XCHG    [EAX],EDX
        TEST    EDX,EDX
        JZ      @@1
        PUSH    EDX
        CALL    dep_00401428

@@1:
end;
end.
