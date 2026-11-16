library CaptureCoreProbe;
{ Compile/static-inspection carrier only. No initialization hook or VEH install. }
uses Windows, CaptureCore, DiagnosticsABI;
function CaptureDescriptorSize: LongWord; stdcall;
begin Result := SizeOf(TC3DiagCaptureV1) end;
function ContextPointerOffset: LongWord; stdcall;
var H: TC3DiagCaptureV1;
begin Result := LongWord(@H.ContextData)-LongWord(@H) end;
function SequenceHighOffset: LongWord; stdcall;
var H: TC3DiagCaptureV1;
begin Result := LongWord(@H.SequenceHi)-LongWord(@H) end;
function ContextPrefixSize: LongWord; stdcall;
begin Result := SizeOf(TContext) end;
function ContextEipOffset: LongWord; stdcall;
var C: TContext;
begin Result := LongWord(@C.Eip)-LongWord(@C) end;
exports CoreConfigure, CoreCapture, CoreDrain, CoreStop, CoreDropped,
        CaptureDescriptorSize, ContextPointerOffset, SequenceHighOffset,
        ContextPrefixSize, ContextEipOffset;
begin
end.
