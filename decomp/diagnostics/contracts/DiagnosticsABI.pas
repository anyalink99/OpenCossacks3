unit DiagnosticsABI;
{ New diagnostic x86 ABI. This unit installs no native objects or hooks. }
interface
const
  C3DiagVersion = 1;
  C3DiagOK = 0;
  C3DiagUnsupported = 1;
  C3DiagInvalid = 2;
  C3DiagNotReady = 3;
  C3DiagFull = 4;
  C3DiagIOError = 5;
  C3DiagSourceMap = 1;
  C3DiagGeneration = 2;
type
  PC3DiagCaptureV1 = ^TC3DiagCaptureV1;
  TC3DiagCaptureV1 = packed record
    Size, Version, ThreadId: LongWord;
    ExceptionCode, ExceptionFlags, ExceptionAddress: LongWord;
    ParameterCount: LongWord;
    Parameters: array[0..14] of LongWord;
    ContextData: Pointer;
    ContextSize: LongWord;
    StackAddress: LongWord;
    StackData: Pointer;
    StackSize: LongWord;
    SequenceLo, SequenceHi: LongWord;
  end;
  TC3DiagInitializeV1 = function(ConfigData: Pointer; ConfigBytes: LongWord): LongWord; stdcall;
  TC3DiagSubmitV1 = function(Kind: LongWord; Data: Pointer; Bytes: LongWord): LongWord; stdcall;
  TC3DiagCaptureProcV1 = function(Data: PC3DiagCaptureV1): LongWord; stdcall;
  TC3DiagCloseV1 = function: LongWord; stdcall;
implementation
end.
