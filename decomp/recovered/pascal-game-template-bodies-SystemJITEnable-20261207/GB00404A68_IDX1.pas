{$H+,I-,R-,O+,W-}
unit GB00404A68_IDX1;

{ Source revision (LIT15, SystemJITEnable) of round 340's System._HandleAnyException (0x404A68): System's initialized
  global JITEnable (System.pas: `JITEnable: Byte platform = 0`, native cell 0x8F2030) is declared as the initialized
  variable it is instead of the uninitialized stand-in dep_008F2030, so the compile emits it in DATA with its value
  0; _HandleOnException (unit GB00404B94_TOOLS) reads the same variable. The real unit is System, which a library
  compile cannot redeclare; the round's unit names are kept. Bodies unchanged. }
interface
threadvar
  dep_0090D000: Pointer;        { System.RaiseListPtr (.tls offset 0) }
type
  PExceptionRecord = ^TExceptionRecord;
  TExceptionRecord =
  record
    ExceptionCode        : LongWord;
    ExceptionFlags       : LongWord;
    OuterException       : PExceptionRecord;
    ExceptionAddress     : Pointer;
    NumberParameters     : Longint;
    case {IsOsException:} Boolean of
    True:  (ExceptionInformation : array [0..14] of Longint);
    False: (ExceptAddr: Pointer; ExceptObject: Pointer);
  end;
  JmpInstruction =
  packed record
    opCode:   Byte;
    distance: Longint;
  end;
  TExcDescEntry =
  record
    vTable:  Pointer;
    handler: Pointer;
  end;
  PExcDesc = ^TExcDesc;
  TExcDesc =
  packed record

    jmp: JmpInstruction;

    case Integer of
    0:      (instructions: array [0..0] of Byte);
    1{...}: (cnt: Integer; excTab: array [0..0{cnt-1}] of TExcDescEntry);
  end;
  PExcFrame = ^TExcFrame;
  TExcFrame = record
    next: PExcFrame;
    desc: PExcDesc;
    hEBP: Pointer;
    case Integer of
    0:  ( );
    1:  ( ConstructedObject: Pointer );
    2:  ( SelfOfMethod: Pointer );
  end;
  PRaiseFrame = ^TRaiseFrame;
  TRaiseFrame = packed record
    NextRaise: PRaiseFrame;
    ExceptAddr: Pointer;
    ExceptObject: TObject;
    ExceptionRecord: PExceptionRecord;
  end;
const
  cUnwinding          = 2;
  cUnwindingForExit   = 4;
  cUnwindInProgress   = cUnwinding or cUnwindingForExit;
  cDelphiException    = $0EEDFADE;
  cCppException       = $0EEFFACE;
  EXCEPTION_CONTINUE_SEARCH    = 0;
var
  dep_008F202C: Byte;           { DebugHook }
  JITEnable: Byte platform = 0; { System.JITEnable: 1 = UnhandledExceptionFilter for non-Delphi exceptions, 2 = for all }
  dep_008FD010: Pointer;        { ExceptObjProc }
  dep_008FD018: Pointer;        { RtlUnwindProc }
procedure dep_004044A4;         { _FpuInit }
procedure dep_00404980;         { NotifyNonDelphiException }
procedure dep_004049D0;         { NotifyAnyExcept }
procedure dep_00404D1C;         { _HandleFinally }
procedure dep_00404574;         { TObject.Free }
function dep_00401338(ExceptionInfo: Pointer): Longint; stdcall;   { kernel32.UnhandledExceptionFilter }
procedure       _HandleAnyException;
implementation
procedure dep_004044A4;
begin
end;
procedure dep_00404980;
begin
end;
procedure dep_004049D0;
begin
end;
procedure dep_00404D1C;
begin
end;
procedure dep_00404574;
begin
end;
function dep_00401338(ExceptionInfo: Pointer): Longint; stdcall;
begin
  Result := 0;
end;

procedure       _HandleAnyException;
asm
        { ->    [ESP+ 4] excPtr: PExceptionRecord       }
        {       [ESP+ 8] errPtr: PExcFrame              }
        {       [ESP+12] ctxPtr: Pointer                }
        {       [ESP+16] dspPtr: Pointer                }
        { <-    EAX return value - always one   }

        MOV     EAX,[ESP+4]
        TEST    [EAX].TExceptionRecord.ExceptionFlags,cUnwindInProgress
        JNE     @@exit

        CMP     [EAX].TExceptionRecord.ExceptionCode,cDelphiException
        MOV     EDX,[EAX].TExceptionRecord.ExceptObject
        MOV     ECX,[EAX].TExceptionRecord.ExceptAddr
        JE      @@DelphiException
        CLD
        CALL    dep_004044A4
        MOV     EDX,dep_008FD010
        TEST    EDX,EDX
        JE      @@exit
        CALL    EDX
        TEST    EAX,EAX
        JE      @@exit
        MOV     EDX,[ESP+12]
        MOV     ECX,[ESP+4]
        CMP     [ECX].TExceptionRecord.ExceptionCode,cCppException
        JE      @@CppException
        CALL    dep_00404980
        CMP     BYTE PTR JITEnable,0
        JBE     @@CppException
        CMP     BYTE PTR dep_008F202C,0
        JA      @@CppException                     // Do not JIT if debugging
        LEA     ECX,[ESP+4]
        PUSH    EAX
        PUSH    ECX
        CALL    dep_00401338
        CMP     EAX,EXCEPTION_CONTINUE_SEARCH
        POP     EAX
        JE      @@exit
        MOV     EDX,EAX
        MOV     EAX,[ESP+4]
        MOV     ECX,[EAX].TExceptionRecord.ExceptionAddress
        JMP     @@GoUnwind
@@CppException:
        MOV     EDX,EAX
        MOV     EAX,[ESP+4]
        MOV     ECX,[EAX].TExceptionRecord.ExceptionAddress

@@DelphiException:
        CMP     BYTE PTR JITEnable,1
        JBE     @@GoUnwind
        CMP     BYTE PTR dep_008F202C,0                { Do not JIT if debugging }
        JA      @@GoUnwind
        PUSH    EAX
        LEA     EAX,[ESP+8]
        PUSH    EDX
        PUSH    ECX
        PUSH    EAX
        CALL    dep_00401338
        CMP     EAX,EXCEPTION_CONTINUE_SEARCH
        POP     ECX
        POP     EDX
        POP     EAX
        JE      @@exit

@@GoUnwind:
        OR      [EAX].TExceptionRecord.ExceptionFlags,cUnwinding

        PUSH    EBX
        XOR     EBX,EBX
        PUSH    ESI
        PUSH    EDI
        PUSH    EBP

        MOV     EBX,FS:[EBX]
        PUSH    EBX                     { Save pointer to topmost frame }
        PUSH    EAX                     { Save OS exception pointer     }
        PUSH    EDX                     { Save exception object         }
        PUSH    ECX                     { Save exception address        }

        MOV     EDX,[ESP+8+8*4]

        PUSH    0
        PUSH    EAX
        PUSH    offset @@returnAddress
        PUSH    EDX
        CALL    dep_008FD018
@@returnAddress:

        MOV     EDI,[ESP+8+8*4]

  {       Make the RaiseList entry on the stack }

        CALL    SysInit.@GetTLS
        PUSH    [EAX].dep_0090D000
        MOV     [EAX].dep_0090D000,ESP

        MOV     EBP,[EDI].TExcFrame.hEBP
        MOV     EBX,[EDI].TExcFrame.desc
        MOV     [EDI].TExcFrame.desc,offset @@exceptFinally

        ADD     EBX,TExcDesc.instructions
        CALL    dep_004049D0
        JMP     EBX

@@exceptFinally:
        JMP     dep_00404D1C

@@destroyExcept:
        {       we come here if an exception handler has thrown yet another exception }
        {       we need to destroy the exception object and pop the raise list. }

        CALL    SysInit.@GetTLS
        MOV     ECX,[EAX].dep_0090D000
        MOV     EDX,[ECX].TRaiseFrame.NextRaise
        MOV     [EAX].dep_0090D000,EDX

        MOV     EAX,[ECX].TRaiseFrame.ExceptObject
        JMP     dep_00404574

@@exit:
        MOV     EAX,1
end;
end.
