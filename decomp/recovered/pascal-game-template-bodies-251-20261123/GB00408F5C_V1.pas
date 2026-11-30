unit GB00408F5C_V1;
interface
type
  THandle = LongWord;
  BOOL = LongBool;
function dep_0040833C(Mem: Pointer): THandle; stdcall;
function dep_00408354(hMem: THandle): BOOL; stdcall;
function dep_0040834C(hMem: THandle; dwBytes: Cardinal; uFlags: Cardinal): THandle; stdcall;
function dep_00408334(hMem: THandle): Pointer; stdcall;
function GlobalReAllocPtr(P: Pointer; Bytes: Longint;
  Flags: Integer): Pointer;
implementation
function dep_0040833C(Mem: Pointer): THandle; stdcall;
begin
  Result := 0;
end;
function dep_00408354(hMem: THandle): BOOL; stdcall;
begin
  Result := False;
end;
function dep_0040834C(hMem: THandle; dwBytes: Cardinal; uFlags: Cardinal): THandle; stdcall;
begin
  Result := 0;
end;
function dep_00408334(hMem: THandle): Pointer; stdcall;
begin
  Result := nil;
end;

function GlobalReAllocPtr(P: Pointer; Bytes: Longint;
  Flags: Integer): Pointer; assembler;
asm
        PUSH    ECX
        PUSH    EDX
        PUSH    EAX
        CALL    dep_0040833C
        PUSH    EAX
        PUSH    EAX
        CALL    dep_00408354
        CALL    dep_0040834C
        PUSH    EAX
        CALL    dep_00408334
end;
end.
