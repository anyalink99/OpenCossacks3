unit GB00605FD0;
interface
var dep_009043F8: LongWord; dep_009043FC, dep_00904400, dep_00904404, dep_00904408, dep_0090440C, dep_00904410, dep_00904414, dep_00904418, dep_0090441C, dep_00904420, dep_00904424, dep_00904428, dep_0090442C, dep_00904430, dep_00904434, dep_00904438: Pointer;
function dep_004082B4(Name: PChar): LongWord; stdcall;
function dep_004082BC(H: LongWord; Name: PChar): Pointer; stdcall;
function sub_00605FD0: Boolean;
implementation
function dep_004082B4(Name: PChar): LongWord; stdcall; begin Result := 0; end;
function dep_004082BC(H: LongWord; Name: PChar): Pointer; stdcall; begin Result := nil; end;
function sub_00605FD0: Boolean;
begin
  if dep_009043F8 = 0 then begin
    dep_009043F8 := dep_004082B4('kernel32.dll');
    if dep_009043F8 <> 0 then begin
      dep_009043FC := dep_004082BC(dep_009043F8, 'CreateToolhelp32Snapshot');
      dep_00904400 := dep_004082BC(dep_009043F8, 'Heap32ListFirst');
      dep_00904404 := dep_004082BC(dep_009043F8, 'Heap32ListNext');
      dep_00904408 := dep_004082BC(dep_009043F8, 'Heap32First');
      dep_0090440C := dep_004082BC(dep_009043F8, 'Heap32Next');
      dep_00904410 := dep_004082BC(dep_009043F8, 'Toolhelp32ReadProcessMemory');
      dep_00904414 := dep_004082BC(dep_009043F8, 'Process32First');
      dep_00904418 := dep_004082BC(dep_009043F8, 'Process32Next');
      dep_0090441C := dep_004082BC(dep_009043F8, 'Process32FirstW');
      dep_00904420 := dep_004082BC(dep_009043F8, 'Process32NextW');
      dep_00904424 := dep_004082BC(dep_009043F8, 'Thread32First');
      dep_00904428 := dep_004082BC(dep_009043F8, 'Thread32Next');
      dep_0090442C := dep_004082BC(dep_009043F8, 'Module32First');
      dep_00904430 := dep_004082BC(dep_009043F8, 'Module32Next');
      dep_00904434 := dep_004082BC(dep_009043F8, 'Module32FirstW');
      dep_00904438 := dep_004082BC(dep_009043F8, 'Module32NextW');
    end;
  end;
  Result := (dep_009043F8 <> 0) and (dep_009043FC <> nil);
end;
end.
