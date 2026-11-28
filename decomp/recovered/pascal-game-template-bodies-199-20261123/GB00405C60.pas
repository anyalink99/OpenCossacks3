unit GB00405C60;
interface
procedure _WStrFromWChar(var Dest: WideString; Source: WideChar);
implementation
procedure _WStrFromWChar(var Dest: WideString; Source: WideChar);
asm
        { ->    EAX     Pointer to WideString (dest)   }
        {       EDX     character             (source) }
        PUSH    EDX
        MOV     EDX,ESP
        MOV     ECX,1
        CALL System.@WStrFromPWCharLen
        POP     EDX
end;
end.
