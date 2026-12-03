unit XDScriptSteamAPP;

{ Steam callback adapters of TSteamCallbacksManager: the 145 cdecl entry points that the manager installs in
  callback-table order, each forwarding the addresses of its arguments to the script handler of its slot; then the
  manager's progress-function call (0x70444C) and its Workshop item update (0x705024), whose local dynamic arrays
  are the unit's anonymous types `.148` and `.149`. }

interface

uses Classes, SysUtils, OSWMisc, OSWCadencer, OSWVectorLists, dsBase, OSWModLibrary, steamwraptypes,
  GC00705024_CL2;

type
  TArgumentBuffer128 = array[0..127] of Byte;
  TArgumentBuffer256 = array[0..255] of Byte;
  TArgumentBuffer64 = array[0..63] of Byte;
  TArgumentBuffer260 = array[0..259] of Byte;
  TArgumentBuffer400 = array[0..399] of Byte;
  TArgumentBuffer200 = array[0..199] of Byte;
  TArgumentRecord9776 = packed record Storage: array[0..9775] of Byte; end;
  TCallbackInt64Values = array[0..49] of Int64;
  TAchievementName = array[0..127] of AnsiChar;
  TArgumentText129 = array[0..128] of Char;
  TArgumentBuffer8000 = array[0..7999] of Byte;
  TArgumentText1025 = array[0..1024] of Char;
  TArgumentText260 = array[0..259] of Char;
  TArgumentText256 = array[0..255] of Char;

  { the mod event code passed to FOnModEvent }
  TModEventProc = procedure(Event: Byte) of object;

  { TSteamCallbacksManager (VMT 0x6F4224, size 0x2E4, TypeInfo unit XDScriptSteamAPP). Its other methods stay
    native and are not declared here; FScriptCallbacks holds the script handler of each callback slot. }
  TSteamCallbacksManager = class(TOSWCadenceAbleComponent)
  private
    FCallbacksChanged: Boolean;          { 030 }
    FCadencer: TOSWCadencer;             { 034 }
    FCallbacks: TSteamCallbacks;         { 038 }
    FDefaultCallbacks: TPtrList;         { 27C }
    FScriptCallbacks: TPtrList;          { 280 }
    FProgressFunc: TDSBaseObject;        { 284 }
    FPendingMod: TOSWModLib;             { 288 }
    FUpdatingMod: TOSWModLib;            { 28C }
    FUpdateHandle: UInt64;               { 290 }
    FInitialized: Boolean;               { 298 }
    FOnModEvent: TModEventProc;          { 2A0 }
    FUpdateStatus: EItemUpdateStatus;    { 2A8 }
    FBytesProcessed: UInt64;             { 2B0 }
    FBytesTotal: UInt64;                 { 2B8 }
    FCheckSubscriptions: Boolean;        { 2C0 }
    FInstalledCount: Integer;            { 2C4 }
    FSubscribedCount: Integer;           { 2C8 }
    FScript: TObject;                    { 2CC }
    FModEventFunc1: AnsiString;          { 2D0 }
    FModEventFunc2: AnsiString;          { 2D4 }
    FModEventFunc3: AnsiString;          { 2D8 }
    FModEventFunc4: AnsiString;          { 2DC }
    FModEventFunc5: AnsiString;          { 2E0 }
  public
    procedure sub_0070444C;
    procedure sub_00705024(AMod: TOSWModLib);
  end;

var Manager: TSteamCallbacksManager;

procedure OnCallback000(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback001(Arg1: LongWord); cdecl;
procedure OnCallback002(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: Int64; Arg7: LongWord); cdecl;
procedure OnCallback003(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback004(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback005(Arg1: LongWord); cdecl;
procedure OnCallback006(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord); cdecl;
procedure OnCallback007(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback008(Arg1: Int64; Arg2: LongWord; Arg3: TArgumentBuffer128); cdecl;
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
procedure OnCallback022(Arg1: TArgumentBuffer256); cdecl;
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
procedure OnUserAchievementStored(GameID: Int64; GroupAchievement: LongWord; Achievement: TAchievementName; CurrentProgress, MaxProgress: LongWord); cdecl;
procedure OnCallback050(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback051(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback052(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
procedure OnCallback053(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnUserStatsUnloaded(Arg1: LongWord); cdecl;
procedure OnCallback055(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback056(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback057(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback058(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback059(Arg1: LongWord); cdecl;
procedure OnCallback060(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback061(Arg1: LongWord; Arg2: LongWord; Arg3: TArgumentBuffer64); cdecl;
procedure OnCallback062; cdecl;
procedure OnCallback063(Arg1: LongWord); cdecl;
procedure OnCallback064(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback065(Arg1: LongWord; Arg2: LongWord; Arg3: Int64; Arg4: LongWord); cdecl;
procedure OnCallback066(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback067(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback068(Arg1: TArgumentBuffer260; Arg2: LongWord; Arg3: LongWord; Arg4: Int64; Arg5: LongWord); cdecl;
procedure OnCallback069(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback070(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback071(Arg1: LongWord; Arg2: Int64; Arg3: TArgumentBuffer260); cdecl;
procedure OnCallback072(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback073(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback074(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
procedure OnCallback075(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback076(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200); cdecl;
procedure OnCallback077(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback078(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback079(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentBuffer260; Arg6: LongWord); cdecl;
procedure OnCallback080(Arg1: LongWord; Arg2: Double; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentText129; Arg6: TArgumentBuffer8000; Arg7: Double; Arg8: Double; Arg9: Double; Arg10: LongWord; Arg11: LongWord; Arg12: LongWord; Arg13: LongWord; Arg14: TArgumentText1025; Arg15: LongWord; Arg16: TArgumentText260; Arg17: LongWord; Arg18: LongWord; Arg19: TArgumentText256; Arg20: LongWord; Arg21: LongWord); cdecl;
procedure OnCallback081(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200; Arg6: LongWord; Arg7: LongWord); cdecl;
procedure OnCallback082(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
procedure OnCallback083(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback084(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback085(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback086(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback087(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback088(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
procedure OnCallback089(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback090(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: TCallbackInt64Values; Arg6: TArgumentBuffer200); cdecl;
procedure OnCallback091(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback092(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback093(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback094; cdecl;
procedure OnCallback095(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback096(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback097(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback098(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback099(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback100(Arg1: TArgumentRecord9776; Arg2: LongWord); cdecl;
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
procedure OnCallback129(Arg1: TArgumentBuffer64; Arg2: TArgumentBuffer64); cdecl;
procedure OnCallback130(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback131(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback132(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback133(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback134(Arg1: Int64; Arg2: TArgumentBuffer256); cdecl;
procedure OnCallback135(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback136(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback137(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback138(Arg1: LongWord); cdecl;
procedure OnCallback139(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback140(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback141(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback142(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback143(Arg1: LongWord; Arg2: TArgumentBuffer400; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback144(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;

implementation

{ XDMScript: calls a compiled script routine with the addresses of its arguments }
procedure dep_007059F0(Handler: Pointer; const Args: array of Pointer);
begin
end;

{ debug: writes a line to the debug log }
function dep_008CEBEC(const Msg: AnsiString): AnsiString;
begin
  Result := '';
end;

procedure OnCallback000(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[0] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    dep_007059F0(Manager.FScriptCallbacks.List^[0], Args);
    Args := nil;
  end;
end;

procedure OnCallback001(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[1] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[1], Args);
    Args := nil;
  end;
end;

procedure OnCallback002(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: Int64; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[2] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    dep_007059F0(Manager.FScriptCallbacks.List^[2], Args);
    Args := nil;
  end;
end;

procedure OnCallback003(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[3] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[3], Args);
    Args := nil;
  end;
end;

procedure OnCallback004(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[4] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[4], Args);
    Args := nil;
  end;
end;

procedure OnCallback005(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[5] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[5], Args);
    Args := nil;
  end;
end;

procedure OnCallback006(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[6] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[6], Args);
    Args := nil;
  end;
end;

procedure OnCallback007(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[7] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[7], Args);
    Args := nil;
  end;
end;

procedure OnCallback008(Arg1: Int64; Arg2: LongWord; Arg3: TArgumentBuffer128); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[8] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[8], Args);
    Args := nil;
  end;
end;

procedure OnCallback009(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[9] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[9], Args);
    Args := nil;
  end;
end;

procedure OnCallback010(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[10] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[10], Args);
    Args := nil;
  end;
end;

procedure OnCallback011(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[11] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[11], Args);
    Args := nil;
  end;
end;

procedure OnCallback012(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[12] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[12], Args);
    Args := nil;
  end;
end;

procedure OnSteamServersConnected; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[13] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[13], Args);
  end;
end;

procedure OnSteamServerConnectFailure(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[14] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[14], Args);
    Args := nil;
  end;
end;

procedure OnSteamServersDisconnected(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[15] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[15], Args);
    Args := nil;
  end;
end;

procedure OnCallback016(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[16] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    dep_007059F0(Manager.FScriptCallbacks.List^[16], Args);
    Args := nil;
  end;
end;

procedure OnCallback017(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[17] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[17], Args);
    Args := nil;
  end;
end;

procedure OnCallback018(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[18] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[18], Args);
    Args := nil;
  end;
end;

procedure OnCallback019(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[19] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[19], Args);
    Args := nil;
  end;
end;

procedure OnCallback020(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[20] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[20], Args);
    Args := nil;
  end;
end;

procedure OnCallback021(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[21] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[21], Args);
    Args := nil;
  end;
end;

procedure OnCallback022(Arg1: TArgumentBuffer256); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[22] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[22], Args);
    Args := nil;
  end;
end;

procedure OnCallback023(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[23] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    dep_007059F0(Manager.FScriptCallbacks.List^[23], Args);
    Args := nil;
  end;
end;

procedure OnCallback024(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[24] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[24], Args);
    Args := nil;
  end;
end;

procedure OnCallback025(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[25] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[25], Args);
    Args := nil;
  end;
end;

procedure OnCallback026(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[26] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[26], Args);
    Args := nil;
  end;
end;

procedure OnCallback027(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[27] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[27], Args);
    Args := nil;
  end;
end;

procedure OnCallback028(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[28] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[28], Args);
    Args := nil;
  end;
end;

procedure OnCallback029(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[29] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[29], Args);
    Args := nil;
  end;
end;

procedure OnCallback030(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[30] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[30], Args);
    Args := nil;
  end;
end;

procedure OnCallback031(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[31] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[31], Args);
    Args := nil;
  end;
end;

procedure OnCallback032(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[32] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[32], Args);
    Args := nil;
  end;
end;

procedure OnCallback033(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[33] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[33], Args);
    Args := nil;
  end;
end;

procedure OnCallback034(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[34] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[34], Args);
    Args := nil;
  end;
end;

procedure OnCallback035(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[35] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    dep_007059F0(Manager.FScriptCallbacks.List^[35], Args);
    Args := nil;
  end;
end;

procedure OnCallback036(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[36] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[36], Args);
    Args := nil;
  end;
end;

procedure OnCallback037(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[37] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[37], Args);
    Args := nil;
  end;
end;

procedure OnCallback038(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[38] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[38], Args);
    Args := nil;
  end;
end;

procedure OnCallback039(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[39] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[39], Args);
    Args := nil;
  end;
end;

procedure OnCallback040(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[40] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[40], Args);
    Args := nil;
  end;
end;

procedure OnCallback041(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[41] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[41], Args);
    Args := nil;
  end;
end;

procedure OnCallback042(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[42] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[42], Args);
    Args := nil;
  end;
end;

procedure OnCallback043(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[43] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[43], Args);
    Args := nil;
  end;
end;

procedure OnCallback044(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[44] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[44], Args);
    Args := nil;
  end;
end;

procedure OnCallback045(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[45] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[45], Args);
    Args := nil;
  end;
end;

procedure OnCallback046(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[46] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[46], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsReceived(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[47] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[47], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsStored(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[48] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[48], Args);
    Args := nil;
  end;
end;

procedure OnUserAchievementStored(GameID: Int64; GroupAchievement: LongWord; Achievement: TAchievementName; CurrentProgress, MaxProgress: LongWord); cdecl;
var
  Name: AnsiString;
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[49] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @GameID;
    Args[1] := @GroupAchievement;
    Name := Achievement;
    Args[2] := @Name;
    Args[3] := @CurrentProgress;
    Args[4] := @MaxProgress;
    dep_007059F0(Manager.FScriptCallbacks.List^[49], Args);
    Args := nil;
  end;
end;

procedure OnCallback050(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[50] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[50], Args);
    Args := nil;
  end;
end;

procedure OnCallback051(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[51] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[51], Args);
    Args := nil;
  end;
end;

procedure OnCallback052(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[52] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    dep_007059F0(Manager.FScriptCallbacks.List^[52], Args);
    Args := nil;
  end;
end;

procedure OnCallback053(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[53] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[53], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsUnloaded(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[54] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[54], Args);
    Args := nil;
  end;
end;

procedure OnCallback055(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[55] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[55], Args);
    Args := nil;
  end;
end;

procedure OnCallback056(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[56] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[56], Args);
    Args := nil;
  end;
end;

procedure OnCallback057(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[57] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[57], Args);
    Args := nil;
  end;
end;

procedure OnCallback058(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[58] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[58], Args);
    Args := nil;
  end;
end;

procedure OnCallback059(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[59] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[59], Args);
    Args := nil;
  end;
end;

procedure OnCallback060(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[60] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[60], Args);
    Args := nil;
  end;
end;

procedure OnCallback061(Arg1: LongWord; Arg2: LongWord; Arg3: TArgumentBuffer64); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[61] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[61], Args);
    Args := nil;
  end;
end;

procedure OnCallback062; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[62] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[62], Args);
  end;
end;

procedure OnCallback063(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[63] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[63], Args);
    Args := nil;
  end;
end;

procedure OnCallback064(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[64] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[64], Args);
    Args := nil;
  end;
end;

procedure OnCallback065(Arg1: LongWord; Arg2: LongWord; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[65] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[65], Args);
    Args := nil;
  end;
end;

procedure OnCallback066(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[66] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[66], Args);
    Args := nil;
  end;
end;

procedure OnCallback067(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[67] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[67], Args);
    Args := nil;
  end;
end;

procedure OnCallback068(Arg1: TArgumentBuffer260; Arg2: LongWord; Arg3: LongWord; Arg4: Int64; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[68] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    dep_007059F0(Manager.FScriptCallbacks.List^[68], Args);
    Args := nil;
  end;
end;

procedure OnCallback069(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[69] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[69], Args);
    Args := nil;
  end;
end;

procedure OnCallback070(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[70] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[70], Args);
    Args := nil;
  end;
end;

procedure OnCallback071(Arg1: LongWord; Arg2: Int64; Arg3: TArgumentBuffer260); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[71] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[71], Args);
    Args := nil;
  end;
end;

procedure OnCallback072(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[72] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[72], Args);
    Args := nil;
  end;
end;

procedure OnCallback073(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[73] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[73], Args);
    Args := nil;
  end;
end;

procedure OnCallback074(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[74] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[74], Args);
    Args := nil;
  end;
end;

procedure OnCallback075(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[75] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[75], Args);
    Args := nil;
  end;
end;

procedure OnCallback076(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[76] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    dep_007059F0(Manager.FScriptCallbacks.List^[76], Args);
    Args := nil;
  end;
end;

procedure OnCallback077(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[77] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[77], Args);
    Args := nil;
  end;
end;

procedure OnCallback078(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[78] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[78], Args);
    Args := nil;
  end;
end;

procedure OnCallback079(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentBuffer260; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[79] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    dep_007059F0(Manager.FScriptCallbacks.List^[79], Args);
    Args := nil;
  end;
end;

procedure OnCallback080(Arg1: LongWord; Arg2: Double; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentText129; Arg6: TArgumentBuffer8000; Arg7: Double; Arg8: Double; Arg9: Double; Arg10: LongWord; Arg11: LongWord; Arg12: LongWord; Arg13: LongWord; Arg14: TArgumentText1025; Arg15: LongWord; Arg16: TArgumentText260; Arg17: LongWord; Arg18: LongWord; Arg19: TArgumentText256; Arg20: LongWord; Arg21: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[80] <> nil) then
  begin
    SetLength(Args, 21);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    Args[7] := @Arg8;
    Args[8] := @Arg9;
    Args[9] := @Arg10;
    Args[10] := @Arg11;
    Args[11] := @Arg12;
    Args[12] := @Arg13;
    Args[13] := @Arg14;
    Args[14] := @Arg15;
    Args[15] := @Arg16;
    Args[16] := @Arg17;
    Args[17] := @Arg18;
    Args[18] := @Arg19;
    Args[19] := @Arg20;
    Args[20] := @Arg21;
    dep_007059F0(Manager.FScriptCallbacks.List^[80], Args);
    Args := nil;
  end;
end;

procedure OnCallback081(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[81] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    dep_007059F0(Manager.FScriptCallbacks.List^[81], Args);
    Args := nil;
  end;
end;

procedure OnCallback082(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[82] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    dep_007059F0(Manager.FScriptCallbacks.List^[82], Args);
    Args := nil;
  end;
end;

procedure OnCallback083(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[83] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[83], Args);
    Args := nil;
  end;
end;

procedure OnCallback084(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[84] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[84], Args);
    Args := nil;
  end;
end;

procedure OnCallback085(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[85] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[85], Args);
    Args := nil;
  end;
end;

procedure OnCallback086(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[86] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[86], Args);
    Args := nil;
  end;
end;

procedure OnCallback087(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[87] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[87], Args);
    Args := nil;
  end;
end;

procedure OnCallback088(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[88] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[88], Args);
    Args := nil;
  end;
end;

procedure OnCallback089(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[89] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[89], Args);
    Args := nil;
  end;
end;

procedure OnCallback090(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: TCallbackInt64Values; Arg6: TArgumentBuffer200); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[90] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    dep_007059F0(Manager.FScriptCallbacks.List^[90], Args);
    Args := nil;
  end;
end;

procedure OnCallback091(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[91] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[91], Args);
    Args := nil;
  end;
end;

procedure OnCallback092(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[92] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[92], Args);
    Args := nil;
  end;
end;

procedure OnCallback093(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[93] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[93], Args);
    Args := nil;
  end;
end;

procedure OnCallback094; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[94] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[94], Args);
  end;
end;

procedure OnCallback095(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[95] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[95], Args);
    Args := nil;
  end;
end;

procedure OnCallback096(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[96] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[96], Args);
    Args := nil;
  end;
end;

procedure OnCallback097(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[97] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[97], Args);
    Args := nil;
  end;
end;

procedure OnCallback098(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[98] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[98], Args);
    Args := nil;
  end;
end;

procedure OnCallback099(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[99] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    dep_007059F0(Manager.FScriptCallbacks.List^[99], Args);
    Args := nil;
  end;
end;

procedure OnCallback100(Arg1: TArgumentRecord9776; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[100] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[100], Args);
    Args := nil;
  end;
end;

procedure OnCallback101(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[101] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[101], Args);
    Args := nil;
  end;
end;

procedure OnCallback102(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[102] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[102], Args);
    Args := nil;
  end;
end;

procedure OnCallback103(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[103] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[103], Args);
    Args := nil;
  end;
end;

procedure OnCallback104(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[104] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[104], Args);
    Args := nil;
  end;
end;

procedure OnCallback105(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[105] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[105], Args);
    Args := nil;
  end;
end;

procedure OnCallback106; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[106] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[106], Args);
  end;
end;

procedure OnCallback107(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[107] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[107], Args);
    Args := nil;
  end;
end;

procedure OnCallback108; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[108] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[108], Args);
  end;
end;

procedure OnCallback109; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[109] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[109], Args);
  end;
end;

procedure OnCallback110; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[110] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[110], Args);
  end;
end;

procedure OnCallback111; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[111] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[111], Args);
  end;
end;

procedure OnCallback112; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[112] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[112], Args);
  end;
end;

procedure OnCallback113; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[113] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[113], Args);
  end;
end;

procedure OnCallback114; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[114] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[114], Args);
  end;
end;

procedure OnCallback115; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[115] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[115], Args);
  end;
end;

procedure OnCallback116(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[116] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[116], Args);
    Args := nil;
  end;
end;

procedure OnCallback117(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[117] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[117], Args);
    Args := nil;
  end;
end;

procedure OnCallback118(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[118] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[118], Args);
    Args := nil;
  end;
end;

procedure OnCallback119(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[119] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[119], Args);
    Args := nil;
  end;
end;

procedure OnCallback120(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[120] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[120], Args);
    Args := nil;
  end;
end;

procedure OnCallback121; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[121] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[121], Args);
  end;
end;

procedure OnCallback122(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[122] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[122], Args);
    Args := nil;
  end;
end;

procedure OnCallback123(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[123] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[123], Args);
    Args := nil;
  end;
end;

procedure OnCallback124; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[124] <> nil) then
  begin
    SetLength(Args, 0);
    dep_007059F0(Manager.FScriptCallbacks.List^[124], Args);
  end;
end;

procedure OnCallback125(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[125] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[125], Args);
    Args := nil;
  end;
end;

procedure OnCallback126(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[126] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[126], Args);
    Args := nil;
  end;
end;

procedure OnCallback127(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[127] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[127], Args);
    Args := nil;
  end;
end;

procedure OnCallback128(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[128] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[128], Args);
    Args := nil;
  end;
end;

procedure OnCallback129(Arg1: TArgumentBuffer64; Arg2: TArgumentBuffer64); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[129] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[129], Args);
    Args := nil;
  end;
end;

procedure OnCallback130(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[130] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[130], Args);
    Args := nil;
  end;
end;

procedure OnCallback131(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[131] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[131], Args);
    Args := nil;
  end;
end;

procedure OnCallback132(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[132] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[132], Args);
    Args := nil;
  end;
end;

procedure OnCallback133(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[133] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[133], Args);
    Args := nil;
  end;
end;

procedure OnCallback134(Arg1: Int64; Arg2: TArgumentBuffer256); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[134] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[134], Args);
    Args := nil;
  end;
end;

procedure OnCallback135(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[135] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[135], Args);
    Args := nil;
  end;
end;

procedure OnCallback136(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[136] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[136], Args);
    Args := nil;
  end;
end;

procedure OnCallback137(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[137] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[137], Args);
    Args := nil;
  end;
end;

procedure OnCallback138(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[138] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    dep_007059F0(Manager.FScriptCallbacks.List^[138], Args);
    Args := nil;
  end;
end;

procedure OnCallback139(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[139] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[139], Args);
    Args := nil;
  end;
end;

procedure OnCallback140(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[140] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    dep_007059F0(Manager.FScriptCallbacks.List^[140], Args);
    Args := nil;
  end;
end;

procedure OnCallback141(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[141] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[141], Args);
    Args := nil;
  end;
end;

procedure OnCallback142(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[142] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[142], Args);
    Args := nil;
  end;
end;

procedure OnCallback143(Arg1: LongWord; Arg2: TArgumentBuffer400; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[143] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    dep_007059F0(Manager.FScriptCallbacks.List^[143], Args);
    Args := nil;
  end;
end;

procedure OnCallback144(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[144] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    dep_007059F0(Manager.FScriptCallbacks.List^[144], Args);
    Args := nil;
  end;
end;

{ the script's progress function, called without arguments; an exception is logged and swallowed }
procedure TSteamCallbacksManager.sub_0070444C;
var
  Args: array of Pointer;
begin
  try
    if (FProgressFunc <> nil) and (FProgressFunc.Address <> nil) then
    begin
      SetLength(Args, 0);
      dep_007059F0(FProgressFunc.Address, Args);
    end;
  except
    dep_008CEBEC('[Steamwrap - Error] DoProgfunc');
  end;
end;

{ publishes a mod to the Steam Workshop: once per manager, it remembers the mod, starts a Steam item update for its
  published file and passes the title, description, visibility, content folder and preview file (relative paths
  resolved against the executable folder), the tag list and the change note }
procedure TSteamCallbacksManager.sub_00705024(AMod: TOSWModLib);
var
  Handle: Int64;
  FileID: UInt64;
  Tags: array of PChar;
  TagArray: TSteamParamStringArray;
  ContentFolder: AnsiString;
  PreviewFile: AnsiString;
  I: Integer;
begin
  if (AMod <> nil) and (AMod.PublishedFileID > 0) and (AMod.Details <> nil)
    and (FPendingMod = nil) and (FUpdatingMod = nil) then
  begin
    AMod.dep_00892FA4;
    FUpdatingMod := AMod;
    FileID := AMod.PublishedFileID;
    Handle := dep_00904C5C(dep_00904A3C, FileID);
    FUpdateHandle := Handle;
    dep_00904C60(Handle, PChar(AMod.Details.Title));
    dep_00904C64(Handle, PChar(AMod.Details.Description));
    dep_00904C68(Handle, AMod.Details.Visibility);
    if (AMod.Folder <> '') and dep_00892740(AMod.Folder) then
      ContentFolder := ExtractFilePath(ParamStr(0)) + AMod.Folder
    else
      ContentFolder := AMod.Folder;
    dep_00904C70(Handle, @ContentFolder[1]);
    if (AMod.Details.PreviewFile <> '') and dep_00892740(AMod.Details.PreviewFile) then
      PreviewFile := ExtractFilePath(ParamStr(0)) + AMod.Details.PreviewFile
    else
      PreviewFile := AMod.Details.PreviewFile;
    dep_00904C74(Handle, @PreviewFile[1]);
    SetLength(Tags, AMod.Details.Tags.Count + 1);
    for I := 0 to AMod.Details.Tags.Count - 1 do
      Tags[I] := PChar(AMod.Details.Tags[I]);
    Tags[AMod.Details.Tags.Count] := '';
    TagArray.Strings := Pointer(Tags);
    TagArray.NumStrings := AMod.Details.Tags.Count;
    dep_00904C6C(Handle, @TagArray);
    dep_00904C78(Handle, PChar(AMod.Details.ChangeNote));
  end;
end;

end.
