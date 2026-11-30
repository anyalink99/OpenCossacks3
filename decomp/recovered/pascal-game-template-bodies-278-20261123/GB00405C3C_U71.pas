{$H+,I-,R-,O+,W-}
unit GB00405C3C_U71;
interface
function dep_00401418(P: PWideChar; Len: Integer): PWideChar; stdcall;
procedure dep_00401428(const S: WideString); stdcall;
procedure dep_00405B18;
procedure dep_00405B48(var S);
procedure _WStrFromPWCharLen(var Dest: WideString; Source: PWideChar; CharLength: Integer);
implementation
function dep_00401418(P: PWideChar; Len: Integer): PWideChar; stdcall;
begin
end;
procedure dep_00401428(const S: WideString); stdcall;
begin
end;
procedure dep_00405B18;
begin
end;
procedure dep_00405B48(var S);
begin
end;
procedure _WStrFromPWCharLen(var Dest: WideString; Source: PWideChar; CharLength: Integer);
asm
        { ->    EAX     Pointer to WideString (dest)      }
        {       EDX     Pointer to characters (source)    }
        {       ECX     number of characters  (not bytes) }
        TEST    ECX,ECX
        JE      dep_00405B48

        PUSH    EAX

        PUSH    ECX
        PUSH    EDX
        CALL    dep_00401418
        TEST    EAX,EAX
        JE      dep_00405B18

        POP     EDX
        PUSH    [EDX].PWideChar
        MOV     [EDX],EAX

        CALL    dep_00401428
end;
end.
