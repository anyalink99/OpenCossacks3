unit GB00408F78_V1;
interface
type
  THandle = LongWord;
  BOOL = LongBool;
function dep_0040833C(Mem: Pointer): THandle; stdcall;
function dep_00408354(hMem: THandle): BOOL; stdcall;
function dep_0040832C(hMem: THandle): THandle; stdcall;
function GlobalFreePtr(P: Pointer): THandle;
implementation
function dep_0040833C(Mem: Pointer): THandle; stdcall;
begin
  Result := 0;
end;
function dep_00408354(hMem: THandle): BOOL; stdcall;
begin
  Result := False;
end;
function dep_0040832C(hMem: THandle): THandle; stdcall;
begin
  Result := 0;
end;

function GlobalFreePtr(P: Pointer): THandle; assembler;
asm
        PUSH    EAX
        CALL    dep_0040833C
        PUSH    EAX
        PUSH    EAX
        CALL    dep_00408354
        CALL    dep_0040832C
end;
end.
