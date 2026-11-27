unit GB004053B4b;
interface
type
  TThreadFunc = function(Parameter: Pointer): Integer;
  PThreadRec = ^TThreadRec;
  TThreadRec = record Func: TThreadFunc; Parameter: Pointer; end;
function BeginThread(SecurityAttributes: Pointer; StackSize: LongWord; ThreadFunc: TThreadFunc; Parameter: Pointer; CreationFlags: LongWord; var ThreadId: LongWord): Integer;
function dep_00401350(lpThreadAttributes: Pointer; dwStackSize: LongWord; lpStartAddress: Pointer; lpParameter: Pointer; dwCreationFlags: LongWord; var lpThreadId: LongWord): Integer; stdcall;
function dep_0040537C(Parameter: Pointer): Integer; stdcall;
var dep_008FD04D: Boolean;
implementation
function dep_00401350(lpThreadAttributes: Pointer; dwStackSize: LongWord; lpStartAddress: Pointer; lpParameter: Pointer; dwCreationFlags: LongWord; var lpThreadId: LongWord): Integer; stdcall; begin Result := 0; end;
function dep_0040537C(Parameter: Pointer): Integer; stdcall; begin Result := 0; end;
function BeginThread(SecurityAttributes: Pointer; StackSize: LongWord; ThreadFunc: TThreadFunc; Parameter: Pointer; CreationFlags: LongWord; var ThreadId: LongWord): Integer;
var
  P: PThreadRec;
begin
  New(P);
  P.Func := ThreadFunc;
  P.Parameter := Parameter;
  dep_008FD04D := TRUE;
  Result := dep_00401350(SecurityAttributes, StackSize, Pointer(Integer(@dep_0040537C) * 1), P, CreationFlags, ThreadID);
end;
end.
