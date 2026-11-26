unit GB00408154;
interface
function dep_0040814C(lpMutexAttributes: Pointer; bInitialOwner: Integer; lpName: PAnsiChar): LongWord; stdcall;
function sub_00408154(lpMutexAttributes: Pointer; bInitialOwner: LongBool; lpName: PAnsiChar): LongWord; stdcall;
implementation
function dep_0040814C(lpMutexAttributes: Pointer; bInitialOwner: Integer; lpName: PAnsiChar): LongWord; stdcall; begin Result := 0; end;
function sub_00408154(lpMutexAttributes: Pointer; bInitialOwner: LongBool; lpName: PAnsiChar): LongWord; stdcall;
begin
  Result := dep_0040814C(lpMutexAttributes, Integer(Boolean(bInitialOwner)), lpName);
end;
end.
