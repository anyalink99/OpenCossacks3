{$H+,I-,R-,O+,W-}
unit GB00402FD0_S71;
interface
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
  PRaiseFrame = ^TRaiseFrame;
  TRaiseFrame = packed record
    NextRaise: PRaiseFrame;
    ExceptAddr: Pointer;
    ExceptObject: TObject;
    ExceptionRecord: PExceptionRecord;
  end;
threadvar
  dep_0090D000: pointer;
function AcquireExceptionObject: Pointer;
implementation
function AcquireExceptionObject: Pointer;
begin
  if dep_0090D000 <> nil then
  begin
    Result := PRaiseFrame(dep_0090D000)^.ExceptObject;
    PRaiseFrame(dep_0090D000)^.ExceptObject := nil;
  end
  else
    Result := nil;
end;
end.
