unit XDScriptSteamAPP;

interface

type
  TCallbackSlots = array[0..144] of Pointer;
  PCallbackSlots = ^TCallbackSlots;
  PCallbackList = ^TCallbackList;
  TCallbackList = record
    BorrowedPrefix: array[0..$23] of Byte;
    Entries: PCallbackSlots;
  end;
  PCallbacksManager = ^TCallbacksManager;
  TCallbacksManager = record
    BorrowedPrefix: array[0..$27F] of Byte;
    Handlers: PCallbackList;
  end;

var Manager: PCallbacksManager;

procedure OnCallback000(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback001(Arg1: LongWord); cdecl;
procedure OnCallback002(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: Int64; Arg7: LongWord); cdecl;
procedure OnCallback003(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback004(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback005(Arg1: LongWord); cdecl;
procedure OnCallback007(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback009(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback010(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback011(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback012(Arg1: LongWord); cdecl;
procedure OnSteamServersConnected; cdecl;
procedure OnSteamServerConnectFailure(Arg1: LongWord); cdecl;
procedure OnSteamServersDisconnected(Arg1: LongWord); cdecl;
procedure OnCallback016(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback017(Arg1: LongWord); cdecl;
procedure OnCallback018(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback019(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback020(Arg1: LongWord); cdecl;
procedure OnCallback021(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback023(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
procedure OnCallback024(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback025(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback026(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback027(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
procedure OnCallback028(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback029(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback030(Arg1: LongWord); cdecl;
procedure OnCallback031(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback032(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback033(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback034(Arg1: LongWord); cdecl;
procedure OnCallback035(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
procedure OnCallback036(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback037(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback038(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback039(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
procedure OnCallback040(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback041(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback042(Arg1: LongWord); cdecl;
procedure OnCallback043(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback044(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback045(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback046(Arg1: LongWord); cdecl;
procedure OnUserStatsReceived(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnUserStatsStored(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback050(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback051(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback052(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
procedure OnCallback053(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnUserStatsUnloaded(Arg1: LongWord); cdecl;
procedure OnCallback056(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback057(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback058(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback059(Arg1: LongWord); cdecl;
procedure OnCallback060(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback062; cdecl;
procedure OnCallback063(Arg1: LongWord); cdecl;
procedure OnCallback064(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback065(Arg1: LongWord; Arg2: LongWord; Arg3: Int64; Arg4: LongWord); cdecl;
procedure OnCallback066(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback067(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback069(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback070(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback072(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback073(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback075(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback077(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback078(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback082(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
procedure OnCallback083(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback084(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback085(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback086(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback087(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback089(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback091(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback092(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback093(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback094; cdecl;
procedure OnCallback095(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback096(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback097(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback098(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback099(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback101(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback102(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback103(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback104(Arg1: LongWord); cdecl;
procedure OnCallback105(Arg1: LongWord); cdecl;
procedure OnCallback106; cdecl;
procedure OnCallback107(Arg1: LongWord); cdecl;
procedure OnCallback108; cdecl;
procedure OnCallback109; cdecl;
procedure OnCallback110; cdecl;
procedure OnCallback111; cdecl;
procedure OnCallback112; cdecl;
procedure OnCallback113; cdecl;
procedure OnCallback114; cdecl;
procedure OnCallback115; cdecl;
procedure OnCallback116(Arg1: LongWord); cdecl;
procedure OnCallback117(Arg1: LongWord); cdecl;
procedure OnCallback118(Arg1: LongWord); cdecl;
procedure OnCallback119(Arg1: LongWord); cdecl;
procedure OnCallback120(Arg1: LongWord); cdecl;
procedure OnCallback121; cdecl;
procedure OnCallback122(Arg1: LongWord); cdecl;
procedure OnCallback123(Arg1: LongWord); cdecl;
procedure OnCallback124; cdecl;
procedure OnCallback125(Arg1: LongWord); cdecl;
procedure OnCallback126(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback127(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback128(Arg1: LongWord); cdecl;
procedure OnCallback130(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback131(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback132(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback133(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback135(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback136(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback137(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback138(Arg1: LongWord); cdecl;
procedure OnCallback139(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback140(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback141(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback142(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback144(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;

implementation

procedure Dispatch(Handler: Pointer; const Args: array of Pointer);
begin
end;

procedure OnCallback000(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[0] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Dispatch(Manager^.Handlers^.Entries^[0], Args);
    Args := nil;
  end;
end;

procedure OnCallback001(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[1] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[1], Args);
    Args := nil;
  end;
end;

procedure OnCallback002(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: Int64; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[2] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    Dispatch(Manager^.Handlers^.Entries^[2], Args);
    Args := nil;
  end;
end;

procedure OnCallback003(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[3] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[3], Args);
    Args := nil;
  end;
end;

procedure OnCallback004(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[4] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[4], Args);
    Args := nil;
  end;
end;

procedure OnCallback005(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[5] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[5], Args);
    Args := nil;
  end;
end;

procedure OnCallback007(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[7] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[7], Args);
    Args := nil;
  end;
end;

procedure OnCallback009(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[9] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[9], Args);
    Args := nil;
  end;
end;

procedure OnCallback010(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[10] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[10], Args);
    Args := nil;
  end;
end;

procedure OnCallback011(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[11] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[11], Args);
    Args := nil;
  end;
end;

procedure OnCallback012(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[12] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[12], Args);
    Args := nil;
  end;
end;

procedure OnSteamServersConnected; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[13] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[13], Args);
  end;
end;

procedure OnSteamServerConnectFailure(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[14] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[14], Args);
    Args := nil;
  end;
end;

procedure OnSteamServersDisconnected(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[15] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[15], Args);
    Args := nil;
  end;
end;

procedure OnCallback016(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[16] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Dispatch(Manager^.Handlers^.Entries^[16], Args);
    Args := nil;
  end;
end;

procedure OnCallback017(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[17] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[17], Args);
    Args := nil;
  end;
end;

procedure OnCallback018(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[18] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[18], Args);
    Args := nil;
  end;
end;

procedure OnCallback019(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[19] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[19], Args);
    Args := nil;
  end;
end;

procedure OnCallback020(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[20] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[20], Args);
    Args := nil;
  end;
end;

procedure OnCallback021(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[21] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[21], Args);
    Args := nil;
  end;
end;

procedure OnCallback023(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[23] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    Dispatch(Manager^.Handlers^.Entries^[23], Args);
    Args := nil;
  end;
end;

procedure OnCallback024(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[24] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[24], Args);
    Args := nil;
  end;
end;

procedure OnCallback025(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[25] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[25], Args);
    Args := nil;
  end;
end;

procedure OnCallback026(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[26] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[26], Args);
    Args := nil;
  end;
end;

procedure OnCallback027(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[27] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[27], Args);
    Args := nil;
  end;
end;

procedure OnCallback028(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[28] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[28], Args);
    Args := nil;
  end;
end;

procedure OnCallback029(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[29] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[29], Args);
    Args := nil;
  end;
end;

procedure OnCallback030(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[30] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[30], Args);
    Args := nil;
  end;
end;

procedure OnCallback031(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[31] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[31], Args);
    Args := nil;
  end;
end;

procedure OnCallback032(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[32] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[32], Args);
    Args := nil;
  end;
end;

procedure OnCallback033(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[33] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[33], Args);
    Args := nil;
  end;
end;

procedure OnCallback034(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[34] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[34], Args);
    Args := nil;
  end;
end;

procedure OnCallback035(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[35] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    Dispatch(Manager^.Handlers^.Entries^[35], Args);
    Args := nil;
  end;
end;

procedure OnCallback036(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[36] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[36], Args);
    Args := nil;
  end;
end;

procedure OnCallback037(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[37] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[37], Args);
    Args := nil;
  end;
end;

procedure OnCallback038(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[38] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[38], Args);
    Args := nil;
  end;
end;

procedure OnCallback039(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[39] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[39], Args);
    Args := nil;
  end;
end;

procedure OnCallback040(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[40] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[40], Args);
    Args := nil;
  end;
end;

procedure OnCallback041(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[41] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[41], Args);
    Args := nil;
  end;
end;

procedure OnCallback042(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[42] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[42], Args);
    Args := nil;
  end;
end;

procedure OnCallback043(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[43] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[43], Args);
    Args := nil;
  end;
end;

procedure OnCallback044(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[44] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[44], Args);
    Args := nil;
  end;
end;

procedure OnCallback045(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[45] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[45], Args);
    Args := nil;
  end;
end;

procedure OnCallback046(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[46] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[46], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsReceived(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[47] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[47], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsStored(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[48] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[48], Args);
    Args := nil;
  end;
end;

procedure OnCallback050(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[50] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[50], Args);
    Args := nil;
  end;
end;

procedure OnCallback051(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[51] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[51], Args);
    Args := nil;
  end;
end;

procedure OnCallback052(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[52] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Dispatch(Manager^.Handlers^.Entries^[52], Args);
    Args := nil;
  end;
end;

procedure OnCallback053(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[53] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[53], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsUnloaded(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[54] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[54], Args);
    Args := nil;
  end;
end;

procedure OnCallback056(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[56] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[56], Args);
    Args := nil;
  end;
end;

procedure OnCallback057(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[57] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[57], Args);
    Args := nil;
  end;
end;

procedure OnCallback058(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[58] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[58], Args);
    Args := nil;
  end;
end;

procedure OnCallback059(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[59] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[59], Args);
    Args := nil;
  end;
end;

procedure OnCallback060(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[60] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[60], Args);
    Args := nil;
  end;
end;

procedure OnCallback062; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[62] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[62], Args);
  end;
end;

procedure OnCallback063(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[63] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[63], Args);
    Args := nil;
  end;
end;

procedure OnCallback064(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[64] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[64], Args);
    Args := nil;
  end;
end;

procedure OnCallback065(Arg1: LongWord; Arg2: LongWord; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[65] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[65], Args);
    Args := nil;
  end;
end;

procedure OnCallback066(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[66] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[66], Args);
    Args := nil;
  end;
end;

procedure OnCallback067(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[67] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[67], Args);
    Args := nil;
  end;
end;

procedure OnCallback069(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[69] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[69], Args);
    Args := nil;
  end;
end;

procedure OnCallback070(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[70] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[70], Args);
    Args := nil;
  end;
end;

procedure OnCallback072(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[72] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[72], Args);
    Args := nil;
  end;
end;

procedure OnCallback073(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[73] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[73], Args);
    Args := nil;
  end;
end;

procedure OnCallback075(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[75] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[75], Args);
    Args := nil;
  end;
end;

procedure OnCallback077(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[77] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[77], Args);
    Args := nil;
  end;
end;

procedure OnCallback078(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[78] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[78], Args);
    Args := nil;
  end;
end;

procedure OnCallback082(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[82] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Dispatch(Manager^.Handlers^.Entries^[82], Args);
    Args := nil;
  end;
end;

procedure OnCallback083(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[83] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[83], Args);
    Args := nil;
  end;
end;

procedure OnCallback084(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[84] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[84], Args);
    Args := nil;
  end;
end;

procedure OnCallback085(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[85] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[85], Args);
    Args := nil;
  end;
end;

procedure OnCallback086(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[86] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[86], Args);
    Args := nil;
  end;
end;

procedure OnCallback087(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[87] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[87], Args);
    Args := nil;
  end;
end;

procedure OnCallback089(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[89] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[89], Args);
    Args := nil;
  end;
end;

procedure OnCallback091(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[91] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[91], Args);
    Args := nil;
  end;
end;

procedure OnCallback092(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[92] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[92], Args);
    Args := nil;
  end;
end;

procedure OnCallback093(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[93] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[93], Args);
    Args := nil;
  end;
end;

procedure OnCallback094; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[94] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[94], Args);
  end;
end;

procedure OnCallback095(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[95] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[95], Args);
    Args := nil;
  end;
end;

procedure OnCallback096(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[96] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[96], Args);
    Args := nil;
  end;
end;

procedure OnCallback097(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[97] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[97], Args);
    Args := nil;
  end;
end;

procedure OnCallback098(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[98] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[98], Args);
    Args := nil;
  end;
end;

procedure OnCallback099(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[99] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Dispatch(Manager^.Handlers^.Entries^[99], Args);
    Args := nil;
  end;
end;

procedure OnCallback101(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[101] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[101], Args);
    Args := nil;
  end;
end;

procedure OnCallback102(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[102] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[102], Args);
    Args := nil;
  end;
end;

procedure OnCallback103(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[103] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[103], Args);
    Args := nil;
  end;
end;

procedure OnCallback104(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[104] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[104], Args);
    Args := nil;
  end;
end;

procedure OnCallback105(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[105] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[105], Args);
    Args := nil;
  end;
end;

procedure OnCallback106; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[106] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[106], Args);
  end;
end;

procedure OnCallback107(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[107] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[107], Args);
    Args := nil;
  end;
end;

procedure OnCallback108; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[108] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[108], Args);
  end;
end;

procedure OnCallback109; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[109] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[109], Args);
  end;
end;

procedure OnCallback110; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[110] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[110], Args);
  end;
end;

procedure OnCallback111; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[111] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[111], Args);
  end;
end;

procedure OnCallback112; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[112] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[112], Args);
  end;
end;

procedure OnCallback113; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[113] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[113], Args);
  end;
end;

procedure OnCallback114; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[114] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[114], Args);
  end;
end;

procedure OnCallback115; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[115] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[115], Args);
  end;
end;

procedure OnCallback116(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[116] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[116], Args);
    Args := nil;
  end;
end;

procedure OnCallback117(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[117] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[117], Args);
    Args := nil;
  end;
end;

procedure OnCallback118(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[118] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[118], Args);
    Args := nil;
  end;
end;

procedure OnCallback119(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[119] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[119], Args);
    Args := nil;
  end;
end;

procedure OnCallback120(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[120] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[120], Args);
    Args := nil;
  end;
end;

procedure OnCallback121; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[121] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[121], Args);
  end;
end;

procedure OnCallback122(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[122] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[122], Args);
    Args := nil;
  end;
end;

procedure OnCallback123(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[123] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[123], Args);
    Args := nil;
  end;
end;

procedure OnCallback124; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[124] <> nil) then
  begin
    SetLength(Args, 0);
    Dispatch(Manager^.Handlers^.Entries^[124], Args);
  end;
end;

procedure OnCallback125(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[125] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[125], Args);
    Args := nil;
  end;
end;

procedure OnCallback126(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[126] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[126], Args);
    Args := nil;
  end;
end;

procedure OnCallback127(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[127] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[127], Args);
    Args := nil;
  end;
end;

procedure OnCallback128(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[128] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[128], Args);
    Args := nil;
  end;
end;

procedure OnCallback130(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[130] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[130], Args);
    Args := nil;
  end;
end;

procedure OnCallback131(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[131] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[131], Args);
    Args := nil;
  end;
end;

procedure OnCallback132(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[132] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[132], Args);
    Args := nil;
  end;
end;

procedure OnCallback133(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[133] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[133], Args);
    Args := nil;
  end;
end;

procedure OnCallback135(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[135] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[135], Args);
    Args := nil;
  end;
end;

procedure OnCallback136(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[136] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[136], Args);
    Args := nil;
  end;
end;

procedure OnCallback137(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[137] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Dispatch(Manager^.Handlers^.Entries^[137], Args);
    Args := nil;
  end;
end;

procedure OnCallback138(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[138] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    Dispatch(Manager^.Handlers^.Entries^[138], Args);
    Args := nil;
  end;
end;

procedure OnCallback139(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[139] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[139], Args);
    Args := nil;
  end;
end;

procedure OnCallback140(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[140] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Dispatch(Manager^.Handlers^.Entries^[140], Args);
    Args := nil;
  end;
end;

procedure OnCallback141(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[141] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[141], Args);
    Args := nil;
  end;
end;

procedure OnCallback142(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[142] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[142], Args);
    Args := nil;
  end;
end;

procedure OnCallback144(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager^.Handlers^.Entries^[144] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Dispatch(Manager^.Handlers^.Entries^[144], Args);
    Args := nil;
  end;
end;

end.
