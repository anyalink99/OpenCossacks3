{$H+,I-,R-,O+,W-}
unit GB00407D4C_R2;
interface
var
  dep_008FD664: Boolean;
  dep_008F20B4: Integer;
  dep_008FD670: Pointer;
procedure dep_00407D08;
function dep_00407CE4(TlsIndex: Integer): Pointer; stdcall;
function _GetTls: Pointer;
implementation
const
  tlsArray      = $2C;    { offset of tls array from FS: }
procedure dep_00407D08;
begin
end;
function dep_00407CE4(TlsIndex: Integer): Pointer; stdcall;
begin
  Result := nil;
end;
function _GetTls: Pointer;
asm
        MOV     CL,dep_008FD664
        MOV     EAX,dep_008F20B4
        TEST    CL,CL
        JNE     @@isDll
        MOV     EDX,FS:tlsArray
        MOV     EAX,[EDX+EAX*4]
        RET

@@initTls:
        CALL    dep_00407D08
        MOV     EAX,dep_008F20B4
        PUSH    EAX
        CALL    dep_00407CE4
        TEST    EAX,EAX
        JE      @@RTM32
        RET

@@RTM32:
        MOV     EAX, dep_008FD670
        RET

@@isDll:
        PUSH    EAX
        CALL    dep_00407CE4
        TEST    EAX,EAX
        JE      @@initTls
end;
end.
