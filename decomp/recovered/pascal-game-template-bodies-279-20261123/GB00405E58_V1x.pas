{$H+,I-,R-,O+,W-}
unit GB00405E58_V1x;
interface
procedure dep_00403104(const Source; var Dest; count : Integer);
function dep_00405B20(CharLength: Longint): Pointer;
procedure dep_00405B38(var S: WideString; P: PWideChar);
procedure _WStrCatN{var Dest: WideString; ArgCnt: Integer; ...};
implementation
procedure dep_00403104(const Source; var Dest; count : Integer);
begin
end;
function dep_00405B20(CharLength: Longint): Pointer;
begin
end;
procedure dep_00405B38(var S: WideString; P: PWideChar);
begin
end;

const
  cNonContinuable = 1;
  cDelphiException = $0EEDFADE;

procedure _WStrCatN{var Dest: WideString; ArgCnt: Integer; ...};
asm
        {     ->EAX = Pointer to dest }
        {       EDX = number of args (>= 3) }
        {       [ESP+4], [ESP+8], ... crgCnt WideString arguments }

        PUSH    EBX
        PUSH    ESI
        PUSH    EDX
        PUSH    EAX
        MOV     EBX,EDX

        XOR     EAX,EAX
@@loop1:
        MOV     ECX,[ESP+EDX*4+4*4]
        TEST    ECX,ECX
        JE      @@1
        ADD     EAX,[ECX-4]
@@1:
        DEC     EDX
        JNE     @@loop1

        SHR     EAX,1
        CALL    dep_00405B20
        PUSH    EAX
        MOV     ESI,EAX

@@loop2:
        MOV     EAX,[ESP+EBX*4+5*4]
        MOV     EDX,ESI
        TEST    EAX,EAX
        JE      @@2
        MOV     ECX,[EAX-4]
        ADD     ESI,ECX
        CALL    dep_00403104
@@2:
        DEC     EBX
        JNE     @@loop2

        POP     EDX
        POP     EAX
        CALL    dep_00405B38

        POP     EDX
        POP     ESI
        POP     EBX
        POP     EAX
        LEA     ESP,[ESP+EDX*4]
        JMP     EAX
end;
end.
