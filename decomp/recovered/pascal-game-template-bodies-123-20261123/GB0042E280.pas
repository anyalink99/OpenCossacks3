//SYM TThread.Suspend
unit GB0042E280;
interface
type
  TThread = class(TObject)
    FHandle: LongWord;
    FThreadID: LongWord;
    FCreateSuspended: Boolean;
    FTerminated: Boolean;
    FSuspended: Boolean;
    procedure dep_0042E058(Success: Boolean);
    procedure Suspend;
  end;
function dep_00408434(hThread: LongWord): LongWord; stdcall;
implementation
function dep_00408434(hThread: LongWord): LongWord; stdcall; begin Result := 0; end;
procedure TThread.dep_0042E058(Success: Boolean); begin end;
procedure TThread.Suspend;
var
  OldSuspend: Boolean;
begin
  OldSuspend := FSuspended;
  try
    FSuspended := True;
    dep_0042E058(Integer(dep_00408434(FHandle)) >= 0);
  except
    FSuspended := OldSuspend;
    raise;
  end;
end;
end.
