library D7SystemProbe;

procedure KeepAllocator(var Current, NewManager: TMemoryManager; var Active: Boolean);
begin
  GetMemoryManager(Current);
  SetMemoryManager(NewManager);
  Active := IsMemoryManagerSet;
end;

procedure KeepModule(Handle: PLibModule; Short: TModuleUnloadProc;
  Wide: TModuleUnloadProcLW; Add: Boolean);
begin
  if Add then begin
    RegisterModule(Handle);
    AddModuleUnloadProc(Short);
    AddModuleUnloadProc(Wide);
  end else begin
    RemoveModuleUnloadProc(Wide);
    RemoveModuleUnloadProc(Short);
    UnregisterModule(Handle);
  end;
end;

function KeepHeap: THeapStatus;
begin
  Result := GetHeapStatus;
end;

function KeepText(const ANSI: string; const W: WideString; Id: PResStringRec;
  Code: Word; const Path: string): string;
var
  F: TextFile;
  F64: File;
begin
  Set8087CW(Code);
  Result := UTF8Encode(UTF8Decode(ANSI) + W) + LoadResString(Id);
  AssignFile(F, Path);
  Reset(F);
  ReadLn(F, Result);
  CloseFile(F);
  Rewrite(F);
  WriteLn(F, Result, Get8087CW);
  Flush(F);
  CloseFile(F);
  AssignFile(F64, Path);
  Reset(F64, 1);
  Seek(F64, FileSize(F64));
  Truncate(F64);
  CloseFile(F64);
end;

exports KeepAllocator, KeepModule, KeepHeap, KeepText;
begin
end.
