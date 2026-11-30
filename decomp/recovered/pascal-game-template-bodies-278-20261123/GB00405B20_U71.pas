{$H+,I-,R-,O+,W-}
unit GB00405B20_U71;
interface
function dep_00401418(P: PWideChar; Len: Integer): PWideChar; stdcall;
procedure dep_00405B18;
function _NewWideString(CharLength: Longint): Pointer;
implementation
function dep_00401418(P: PWideChar; Len: Integer): PWideChar; stdcall;
begin
end;
procedure dep_00405B18;
begin
end;
function _NewWideString(CharLength: Longint): Pointer;
asm
        TEST    EAX,EAX
        JE      @@1
        PUSH    EAX
        PUSH    0
        CALL    dep_00401418
        TEST    EAX,EAX
        JE      dep_00405B18
@@1:
end;
end.
