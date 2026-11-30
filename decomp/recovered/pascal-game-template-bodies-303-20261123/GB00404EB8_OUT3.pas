{$H+,I-,R-,O+,W-}
unit GB00404EB8_OUT3;
interface
type
  PExceptionRecord = ^TExceptionRecord;
  TExceptionRecord = record
    ExceptionCode        : LongWord;
    ExceptionFlags       : LongWord;
    OuterException       : PExceptionRecord;
    ExceptionAddress     : Pointer;
    NumberParameters     : Longint;
    case {IsOsException:} Boolean of
    True:  (ExceptionInformation : array [0..14] of Longint);
    False: (ExceptAddr: Pointer; ExceptObject: Pointer);
  end;
const
  cDelphiException    = $0EEDFADE;
  cUnwindInProgress   = 6;
  EXCEPTION_CONTINUE_SEARCH    = 0;
var
  dep_008F202C: Byte;
  dep_008FD018: Pointer;
  dep_008FD010: Pointer;
  dep_008FD004: Pointer;
function dep_00401338(ExceptionInfo: Pointer): Longint; stdcall;
procedure dep_004044A4;
procedure dep_00404E18;
procedure dep_00404A48;
procedure dep_00405350;
procedure       _ExceptionHandler;
implementation
function dep_00401338(ExceptionInfo: Pointer): Longint; stdcall;
begin
  Result := 0;
end;
procedure dep_004044A4;
begin
end;
procedure dep_00404E18;
begin
end;
procedure dep_00404A48;
begin
end;
procedure dep_00405350;
begin
end;
procedure       _ExceptionHandler;
asm
        MOV     EAX,[ESP+4]

        TEST    [EAX].TExceptionRecord.ExceptionFlags,cUnwindInProgress
        JNE     @@exit
{$IFDEF MSWINDOWS}
        CMP     BYTE PTR dep_008F202C,0
        JA      @@ExecuteHandler
        LEA     EAX,[ESP+4]
        PUSH    EAX
        CALL    dep_00401338
        CMP     EAX,EXCEPTION_CONTINUE_SEARCH
        JNE     @@ExecuteHandler
        JMP     @@exit
{$ENDIF}

@@ExecuteHandler:
        MOV     EAX,[ESP+4]
        CLD
        CALL    dep_004044A4
        MOV     EDX,[ESP+8]

        PUSH    0
        PUSH    EAX
        PUSH    offset @@returnAddress
        PUSH    EDX
        CALL    dep_008FD018

@@returnAddress:
        MOV     EBX,[ESP+4]
        CMP     [EBX].TExceptionRecord.ExceptionCode,cDelphiException
        MOV     EDX,[EBX].TExceptionRecord.ExceptAddr
        MOV     EAX,[EBX].TExceptionRecord.ExceptObject
        JE      @@DelphiException2

        MOV     EDX,dep_008FD010
        TEST    EDX,EDX
        JE      dep_00404E18
        MOV     EAX,EBX
        CALL    EDX
        TEST    EAX,EAX
        JE      dep_00404E18
        MOV     EDX,[EBX].TExceptionRecord.ExceptionAddress

@@DelphiException2:

        CALL    dep_00404A48
        MOV     ECX,dep_008FD004
        TEST    ECX,ECX
        JE      @@noExceptProc
        CALL    ECX             { call ExceptProc(ExceptObject, ExceptAddr) }

@@noExceptProc:
        MOV     ECX,[ESP+4]
        MOV     EAX,217
        MOV     EDX,[ECX].TExceptionRecord.ExceptAddr
        MOV     [ESP],EDX
        JMP     dep_00405350

@@exit:
        XOR     EAX,EAX
end;
end.
