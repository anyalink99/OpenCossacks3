{$H+,I-,R-,O+,W-}
unit GB00402FA4_U71;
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
function ExceptAddr: Pointer;
implementation
function ExceptAddr: Pointer;
begin
  if dep_0090D000 <> nil then
    Result := PRaiseFrame(dep_0090D000)^.ExceptAddr
  else
    Result := nil;
end;
end.
