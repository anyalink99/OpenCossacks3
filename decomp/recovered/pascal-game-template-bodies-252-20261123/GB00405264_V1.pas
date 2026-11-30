{$H+,I-,R-,O+,W-}
unit GB00405264_V1;
interface
var
  dep_008FD638: TInitContext;
  dep_008FD028: procedure; { ExitProcessProc }
  dep_008F2000: Integer = 0;    { ExitCode }
  dep_008FD048: Pointer;        { ExitProc }
  dep_008F2004: Pointer = nil; { ErrorAddr }
procedure dep_0040514C;
procedure dep_004051D8;
procedure dep_00404FA0;
procedure dep_00407598(LibModule: PLibModule);
function dep_00401380(ModuleHandle: Longint): LongBool; stdcall;
procedure dep_00404F78;
procedure dep_004051A8;
procedure dep_00401360(ExitCode: Integer); stdcall;
procedure _Halt0;
implementation
procedure dep_0040514C;
begin
end;
procedure dep_004051D8;
begin
end;
procedure dep_00404FA0;
begin
end;
procedure dep_00407598(LibModule: PLibModule);
begin
end;
function dep_00401380(ModuleHandle: Longint): LongBool; stdcall;
begin
  Result := False;
end;
procedure dep_00404F78;
begin
end;
procedure dep_004051A8;
begin
end;
procedure dep_00401360(ExitCode: Integer); stdcall;
begin
end;

procedure _Halt0;
var
  P: procedure;
begin
  if dep_008FD638.DLLInitState = 0 then
    while dep_008FD048 <> nil do
    begin
      @P := dep_008FD048;
      dep_008FD048 := nil;
      P;
    end;

  { If there was some kind of runtime error, alert the user }

  if dep_008F2004 <> nil then
  begin
    dep_0040514C;
    dep_004051D8;
    dep_008F2004 := nil;
  end;

  { This loop exists because we might be nested in PackageLoad calls when }
  { Halt got called. We need to unwind these contexts.                    }

  while True do
  begin

    { If we are a library, and we are starting up fine, there are no units to finalize }

    if (dep_008FD638.DLLInitState = 2) and (dep_008F2000 = 0) then
      dep_008FD638.InitCount := 0;

    { Undo any unit initializations accomplished so far }

    dep_00404FA0;

    if (dep_008FD638.DLLInitState <= 1) or (dep_008F2000 <> 0) then
    begin
      if dep_008FD638.Module <> nil then
        with dep_008FD638 do
        begin
          dep_00407598(Module);
          if (Module.ResInstance <> Module.Instance) and (Module.ResInstance <> 0) then
            dep_00401380(Module.ResInstance);
        end;
    end;

    dep_00404F78;

    if dep_008FD638.DllInitState = 1 then
      dep_008FD638.ExitProcessTLS;

    if dep_008FD638.DllInitState <> 0 then
      dep_004051A8;

    if dep_008FD638.OuterContext = nil then
    begin
      {
        If an ExitProcessProc is set, we call it.  Note that at this
        point the RTL is completely shutdown.  The only thing this is used
        for right now is the proper semantic handling of signals under Linux.
      }
      if Assigned(dep_008FD028) then
        dep_008FD028;
      dep_00401360(dep_008F2000);
    end;

    dep_008FD638 := dep_008FD638.OuterContext^
  end;
end;
end.
