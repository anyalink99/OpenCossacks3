unit GB00408F4C_V1;
interface
type
  THandle = LongWord;
function dep_00408314(uFlags: Cardinal; dwBytes: Cardinal): THandle; stdcall;
function dep_00408334(hMem: THandle): Pointer; stdcall;
function GlobalAllocPtr(Flags: Integer; Bytes: Longint): Pointer;
implementation
function dep_00408314(uFlags: Cardinal; dwBytes: Cardinal): THandle; stdcall;
begin
  Result := 0;
end;
function dep_00408334(hMem: THandle): Pointer; stdcall;
begin
  Result := nil;
end;

function GlobalAllocPtr(Flags: Integer; Bytes: Longint): Pointer; assembler;
asm
        PUSH    EDX
        PUSH    EAX
        CALL    dep_00408314
        PUSH    EAX
        CALL    dep_00408334
end;
end.
